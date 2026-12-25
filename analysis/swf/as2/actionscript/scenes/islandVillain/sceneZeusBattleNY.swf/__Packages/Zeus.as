class Zeus extends CloudChar
{
   var _alpha;
   var _height;
   var _visible;
   var _width;
   var _x;
   var _y;
   var cbFunc;
   var curPower;
   var curState;
   var filters;
   var gx;
   var gy;
   var midY;
   var myChar;
   var onEnterFrame;
   var player;
   var powerReset;
   var powers;
   var puffMgr;
   var puffs;
   var scene;
   var stateTimer;
   var totems;
   var vx;
   var vy;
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
      this.powers = HEAL + REPAIR + CANNON + METEOR;
   }
   function init(s, p, pMgr, tArray)
   {
      super.init(s,pMgr);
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
      this.powerReset = RESET_TIME;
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
      if(this.curState == WAIT)
      {
         if(this.stateTimer >= 0)
         {
            if(this.stateTimer-- <= 0)
            {
               this.stateDone();
            }
         }
      }
      else if(this.curState == MOVE)
      {
         if(this.doTrack() == true)
         {
            this.stateDone();
         }
      }
      else if(this.curState == FADE_OUT)
      {
         this._alpha -= 2;
         if(this._alpha <= 0)
         {
            this._visible = false;
            this.scene.startEyes();
         }
      }
      else if(this.curState == FADE_IN)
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
   function moveTo(goalx, goaly, callback)
   {
      this.gx = goalx;
      this.gy = goaly;
      if(goalx > this._x)
      {
         this.myChar._xscale = - this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      this.curState = MOVE;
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
      var _loc2_;
      if(this.powers <= 0)
      {
         _loc2_ = 1 + Math.floor(3 * Math.random());
      }
      else if(this.curPower != null)
      {
         _loc2_ = MOVE;
      }
      else
      {
         if(this.powers & HEAL && this.puffs.length < 4)
         {
            this.curPower = new HealMgr(this,this.puffMgr);
            this.curState = POWER;
            return undefined;
         }
         _loc2_ = 1 + Math.floor(4 * Math.random());
      }
      if(_loc2_ == WAIT)
      {
         this.doWait(10);
      }
      else if(_loc2_ == MOVE)
      {
         this.moveTo(this._width + Math.random() * (this.scene.rightLimit - this._width),this._height + Math.random() * (this.scene.downLimit - this._height));
      }
      else if(_loc2_ == ATTACK)
      {
         this.doAttack();
      }
      else if(_loc2_ == POWER)
      {
         this.curState = POWER;
         this.pickPower();
         if(this.curPower == null)
         {
            this.doAttack();
         }
      }
   }
   function doAttack()
   {
      this.myChar.action("throw");
      this.curState = ATTACK;
      if(this.player._x < this._x)
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = - this.myChar.charScale;
      }
      this.scene.makeBolt(this._x,this._y + this.midY,this.player._x - this._x,this.player._y - this._y,this);
      this.doWait(30);
   }
   function doFade()
   {
      this.filters = [new flash.filters.BlurFilter(2,2,3)];
      this.curState = FADE_OUT;
   }
   function fadeIn()
   {
      this._visible = true;
      this._alpha = 0;
      this.curState = FADE_IN;
      this.filters = [new flash.filters.BlurFilter(1,1,3)];
   }
   function doWait(time, callback)
   {
      this.vx = this.vy = 0;
      this.curState = WAIT;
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
      var _loc3_;
      var _loc6_;
      var _loc5_;
      var _loc4_ = this.totems.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.totems[_loc4_];
         if(_loc3_.life > 0)
         {
            _loc6_ = b._x - _loc3_._x;
            _loc5_ = b._y - _loc3_._y;
            if(Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_) < _loc3_._width / 2)
            {
               _loc3_.doHit();
               if(_loc3_.life <= 0)
               {
                  this.killTotem(_loc3_,_loc4_);
               }
               return true;
            }
         }
         _loc4_ = _loc4_ - 1;
      }
      return false;
   }
   function stateDone()
   {
      var _loc2_;
      if(this.cbFunc != null)
      {
         this.stateTimer = -1;
         this.curState = WAIT;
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
      var _loc2_;
      if(this.powers & REPAIR)
      {
         _loc2_ = this.totems.length - 1;
         while(_loc2_ >= 0)
         {
            if(this.totems[_loc2_].life < 100)
            {
               _loc3_.push(REPAIR);
               break;
            }
            _loc2_ = _loc2_ - 1;
         }
      }
      if(this.powerReset == 0 && this.powers & CANNON)
      {
         _loc3_.push(CANNON);
      }
      if(this.powerReset == 0 && this.powers & METEOR)
      {
         _loc3_.push(METEOR);
      }
      if(this.powers & HEAL && this.puffs.length < CloudChar.MAX_PUFFS)
      {
         _loc3_.push(HEAL);
      }
      if(_loc3_.length == 0)
      {
         return undefined;
      }
      var _loc4_ = _loc3_[Math.floor(_loc3_.length * Math.random())];
      if(_loc4_ == REPAIR)
      {
         this.curPower = new RepairMgr(this,this.scene,this.totems);
      }
      else if(_loc4_ == CANNON)
      {
         this.curPower = new CannonMgr(this,this.scene,this.player);
         this.powerReset = RESET_TIME;
      }
      else if(_loc4_ == METEOR)
      {
         this.curPower = new MeteorMgr(this,this.scene,this.player);
         this.powerReset = RESET_TIME;
      }
      else if(_loc4_ == HEAL)
      {
         this.curPower = new HealMgr(this,this.puffMgr);
      }
   }
}
