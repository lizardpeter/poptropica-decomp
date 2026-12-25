class MyOwl
{
   var _parent;
   var _rotation;
   var _x;
   var _xscale;
   var _y;
   var client;
   var control;
   var curState;
   var dizzy;
   var fCount;
   var flap_id;
   var fsm_map;
   var head;
   var mc;
   var molt_id;
   var onEnterFrame;
   var proc_map;
   var removeMovieClip;
   var state_id;
   var t;
   var vx;
   var vy;
   var wing1;
   var wing2;
   static var F_DEPTH = 10000;
   static var GOOD = 1;
   static var DEAD = 3;
   static var MOVE = 0;
   static var FREE = 1;
   static var RETRIEVE = 2;
   static var MAX_STATES = 2;
   static var NO_ID = -1;
   static var DAMPEN = 0.8;
   function MyOwl(clip, user)
   {
      this.initFSM();
      this.initProcs();
      this.client = user;
      this.mc = clip;
      this.mc.speed = 0.8;
      this.mc.t = 0;
      this.mc.vx = 0;
      this.mc.vy = 0;
      this.mc.control = this;
      this.state_id = NO_ID;
      this.molt_id = NO_ID;
      this.flap_id = setInterval(this,"doFlap",30);
      this.dizzy = false;
      this.fCount = 0;
      this.mc._xscale = -100;
   }
   function initFSM()
   {
      var _loc2_;
      this.fsm_map = new Array(MAX_STATES);
      var _loc0_;
      _loc2_ = this.fsm_map[MOVE] = new Array();
      _loc2_[FREE] = 100;
      _loc2_ = this.fsm_map[FREE] = new Array();
      _loc2_[FREE] = 100;
   }
   function doStart()
   {
      this.doState(FREE);
   }
   function doState(s)
   {
      this.curState = s;
      this[this.proc_map[s]]();
   }
   function initProcs()
   {
      this.proc_map = ["doMove","freeFly"];
   }
   function doDrop()
   {
      if(this.mc.myItem != null)
      {
         this.client.dropItem(this.mc.myItem);
         this.mc.myItem = null;
      }
   }
   function getItem(it)
   {
      if(this.mc.myItem != null)
      {
         this.client.dropItem(this.mc.myItem);
         this.mc.myItem = null;
      }
      this.mc.onEnterFrame = function()
      {
         if(it._x == null)
         {
            delete this.onEnterFrame;
            this.control.nextState();
            return undefined;
         }
         var _loc2_ = it._x - this._x;
         var _loc3_ = it._y - 25 - this._y;
         if(_loc2_ * _loc2_ + _loc3_ * _loc3_ <= 200)
         {
            this.control.doCarry(it);
            delete this.onEnterFrame;
            this.control.nextState();
         }
         var _loc5_ = _loc2_ / 50;
         var _loc4_ = _loc3_ / 50;
         this.vx = 0.9 * (this.vx + _loc5_);
         this.vy = 0.9 * (this.vy + _loc4_);
         this._x += this.vx;
         this._y += this.vy;
         this._rotation = 2 * this.vx;
         if(_loc2_ < 0)
         {
            this._xscale = 100;
            this.head._rotation = - this._rotation;
         }
         else
         {
            this._xscale = -100;
            this.head._rotation = this._rotation;
         }
      };
   }
   function freeFly()
   {
      var _loc6_ = 0;
      this.mc.onEnterFrame = function()
      {
         var _loc2_ = _xmouse - this._x;
         var _loc3_ = _ymouse - this._y;
         var _loc5_ = _loc2_ / 50;
         var _loc4_ = _loc3_ / 50;
         this.vx = DAMPEN * (this.vx + _loc5_);
         this.vy = DAMPEN * (this.vy + _loc4_);
         this._x += this.vx;
         this._y += this.vy;
         this._rotation = 2 * this.vx;
         if(_loc2_ < 0)
         {
            this._xscale = 100;
            this.head._rotation = - this._rotation;
         }
         else
         {
            this._xscale = -100;
            this.head._rotation = this._rotation;
         }
      };
   }
   function doHit(dx, dy)
   {
      delete this.mc.onEnterFrame;
      if(this.state_id != NO_ID)
      {
         clearInterval(this.state_id);
         this.state_id = NO_ID;
      }
      this.dizzy = true;
      if(this.mc.myItem != null)
      {
         this.client.dropItem(this.mc.myItem);
         this.mc.myItem = null;
      }
      if(dx == 0)
      {
         dx = 1;
      }
      if(dy == 0)
      {
         dy = 1;
      }
      this.mc.vx += 16 / dx;
      this.mc.vy += 16 / dy;
      if(Math.abs(this.mc.vx) > 10)
      {
         if(this.mc.vx < 0)
         {
            this.mc.vx = -10;
         }
         else
         {
            this.mc.vx = 10;
         }
      }
      if(Math.abs(this.mc.vy) > 10)
      {
         if(this.mc.vy < 0)
         {
            this.mc.vy = -10;
         }
         else
         {
            this.mc.vy = 10;
         }
      }
      var timer = 0;
      this.mc.onEnterFrame = function()
      {
         this._rotation += 13;
         this._x += this.vx;
         this._y += this.vy;
         if(timer++ > 31)
         {
            delete this.onEnterFrame;
            this.control.stopMolt();
            this.control.dizzy = false;
            this.control.nextState();
         }
      };
      this.doMolt();
   }
   function doPause()
   {
      delete this.mc.onEnterFrame;
      if(this.state_id != NO_ID)
      {
         clearInterval(this.state_id);
      }
      this.state_id = NO_ID;
   }
   function stopMolt()
   {
      if(this.molt_id == NO_ID)
      {
         return undefined;
      }
      clearInterval(this.molt_id);
      this.molt_id = NO_ID;
      this.fCount = 0;
   }
   function doMolt()
   {
      if(this.molt_id != NO_ID)
      {
         return undefined;
      }
      this.molt_id = setInterval(this,"mkFeather",40);
   }
   function mkFeather()
   {
      function waft()
      {
         this._x += this.vx;
         this._y += this.vy;
         this.vx = 0.8 * (this.vx + Math.cos(this.t));
         this.vy = 0.8 * (this.vy + 1.5);
         this._rotation += 13;
         if(this.t++ > 36)
         {
            this.removeMovieClip();
         }
      }
      var _loc2_ = this.client.attachMovie("Feather","f" + this.fCount,F_DEPTH + this.fCount);
      this.fCount++;
      _loc2_.vx = 32 * Math.random() - 16;
      _loc2_.vy = 32 * Math.random() - 16;
      _loc2_._x = this.mc._x + _loc2_.vx;
      _loc2_._y = this.mc._y + _loc2_.vy;
      _loc2_.t = 0;
      _loc2_.onEnterFrame = waft;
   }
   function doFlap()
   {
      this.mc.t += this.mc.speed;
      var _loc2_ = Math.sin(this.mc.t);
      this.mc.wing1._rotation = 70 * Math.sin(this.mc.t) - 10;
      this.mc.wing1.tip._rotation = 60 * Math.sin(this.mc.t - 1.5);
      this.mc.wing2._rotation = - this.mc.wing1._rotation;
      this.mc.wing2.tip._rotation = - this.mc.wing1.tip._rotation;
      this.mc._y -= _loc2_;
      this.mc.speed = Math.sqrt(this.mc.vx * this.mc.vx + this.mc.vy * this.mc.vy) / 60 + 0.2;
   }
   function waitState(ms, nxt)
   {
      var me = this;
      var _loc2_ = new Object();
      _loc2_.onTime = function()
      {
         me.clearInterval(me.state_id);
         me.state_id = NO_ID;
         if(nxt != null)
         {
            me.doState(nxt);
         }
         else
         {
            me.nextState();
         }
      };
      if(this.state_id != NO_ID)
      {
         clearInterval(this.state_id);
      }
      this.state_id = setInterval(_loc2_,"onTime",ms);
   }
   function nextState()
   {
      var _loc3_ = this.fsm_map[this.curState];
      var _loc5_ = _loc3_.length;
      var _loc6_ = 100 * Math.random();
      var _loc4_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_] != null)
         {
            _loc4_ += _loc3_[_loc2_];
            if(_loc6_ < _loc4_)
            {
               this.curState = _loc2_;
               break;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      this[this.proc_map[this.curState]]();
   }
   function moveTo(tX, tY)
   {
      this.mc.onEnterFrame = function()
      {
         var _loc2_ = tX - this._x;
         var _loc3_ = tY - this._y;
         if(_loc2_ * _loc2_ + _loc3_ * _loc3_ <= 16)
         {
            this._x = tX;
            this._y = tY;
            delete this.onEnterFrame;
            this._parent.faceBoss(this);
            return undefined;
         }
         var _loc5_ = _loc2_ / 50;
         var _loc4_ = _loc3_ / 50;
         this.vx = DAMPEN * (this.vx + _loc5_);
         this.vy = DAMPEN * (this.vy + _loc4_);
         this._x += this.vx;
         this._y += this.vy;
         this._rotation = 2 * this.vx;
         if(_loc2_ < 0)
         {
            this._xscale = 100;
            this.head._rotation = - this._rotation;
         }
         else
         {
            this._xscale = -100;
            this.head._rotation = this._rotation;
         }
      };
   }
   function doCarry(it)
   {
      var owl = this.mc;
      owl.myItem = it;
      delete it.onRelease;
      delete it.onRollOver;
      it.onEnterFrame = function()
      {
         this._x = owl._x;
         this._y = owl._y + 25;
      };
   }
   function laserHit(lz)
   {
      delete this.mc.onEnterFrame;
      this.doMolt();
      this.mc.vx = lz.vx / 8;
      this.mc.vy = lz.vy / 8;
      this.owlMode(DEAD);
      this.destruct();
   }
   function owlMode(m)
   {
      this.mc.head.eye1.gotoAndStop(m);
      this.mc.head.eye2.gotoAndStop(m);
      this.mc.orb1.gotoAndStop(m);
      this.mc.orb2.gotoAndStop(m);
   }
   function destruct()
   {
      clearInterval(this.flap_id);
      if(this.state_id != NO_ID)
      {
         clearInterval(this.state_id);
      }
      var a = 80;
      if(this.mc.vx > 0)
      {
         a *= -1;
      }
      if(this.mc._xscale < 0)
      {
         a *= -1;
      }
      this.mc.onEnterFrame = function()
      {
         var _loc2_ = a - this._rotation;
         if(Math.abs(_loc2_) > 4)
         {
            this._rotation += _loc2_ / 8;
         }
         this._x += this.vx;
         this._y += this.vy;
         this.vy += 0.25;
         this.wing1._rotation += (60 - this.wing1._rotation) / 8;
         this.wing1.tip._rotation += (50 - this.wing1.tip._rotation) / 8;
         this.wing2._rotation = - this.wing1._rotation;
         this.wing2.tip._rotation = - this.wing1.tip._rotation;
         if(this._y > this._parent.baseGround + 5)
         {
            delete this.onEnterFrame;
            this.control.stopMolt();
            this._parent.owlDied();
         }
      };
   }
   function isActive()
   {
      return !this.dizzy;
   }
}
