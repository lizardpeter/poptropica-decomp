class FinalBoss
{
   var _alpha;
   var _parent;
   var _rotation;
   var _x;
   var _y;
   var aspeed;
   var atk_id;
   var attacking;
   var body;
   var charTrack;
   var client;
   var control;
   var curState;
   var dely;
   var doDrop;
   var fsm_map;
   var hittable;
   var life;
   var maxT;
   var mc;
   var moveTime;
   var onEnterFrame;
   var phase;
   var poop_id;
   var proc_map;
   var removeMovieClip;
   var savex;
   var spacing;
   var state_id;
   var sword1;
   var sword2;
   var t;
   var wheel1;
   var wheel2;
   var ysave;
   static var MAX_LIFE = 2;
   static var MOVE = 0;
   static var FIRE = 1;
   static var RECOVER = 2;
   static var BOMBING = 1;
   static var LASERS = 2;
   static var MAX_STATES = 3;
   static var NO_ID = -1;
   function FinalBoss(clip, user)
   {
      this.initFSM();
      this.initProcs();
      this.client = user;
      this.mc = clip;
      this.mc.vx = 0;
      this.mc.vy = 0;
      this.mc.control = this;
      this.mc.body.ysave = this.mc.body._y;
      this.mc.body.poop_id = NO_ID;
      this.hittable = true;
      this.attacking = false;
      this.life = MAX_LIFE;
      this.phase = BOMBING;
      this.moveTime = 5500;
      this.charTrack = 260;
      this.state_id = NO_ID;
      this.atk_id = NO_ID;
      this.mc.createEmptyMovieClip("fsm_timer",12345);
      this.mc.createEmptyMovieClip("star_timer",12344);
   }
   function initFSM()
   {
      var _loc2_;
      this.fsm_map = new Array(MAX_STATES);
      var _loc0_;
      _loc2_ = this.fsm_map[MOVE] = new Array();
      _loc2_[FIRE] = 100;
      _loc2_ = this.fsm_map[FIRE] = new Array();
      _loc2_[MOVE] = 100;
      _loc2_ = this.fsm_map[RECOVER] = new Array();
      _loc2_[MOVE] = 100;
   }
   function doStart()
   {
      this.doState(MOVE);
      this.mc.orb.savex = this.mc.orb._x;
      this.mc.orb.dely = this.mc.orb._y - this.mc.body._y;
      this.mc.orb.onEnterFrame = function()
      {
         var _loc2_ = 0.017453292519943295 * this._parent.body._rotation;
         this._x = this.savex + 240 * Math.sin(_loc2_);
         this._y = this._parent.body._y + this.dely;
      };
   }
   function doState(s)
   {
      this.curState = s;
      this[this.proc_map[s]]();
   }
   function initProcs()
   {
      this.proc_map = ["doMove","doBomb","doRecover"];
   }
   function getGunLoc()
   {
      var _loc3_ = Math.abs(this.mc.body.gun._y);
      var _loc2_ = 0.017453292519943295 * this.mc.body._rotation;
      var _loc5_ = this.mc._x + this.mc.body._x + _loc3_ * Math.sin(_loc2_);
      var _loc4_ = this.mc._y + this.mc.body._y - _loc3_ * Math.cos(_loc2_);
      return {_x:_loc5_,_y:_loc4_};
   }
   function doBomb()
   {
      this.stopSwords();
      if(this.atk_id != NO_ID)
      {
         clearInterval(this.atk_id);
      }
      this.poopBomb();
      this.atk_id = setInterval(this,"poopBomb",3000);
      this.restore();
      this.waitState(11000);
   }
   function poopBomb()
   {
      function lower()
      {
         t += 0.1;
         this._y = this.ysave + A * Math.sin(t);
         if(t > 1.5)
         {
            user.throwBomb();
            this.doDrop = rebound;
         }
      }
      function rebound()
      {
         t += 0.4;
         this._y = this.ysave + A * Math.sin(t);
         if(t > 6.283185307179586)
         {
            t %= 6.283185307179586;
            A -= 5;
            if(A == 0)
            {
               this._y = this.ysave;
               if(this.poop_id != -1)
               {
                  clearInterval(this.poop_id);
                  this.poop_id = -1;
               }
            }
         }
      }
      var _loc2_ = this.mc.body;
      var user = this.client;
      var t = 0;
      var A = 20;
      _loc2_.doDrop = lower;
      if(_loc2_.poop_id == NO_ID)
      {
         _loc2_.poop_id = setInterval(_loc2_,"doDrop",30);
      }
   }
   function doStars()
   {
      if(this.atk_id != NO_ID)
      {
         clearInterval(this.atk_id);
      }
      var me = this;
      var _loc2_ = this.mc.star_timer;
      _loc2_.t = 0;
      _loc2_.onEnterFrame = function()
      {
         if(this.t++ > 93)
         {
            me.makeStar();
            delete this.onEnterFrame;
         }
      };
   }
   function clearStar()
   {
      this.mc.body.myStar.removeMovieClip();
   }
   function makeStar()
   {
      var _loc2_ = this.mc.body.attachMovie("Star","myStar",10);
      _loc2_._alpha = 0;
      _loc2_._x = this.mc.body.gun._x;
      _loc2_._y = this.mc.body.gun._y;
      var user = this.client;
      _loc2_.onEnterFrame = function()
      {
         this._rotation += 13;
         this._alpha += 3;
         if(this._alpha >= 100)
         {
            this._alpha = 100;
            user.throwStar();
            this.removeMovieClip();
         }
      };
   }
   function doPause()
   {
      delete this.mc.fsm_timer.onEnterFrame;
      delete this.mc.star_timer.onEnterFrame;
      if(this.state_id != NO_ID)
      {
         clearInterval(this.state_id);
         this.state_id = NO_ID;
      }
      delete this.mc.onEnterFrame;
      this.hittable = false;
      if(this.atk_id != NO_ID)
      {
         clearInterval(this.atk_id);
         this.atk_id = NO_ID;
      }
   }
   function doLaser()
   {
      var _loc3_ = this.mc._x + this.mc.body._x + this.mc.body.laser._x;
      var _loc2_ = this.mc._y + this.mc.body._y + this.mc.body.laser._y;
      this.client.chargeLaser(_loc3_,_loc2_);
      this.mc.body.laser.nextFrame();
      this.restore();
   }
   function shootOwl()
   {
      this.stopAll();
      this.client.shootOwl(this.mc._x + this.mc.body._x + this.mc.body.laser._x,this.mc._y + this.mc.body._y + this.mc.body.laser._y);
   }
   function laserDone()
   {
      this.hittable = true;
      this.mc.body.laser.prevFrame();
      this.nextState();
   }
   function doSwords()
   {
      this.attacking = true;
      this.mc.body.aspeed = 12;
      this.mc.body.onEnterFrame = function()
      {
         this.sword1._rotation -= this.aspeed;
         this.sword2._rotation += this.aspeed;
      };
   }
   function stopSwords()
   {
      this.attacking = false;
      var t = 0;
      this.mc.body.onEnterFrame = function()
      {
         t++;
         this.sword1._rotation -= this.aspeed;
         this.sword2._rotation += this.aspeed;
         if(t % 2 == 0)
         {
            this.aspeed--;
            if(this.aspeed <= 4)
            {
               delete this.onEnterFrame;
            }
         }
      };
   }
   function slowSwords()
   {
      var dx = this.mc._x + this.mc.body._x;
      var dy = this.mc._y + this.mc.body._y;
      var user = this.client;
      this.attacking = false;
      var t = 0;
      this.mc.body.onEnterFrame = function()
      {
         t++;
         this.sword1._rotation -= this.aspeed;
         this.sword2._rotation += this.aspeed;
         if(t % 10 == 0)
         {
            this.aspeed--;
            if(this.aspeed <= 4)
            {
               delete this.onEnterFrame;
               user.dropSword(this.sword1,dx + this.sword1._x,dy + this.sword1._y,- this.aspeed);
               user.dropSword(this.sword2,dx + this.sword2._x,dy + this.sword2._y,this.aspeed);
            }
         }
      };
   }
   function doMove()
   {
      var vx = 0;
      var vTurn = 0;
      var damp = 0.9;
      var c = this.client.curChar;
      this.mc.spacing = this.charTrack;
      this.mc.onEnterFrame = function()
      {
         var _loc3_ = c._x - this._x;
         var _loc2_;
         if(_loc3_ > this.spacing)
         {
            _loc2_ = 1;
         }
         else if(_loc3_ < - this.spacing)
         {
            _loc2_ = -1;
         }
         else
         {
            _loc2_ = 0;
         }
         vx = damp * (vx + _loc2_);
         this._x += vx;
         this.wheel1._rotation = this.wheel2._rotation += vx;
         var _loc4_ = (- this.body._rotation) / 10;
         vTurn += _loc4_;
         vTurn -= vx / 8;
         vTurn *= damp;
         this.body._rotation += vTurn;
      };
      if(this.phase == BOMBING)
      {
         this.doStars();
      }
      else
      {
         this.doSwords();
      }
      this.waitState(this.moveTime);
   }
   function doLeave(tx)
   {
      var vx = 0;
      var vTurn = 0;
      var bodyY = this.mc.body._y;
      this.mc.onEnterFrame = function()
      {
         vx = 0.9 * (vx + 0.9);
         this._x += vx;
         if(this._x >= tx)
         {
            delete this.onEnterFrame;
            this.control.client.bossDead();
         }
         this.wheel1._rotation = this.wheel2._rotation += vx;
         var _loc2_ = (- this.body._rotation) / 10;
         vTurn += _loc2_;
         vTurn -= vx / 8;
         this.body._rotation += vTurn;
         if(this.body._rotation < -30)
         {
            this.body._rotation = -30;
         }
         this.body._y = bodyY + 2 * Math.sin(this.t++);
      };
   }
   function restore()
   {
      this.mc.onEnterFrame = function()
      {
         this.body._rotation *= 0.9;
         if(Math.abs(this.body._rotation) < 1)
         {
            this.body._rotation = 0;
            delete this.onEnterFrame;
         }
      };
   }
   function doRecover()
   {
      this.hittable = true;
      this.stopSwords();
      this.nextState();
   }
   function stopAll()
   {
      delete this.mc.fsm_timer.onEnterFrame;
      delete this.mc.star_timer.onEnterFrame;
      if(this.state_id != NO_ID)
      {
         clearInterval(this.state_id);
         this.state_id = NO_ID;
      }
      if(this.atk_id != NO_ID)
      {
         clearInterval(this.atk_id);
         this.atk_id = NO_ID;
      }
      delete this.mc.onEnterFrame;
   }
   function waitState(ms, nxt)
   {
      var me = this;
      var _loc2_ = this.mc.fsm_timer;
      delete _loc2_.onEnterFrame;
      _loc2_.t = 0;
      _loc2_.maxT = ms * 0.031;
      _loc2_.onEnterFrame = function()
      {
         this.t++;
         if(this.t > this.maxT)
         {
            delete this.onEnterFrame;
            me.stopAll();
            if(nxt != null)
            {
               me.doState(nxt);
            }
            else
            {
               me.nextState();
            }
         }
      };
   }
   function doHit()
   {
      if(this.hittable == false)
      {
         return undefined;
      }
      this.hittable = false;
      this.stopAll();
      this.life--;
      this.mc.orb.play();
      this.mc.body.cracks.nextFrame();
      if(this.life > 0)
      {
         this.doSwords();
         this.waitState(2000,RECOVER);
      }
      else if(this.phase == BOMBING)
      {
         this.client.doPause();
         this.phase = LASERS;
         this.life = 2;
         this.moveTime = 8000;
         this.charTrack = 30;
         this.proc_map[FIRE] = "doLaser";
         this.stopSwords();
         this.state_id = setInterval(this,"shootOwl",2000);
      }
      else
      {
         this.attacking = false;
         this.slowSwords();
         this.client.dropOrb(this.mc._x + this.mc.orb._x,this.mc._y + this.mc.orb._y);
         this.mc.orb._visible = false;
      }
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
   function setHit(b)
   {
      this.hittable = b;
   }
   function isHittable()
   {
      return this.hittable;
   }
   function isAttacking()
   {
      return this.attacking;
   }
}
