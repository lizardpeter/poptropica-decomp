class IceBoss
{
   static var NO_ID = -1;
   static var MAX_LIFE = 3;
   static var TRACK = 0;
   static var STRAFE = 1;
   static var DROP = 2;
   static var MOVE = 3;
   static var WAIT = 4;
   static var FIRE = 5;
   static var SWOOP = 6;
   static var RISE = 7;
   static var BREATHE = 8;
   static var MAX_STATES = 9;
   static var DAMPEN = 0.9;
   static var DROP_X = 1100;
   static var DROP_Y = 600;
   static var START_X = 1500;
   function IceBoss(clip, user)
   {
      this.initFSM();
      this.initProcs();
      this.client = user;
      this.mc = clip;
      this.mc.vx = 0;
      this.mc.vy = 0;
      this.mc.control = this;
      this.life = IceBoss.MAX_LIFE;
      this.state_id = IceBoss.NO_ID;
      this.hittable = true;
      this.clawsDown = false;
      this.doState(IceBoss.TRACK);
   }
   function stopBoss()
   {
      delete this.mc.onEnterFrame;
      this.clawsDown = false;
      this.curState = IceBoss.MAX_STATES;
   }
   function doState(s)
   {
      this.curState = s;
      this[this.proc_map[s]]();
   }
   function initProcs()
   {
      this.proc_map = ["doMove", "doStrafe", "doDrop", "doMove", "doWait", "doFire", "doSwoop", "doRise", "doBreathe"];
   }
   function initFSM()
   {
      var _loc2_ = undefined;
      this.fsm_map = new Array(IceBoss.MAX_STATES);
      _loc2_ = this.fsm_map[IceBoss.TRACK] = new Array();
      _loc2_[IceBoss.MOVE] = 100;
      _loc2_ = this.fsm_map[IceBoss.STRAFE] = new Array();
      _loc2_[IceBoss.WAIT] = 100;
      _loc2_ = this.fsm_map[IceBoss.DROP] = new Array();
      _loc2_[IceBoss.BREATHE] = 100;
      _loc2_[IceBoss.SWOOP] = 0;
      _loc2_ = this.fsm_map[IceBoss.MOVE] = new Array();
      _loc2_[IceBoss.WAIT] = 100;
      _loc2_ = this.fsm_map[IceBoss.WAIT] = new Array();
      _loc2_[IceBoss.TRACK] = 100;
      _loc2_ = this.fsm_map[IceBoss.FIRE] = new Array();
      _loc2_[IceBoss.MOVE] = 100;
      _loc2_ = this.fsm_map[IceBoss.SWOOP] = new Array();
      _loc2_[IceBoss.TRACK] = 100;
      _loc2_ = this.fsm_map[IceBoss.RISE] = new Array();
      _loc2_[IceBoss.STRAFE] = 100;
      _loc2_ = this.fsm_map[IceBoss.BREATHE] = new Array();
      _loc2_[IceBoss.TRACK] = 100;
   }
   function doHit()
   {
      this.life--;
      delete this.mc.onEnterFrame;
      this.hittable = false;
      this.doRage();
      if(this.life <= 0)
      {
         this.destruct();
         this.client.bossDied();
      }
      else
      {
         this.client.firingOff();
         if(this.life == 2)
         {
            this.fsm_map[IceBoss.TRACK][IceBoss.MOVE] = 0;
            this.fsm_map[IceBoss.TRACK][IceBoss.TRACK] = 50;
            this.fsm_map[IceBoss.TRACK][IceBoss.RISE] = 50;
            this.doState(IceBoss.DROP);
         }
         else
         {
            this.fsm_map[IceBoss.MOVE][IceBoss.WAIT] = 0;
            this.fsm_map[IceBoss.MOVE][IceBoss.TRACK] = 100;
            this.doState(IceBoss.DROP);
         }
      }
   }
   function doRage()
   {
      var _loc2_ = new Object();
      _loc2_.mc = this.mc;
      var t = 0;
      var ct;
      _loc2_.doFlash = function()
      {
         t++;
         if(t % 5 == 0)
         {
            ct = this.mc.transform.colorTransform;
            if(ct.redOffset == 0)
            {
               ct.redOffset = 200;
               ct.greenOffset = 3;
               ct.blueOffset = 3;
            }
            else
            {
               ct.redOffset = ct.greenOffset = 0;
            }
            this.mc.transform.colorTransform = ct;
         }
         if(t > 50)
         {
            clearInterval(this.id);
            ct = this.transform.colorTransform;
            ct.redOffset = ct.greenOffset = 0;
            this.mc.transform.colorTransform = ct;
         }
      };
      _loc2_.id = setInterval(_loc2_, "doFlash", 30);
   }
   function stopClaws()
   {
      this.clawsDown = false;
   }
   function useClaws()
   {
      this.clawsDown = true;
   }
   function nextState()
   {
      var _loc3_ = this.fsm_map[this.curState];
      var _loc5_ = _loc3_.length;
      var _loc6_ = 100 * Math.random();
      var _loc4_ = 0;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         if(_loc3_[_loc2_] == null)
         {
         }
         else
         {
            _loc4_ += _loc3_[_loc2_];
            if(_loc6_ < _loc4_)
            {
               this.curState = _loc2_;
               break;
            }
         }
      }
      this[this.proc_map[this.curState]]();
   }
   function doTrack() /*: 4 */
   {
      this.stopClaws();
      this.client.firingOn();
      var t = 0;
      var destx = 600 + 600 * Math.random();
      var desty = this.client.char._y - 900 + 200 * Math.random();
      if(desty < 0)
      {
         desty = 0;
      }
      if(destx > 1200)
      {
         destx = 1200;
      }
      this.mc.onEnterFrame = function()
      {
         t += 0.1;
         var _loc3_ = (destx - this._x) / 200;
         var _loc2_ = (desty - this._y) / 200;
         this.vx = IceBoss.DAMPEN * (this.vx + _loc3_);
         this.vy = IceBoss.DAMPEN * (this.vy + _loc2_);
         this._x += this.vx;
         this._y += this.vy + 2 * Math.sin(t);
         this._rotation = this.vx * 0.75 - 15;
         if(t > 5)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
   }
   function doFire()
   {
      var t = 0;
      this.client.doFire();
      this.mc.onEnterFrame = function()
      {
         t += 0.1;
         this.vx *= IceBoss.DAMPEN;
         this.vy *= IceBoss.DAMPEN;
         this._x += this.vx + 4 * Math.sin(t - 0.5);
         this._y += this.vy + 2 * Math.sin(t);
         this._rotation = this.vx * 0.75 - 15;
         if(t > 1.5)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
   }
   function doSeek(destx, desty) /*: 4 0 0 */
   {
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         t += 0.1;
         var _loc3_ = (destx - this._x) / 200;
         var _loc2_ = (desty - this._y) / 200;
         this.vx = IceBoss.DAMPEN * (this.vx + _loc3_);
         this.vy = IceBoss.DAMPEN * (this.vy + _loc2_);
         this._x += this.vx;
         this._y += this.vy + 2 * Math.sin(t);
         this._rotation = this.vx * 0.75 - 20;
         if(Math.abs(destx - this._x) + Math.abs(desty - this._y) < 25)
         {
            this._x = destx;
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
   }
   function doBreathe()
   {
      this.client.doFrost();
      this.nextState();
      this.hittable = true;
   }
   function doWait()
   {
      this.client.firingOff();
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         t += 1;
         this.vx = IceBoss.DAMPEN * this.vx;
         this.vy = IceBoss.DAMPEN * this.vy;
         this._x += this.vx;
         this._y += this.vy + 2 * Math.sin(t);
         this._rotation = this.vx * 0.75 - 20;
         if(t >= 10)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
   }
   function doSwoop()
   {
      this.mc.vy = 16;
      this.doSeek(300, 300);
   }
   function doStrafe()
   {
      var destx = -200;
      var t = 0;
      this.mc.vx = -10;
      this.mc.onEnterFrame = function()
      {
         t += 0.3;
         this._x += this.vx;
         this._y += 3 * Math.sin(t);
         this._rotation = this.vx * 0.75 - 20;
         if(Math.abs(destx - this._x) < 20)
         {
            this._x = destx;
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
      this.client.firingOff();
      this.client.fireMissles();
   }
   function doRise()
   {
      this.doSeek(IceBoss.START_X, 150);
      this.client.firingOn();
   }
   function doDrop()
   {
      this.doSeek(IceBoss.DROP_X, IceBoss.DROP_Y);
      this.useClaws();
   }
   function waitState(ms, nxt)
   {
      var me = this;
      var _loc2_ = new Object();
      _loc2_.onTime = function()
      {
         this.mc.stopAll();
         if(nxt != null)
         {
            me.doState(nxt);
         }
         else
         {
            me.nextState();
         }
      };
      if(this.state_id != IceBoss.NO_ID)
      {
         clearInterval(this.state_id);
      }
      this.state_id = setInterval(_loc2_, "onTime", ms);
   }
   function doSmoke(x, y) /*: 6 5 4 */
   {
      var _loc3_ = this.mc.createEmptyMovieClip("smoke", 100);
      _loc3_._x = x;
      _loc3_._y = y;
      _loc3_.i = 0;
      _loc3_.onEnterFrame = function()
      {
         var _loc2_ = this.attachMovie("Smoke", "s" + this.i++, this.i);
         _loc2_._x = 5 * Math.random() - 2.5;
         _loc2_._y = 5 * Math.random() - 2.5;
         _loc2_.t = Math.random();
         _loc2_._xscale = _loc2_._yscale = 10 * Math.random();
         _loc2_.onEnterFrame = function()
         {
            this.t += 0.1;
            this._xscale += 6;
            this._yscale = this._xscale;
            this._x -= 5 * Math.cos(this.t);
            this._y -= 5;
            this._alpha -= 2;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      };
   }
   function doMove()
   {
      this.client.firingOn();
      this.doSeek(140 + Math.random() * 1000, Math.random() * 130 + 100);
   }
   function destruct()
   {
      this.doSmoke(-60, 80);
      var ay = 0.5;
      if(this.mc._x >= 700)
      {
         this.mc.vx = -10;
      }
      else
      {
         this.mc.vx = 10;
      }
      this.mc.onEnterFrame = function()
      {
         this._rotation -= 0.5;
         this._x += this.vx;
         this._y += this.vy;
         this.vy += ay;
         if(this._y >= 850)
         {
            delete this.onEnterFrame;
            this.rotor.onEnterFrame = this.rotor.slowDown;
            this._parent.doWin();
         }
      };
   }
   function canHit()
   {
      return this.hittable;
   }
   function isAttacking()
   {
      return this.clawsDown;
   }
}
