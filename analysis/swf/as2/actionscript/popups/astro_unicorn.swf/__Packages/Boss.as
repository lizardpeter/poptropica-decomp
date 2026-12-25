class Boss
{
   var _alpha;
   var _height;
   var _name;
   var _parent;
   var _rotation;
   var _x;
   var _xscale;
   var _y;
   var _yscale;
   var active;
   var control;
   var curState;
   var facing;
   var fsm_map;
   var id;
   var jawOpen;
   var life;
   var mc;
   var onEnterFrame;
   var proc_map;
   var swapDepths;
   var t;
   var transform;
   var vx;
   var vy;
   static var X_MIN = -300;
   static var X_MAX = 900;
   static var NUM_SHOTS = 4;
   static var MAX_LIFE = 3;
   static var ENTER = 0;
   static var SHAKE = 1;
   static var CHARGE = 2;
   static var RESET = 3;
   static var FIRE = 4;
   static var HIDE = 5;
   static var DIE = 6;
   static var MAX_STATES = 7;
   static var RIGHT = -1;
   static var LEFT = 1;
   function Boss(clip)
   {
      this.initFSM();
      this.initProcs();
      this.mc = clip;
      this.mc._x = this.mc._parent.stageWidth + this.mc._width;
      this.mc.control = this;
      this.life = MAX_LIFE;
      this.active = false;
      this.jawOpen = false;
      this.facing = LEFT;
      this.doState(ENTER);
   }
   function doState(s)
   {
      this.curState = s;
      this[this.proc_map[s]]();
   }
   function initProcs()
   {
      this.proc_map = ["doEnter","doShake","doCharge","doReset","doFire","doHide","goCenter"];
   }
   function initFSM()
   {
      var _loc2_;
      this.fsm_map = new Array(MAX_STATES);
      var _loc0_;
      _loc2_ = this.fsm_map[ENTER] = new Array();
      _loc2_[SHAKE] = 50;
      _loc2_[FIRE] = 50;
      _loc2_ = this.fsm_map[SHAKE] = new Array();
      _loc2_[CHARGE] = 100;
      _loc2_ = this.fsm_map[CHARGE] = new Array();
      _loc2_[RESET] = 100;
      _loc2_ = this.fsm_map[RESET] = new Array();
      _loc2_[ENTER] = 100;
      _loc2_ = this.fsm_map[FIRE] = new Array();
      _loc2_[HIDE] = 100;
      _loc2_ = this.fsm_map[HIDE] = new Array();
      _loc2_[ENTER] = 100;
   }
   function doHit()
   {
      delete this.mc.onEnterFrame;
      this.life--;
      this.active = false;
      var _loc2_;
      if(this.life <= 0)
      {
         this.curState = DIE;
         _loc2_ = this.mc._parent.createEmptyMovieClip("smoker",this.mc.getDepth() + 1);
         _loc2_.onEnterFrame = function()
         {
            this._x = this._parent.boss._x;
            this._y = this._parent.boss._y;
            this._parent.makeSmoke(this._x - 15,this._y - 5);
            this._parent.makeSmoke(this._x + 140,this._y + 40);
            this._parent.makeSmoke(this._x + 90,this._y - 30);
         };
      }
      else
      {
         this.curState = HIDE;
      }
      this.getMad();
   }
   function closeEyes()
   {
      this.mc.head.lid1.nextFrame();
      this.mc.head.lid2.nextFrame();
   }
   function openEyes()
   {
      this.mc.head.lid1.prevFrame();
      this.mc.head.lid2.prevFrame();
   }
   function closeJaw()
   {
      if(this.jawOpen == false)
      {
         return undefined;
      }
      this.jawOpen = false;
      this.mc.head.jaw.onEnterFrame = function()
      {
         this._rotation += 5;
         if(this._rotation >= 0)
         {
            this._rotation = 0;
            delete this.onEnterFrame;
         }
      };
   }
   function openJaw()
   {
      if(this.jawOpen == true)
      {
         return undefined;
      }
      this.jawOpen = true;
      this.mc.head.jaw.onEnterFrame = function()
      {
         this._rotation += -5;
         if(this._rotation <= -50)
         {
            this._rotation = -50;
            delete this.onEnterFrame;
         }
      };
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
   function doEnter()
   {
      var destY = this.getNewY();
      this.mc._y = this.getNewY();
      this.mc.missle0._visible = true;
      this.mc.missle1._visible = true;
      this.mc.missle2._visible = true;
      this.mc.missle3._visible = true;
      this.active = true;
      this.mc.t = 0;
      this.mc.vx = -10 * this.facing;
      this.mc.onEnterFrame = function()
      {
         this._x += this.vx;
         this.t += 0.1;
         this.vy = (destY - this._y) / 20 + 4 * Math.sin(this.t);
         this._y += this.vy;
         if(this._xscale > 0 && this._x < 580 || this._xscale < 0 && this._x > 100)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
      this.openEyes();
   }
   function getNewY()
   {
      return 60 + 340 * Math.random();
   }
   function doShake()
   {
      var t = 0;
      var jiggle = 10;
      this.openJaw();
      this.mc.onEnterFrame = function()
      {
         t++;
         this._y += jiggle * Math.random() - jiggle / 2;
         this.vx *= 0.9;
         this._x += this.vx + 4 * Math.cos(t / 10);
         if(this._y <= this._height)
         {
            this._y += jiggle;
         }
         else if(this._y >= this.mc._parent.stageHeight - this._height)
         {
            this._y -= jiggle;
         }
         if(t > 50)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
      this.openEyes();
   }
   function doCharge()
   {
      var vx = -30 * this.facing;
      this.closeJaw();
      this.mc.onEnterFrame = function()
      {
         this._x += vx;
         if(this._x < X_MIN || this._x > X_MAX)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
      this.closeEyes();
   }
   function doReset()
   {
      var vx = 10 * this.facing;
      var A = 5;
      var t = 0;
      this.active = false;
      this.closeJaw();
      this.mc.swapDepths(this.mc._parent.backDepth);
      this.mc._yscale = 25;
      this.mc._xscale /= -4;
      this.mc._alpha = 30;
      this.mc.onEnterFrame = function()
      {
         this._x += vx;
         this._y += A * Math.sin(t);
         t += 0.1;
         if(this._xscale < 0 && this._x > X_MAX || this._xscale > 0 && this._x < X_MIN)
         {
            delete this.onEnterFrame;
            this.swapDepths(this._parent.backDepth);
            this._alpha = 100;
            this._yscale = 100;
            this._xscale *= -4;
            this.control.nextState();
         }
      };
   }
   function doFire()
   {
      var i = 0;
      var t = 0;
      this.openJaw();
      this.mc.onEnterFrame = function()
      {
         this.vx *= 0.9;
         this._y += 10 * Math.random() - 5;
         this._x += this.vx + 4 * Math.random() - 2;
         t++;
         if(t % 15 != 0)
         {
            return undefined;
         }
         var _loc2_ = this["missle" + i];
         var _loc3_ = this._x + _loc2_._x;
         var _loc4_ = this._y + _loc2_._y;
         this._parent.doMissle(_loc3_,_loc4_,this._xscale / 100);
         _loc2_._visible = false;
         i++;
         if(i == NUM_SHOTS)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
   }
   function getMad()
   {
      var t = 0;
      var jiggle = 20;
      this.closeJaw();
      this.closeEyes();
      var ct;
      this.mc.onEnterFrame = function()
      {
         this._y += jiggle * Math.random() - jiggle / 2;
         this._x += jiggle * Math.random() - jiggle / 2;
         if(this._y <= this._height)
         {
            this._y += jiggle;
         }
         else if(this._y >= this.mc._parent.stageHeight - this._height)
         {
            this._y -= jiggle;
         }
         t++;
         if(t % 5 == 0)
         {
            ct = this.transform.colorTransform;
            if(ct.redOffset == 0)
            {
               ct.redOffset = 250;
               ct.greenOffset = 50;
               ct.blueOffset = 4;
            }
            else
            {
               ct.redOffset = ct.greenOffset = 0;
            }
            this.transform.colorTransform = ct;
         }
         if(t > 50)
         {
            delete this.onEnterFrame;
            ct = this.transform.colorTransform;
            ct.redOffset = ct.greenOffset = 0;
            this.transform.colorTransform = ct;
            this.control.doState(this.control.curState);
         }
      };
   }
   function changeFacing()
   {
      if(Math.random() < 0.8)
      {
         this.facing = LEFT;
         this.mc._x = X_MAX;
      }
      else
      {
         this.facing = RIGHT;
         this.mc._x = X_MIN;
      }
      this.mc._xscale = 100 * this.facing;
   }
   function doHide()
   {
      var vx = 10 * this.facing;
      this.closeJaw();
      this.mc.t = 0;
      this.mc.onEnterFrame = function()
      {
         this._x += vx;
         this.t += 0.1;
         this._y += 8 * Math.sin(this.t);
         if(this._x > X_MAX || this._x < X_MIN)
         {
            delete this.onEnterFrame;
            this.control.changeFacing();
            this.control.nextState();
         }
      };
   }
   function goCenter()
   {
      var t = 124;
      var vx = (this.mc._parent.stageWidth / 2 - this.mc._x) / t;
      var vy = (this.mc._parent.stageHeight / 2.5 - this.mc._y) / t;
      t /= 10;
      this.mc.onEnterFrame = function()
      {
         this._x += vx + -4 * Math.random() + 1;
         this._y += vy + 18 * Math.random() - 9;
         t -= 0.1;
         if(t <= 0)
         {
            delete this.onEnterFrame;
            this.control.destruct();
         }
      };
   }
   function destruct()
   {
      function fall()
      {
         this.vy += 5;
         this._y += this.vy;
         var _loc5_ = false;
         var _loc4_ = this._parent._parent.stageHeight;
         if(this._name == "boss")
         {
            _loc5_ = true;
            _loc4_ = _parent.stageHeight;
         }
         if(this._y - this._height > _loc4_)
         {
            delete this.onEnterFrame;
            if(_loc5_)
            {
               trace("DO WIN!");
               _root.camera.scene.doWin();
            }
         }
      }
      this.mc.id = setInterval(this.mc,"dropPiece",100);
      this.mc.onEnterFrame = function()
      {
         this._x += 4 * Math.random() - 2;
         this._y += 4 * Math.random() - 2;
      };
      var a = new Array();
      for(var _loc4_ in this.mc)
      {
         if(this.mc[_loc4_] instanceof MovieClip)
         {
            a.push(this.mc[_loc4_]);
         }
      }
      this.mc.dropPiece = function()
      {
         var _loc2_ = a.splice(Math.floor(a.length * Math.random()),1)[0];
         if(_loc2_ == null)
         {
            clearInterval(this.id);
            this.vy = 0;
            this.onEnterFrame = fall;
         }
         else
         {
            _loc2_.vy = 0;
            _loc2_.onEnterFrame = fall;
         }
      };
   }
   function isHittable()
   {
      return this.jawOpen;
   }
   function isActive()
   {
      return this.active;
   }
}
