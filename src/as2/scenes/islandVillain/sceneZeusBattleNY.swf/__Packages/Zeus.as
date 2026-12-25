class Zeus extends CloudChar
{
   static var HEAL = 1;
   static var REPAIR = 2;
   static var CANNON = 4;
   static var METEOR = 8;
   static var WAIT = 1;
   static var MOVE = 2;
   static var ATTACK = 3;
   static var POWER = 4;
   static var FADE_OUT = 5;
   static var FADE_IN = 6;
   static var RESET_TIME = 415;
   var hittable = 0;
   function Zeus()
   {
      super();
      this.powers = Zeus.HEAL + Zeus.REPAIR + Zeus.CANNON + Zeus.METEOR;
   }
   function init(s, p, pMgr, tArray) /*: 7 5 6 3 4 */
   {
      super.init(s, pMgr);
      this.player = p;
      this.totems = tArray;
   }
   function killTotem(totem, i)
   {
      this.totems[i] = this.totems[this.totems.length - 1];
      this.totems.length -= 1;
      this.powers -= totem.power;
   }
   function doStart()
   {
      this.doWait(-1);
      this.onEnterFrame = this.doUpdate;
      this.powerReset = Zeus.RESET_TIME;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doUpdate()
   {
      if(this.curPower != null)
      {
         this.curPower.doUpdate();
      }
      if(this.powerReset > 0)
      {
         this.powerReset--;
      }
      if(this.curState == Zeus.WAIT)
      {
         if(this.stateTimer < 0)
         {
         }
         else if(this.stateTimer-- <= 0)
         {
            this.stateDone();
         }
      }
      else if(this.curState == Zeus.MOVE)
      {
         if(this.doTrack() == true)
         {
            this.stateDone();
         }
         else
         {
         }
      }
      else if(this.curState == Zeus.FADE_OUT)
      {
         this._alpha -= 2;
         if(this._alpha <= 0)
         {
            this._visible = false;
            this.scene.startEyes();
         }
      }
      else if(this.curState == Zeus.FADE_IN)
      {
         this._alpha += 2;
         if(this._alpha >= 100)
         {
            this.scene.doEndText();
            this.doWait(-1);
         }
      }
      super.doUpdate();
   }
   function moveTo(goalx, goaly, callback) /*: 5 3 4 2 */
   {
      this.gx = goalx;
      this.gy = goaly;
      if(goalx > this._x)
      {
         this.myChar._xscale = -this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      this.curState = Zeus.MOVE;
      if(callback != null)
      {
         this.cbFunc = callback;
      }
   }
   function doMove()
   {
      var _loc4_ = this.gx - this._x;
      var _loc3_ = this.gy - this._y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ < 2)
      {
         this._x = this.gx;
         this._y = this.gy;
         this.stateDone();
      }
      else if(_loc2_ > 100)
      {
         this.vx += this.accel * _loc4_ / _loc2_;
         this.vy += this.accel * _loc3_ / _loc2_;
      }
      else
      {
         this.vx += (_loc4_ / 4 - this.vx) / 4;
         this.vy += (_loc3_ / 4 - this.vy) / 4;
      }
      this._x += this.vx;
      this._y += this.vy;
      this.vx *= 0.9;
      this.vy *= 0.9;
   }
   function pickAction()
   {
      var _loc2_ = undefined;
      if(this.powers <= 0)
      {
         _loc2_ = 1 + Math.floor(3 * Math.random());
      }
      else if(this.curPower != null)
      {
         _loc2_ = Zeus.MOVE;
      }
      else
      {
         if(this.powers & Zeus.HEAL && this.puffs.length < 4)
         {
            this.curPower = new HealMgr(this, this.puffMgr);
            this.curState = Zeus.POWER;
            return;
         }
         _loc2_ = 1 + Math.floor(4 * Math.random());
      }
      if(_loc2_ == Zeus.WAIT)
      {
         this.doWait(10);
      }
      else if(_loc2_ == Zeus.MOVE)
      {
         this.moveTo(this._width + Math.random() * (this.scene.rightLimit - this._width), this._height + Math.random() * (this.scene.downLimit - this._height));
      }
      else if(_loc2_ == Zeus.ATTACK)
      {
         this.doAttack();
      }
      else if(_loc2_ == Zeus.POWER)
      {
         this.curState = Zeus.POWER;
         this.pickPower();
         if(this.curPower == null)
         {
            this.doAttack();
         }
         else
         {
         }
      }
   }
   function doAttack()
   {
      this.myChar.action("throw");
      this.curState = Zeus.ATTACK;
      if(this.player._x < this._x)
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = -this.myChar.charScale;
      }
      this.scene.makeBolt(this._x, this._y + this.midY, this.player._x - this._x, this.player._y - this._y, this);
      this.doWait(30);
   }
   function doFade()
   {
      this.filters = [new flash.filters.BlurFilter(2, 2, 3)];
      this.curState = Zeus.FADE_OUT;
   }
   function fadeIn()
   {
      this._visible = true;
      this._alpha = 0;
      this.curState = Zeus.FADE_IN;
      this.filters = [new flash.filters.BlurFilter(1, 1, 3)];
   }
   function doWait(time, callback)
   {
      this.vx = this.vy = 0;
      this.curState = Zeus.WAIT;
      this.stateTimer = time;
      if(callback != null)
      {
         this.cbFunc = callback;
      }
   }
   function testBolt(b)
   {
      if(super.testBolt(b))
      {
         return true;
      }
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      for(var _loc4_ = this.totems.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.totems[_loc4_];
         if(_loc3_.life <= 0)
         {
         }
         else
         {
            _loc6_ = b._x - _loc3_._x;
            _loc5_ = b._y - _loc3_._y;
            if(Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_) < _loc3_._width / 2)
            {
               _loc3_.doHit();
               if(_loc3_.life <= 0)
               {
                  this.killTotem(_loc3_, _loc4_);
               }
               return true;
            }
         }
      }
      return false;
   }
   function stateDone()
   {
      if(this.cbFunc != null)
      {
         this.stateTimer = -1;
         this.curState = Zeus.WAIT;
         _loc2_ = this.cbFunc;
         this.cbFunc = null;
         _loc2_();
      }
      else
      {
         this.pickAction();
      }
   }
   function powerDone(newAct)
   {
      this.myChar.avatar.meanEyes();
      this.curPower = null;
      if(newAct == true)
      {
         this.pickAction();
      }
   }
   function pickPower()
   {
      var _loc3_ = [];
      if(this.powers & Zeus.REPAIR)
      {
         for(_loc2_ = this.totems.length - 1; _loc2_ >= 0; _loc2_--)
         {
            if(this.totems[_loc2_].life < 100)
            {
               _loc3_.push(Zeus.REPAIR);
               break;
            }
         }
      }
      if(this.powerReset == 0 && this.powers & Zeus.CANNON)
      {
         _loc3_.push(Zeus.CANNON);
      }
      if(this.powerReset == 0 && this.powers & Zeus.METEOR)
      {
         _loc3_.push(Zeus.METEOR);
      }
      if(this.powers & Zeus.HEAL && this.puffs.length < CloudChar.MAX_PUFFS)
      {
         _loc3_.push(Zeus.HEAL);
      }
      if(_loc3_.length == 0)
      {
         return;
      }
      var _loc4_ = _loc3_[Math.floor(_loc3_.length * Math.random())];
      if(_loc4_ == Zeus.REPAIR)
      {
         this.curPower = new RepairMgr(this, this.scene, this.totems);
      }
      else if(_loc4_ == Zeus.CANNON)
      {
         this.curPower = new CannonMgr(this, this.scene, this.player);
         this.powerReset = Zeus.RESET_TIME;
      }
      else if(_loc4_ == Zeus.METEOR)
      {
         this.curPower = new MeteorMgr(this, this.scene, this.player);
         this.powerReset = Zeus.RESET_TIME;
      }
      else if(_loc4_ == Zeus.HEAL)
      {
         this.curPower = new HealMgr(this, this.puffMgr);
      }
   }
}
