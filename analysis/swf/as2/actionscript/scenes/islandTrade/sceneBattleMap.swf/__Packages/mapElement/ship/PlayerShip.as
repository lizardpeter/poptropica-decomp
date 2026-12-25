class mapElement.ship.PlayerShip extends mapElement.ship.Ship
{
   var MAXIMUM_TARGET_DISTANCE;
   var MINIMUM_TARGET_DISTANCE;
   var dispatchEvent;
   var mAssetLoaded;
   var mAutoPilot;
   var mBooty;
   var mDamageTaken;
   var mDisplayDamage;
   var mMaxDamage;
   var mReloadTime;
   var DAMAGE_HIDE_WAIT = 3000;
   var MIN_MOUSE_DISTANCE = 100;
   var MAX_MOUSE_DISTANCE = 200;
   var mHideDamageTimer = null;
   var mLockDistance = true;
   var mVelocityFactor = 1;
   var mAttackingSpecial = 0;
   var mAttackSlots = [{open:true,x:-1,y:0},{open:true,x:1,y:0}];
   function PlayerShip(scope, gridPosition, asset)
   {
      super(scope,gridPosition,asset);
      this.mBooty = new Array();
      this.MINIMUM_TARGET_DISTANCE = 0;
      this.MAXIMUM_TARGET_DISTANCE = 50;
   }
   function fire(targetX, targetY)
   {
      var _loc3_ = super.fire(targetX,targetY);
      if(_loc3_ > -1)
      {
         this.dispatchEvent({type:"CannonFired",cannonIndex:_loc3_,reloadTime:this.mReloadTime});
      }
      return _loc3_;
   }
   function checkHits(element)
   {
      if(!this.mAssetLoaded || super.isSinking())
      {
         return false;
      }
      var _loc3_ = super.checkHits(element);
      if(_loc3_ && this.mAutoPilot)
      {
         super.reachedTarget();
      }
      return _loc3_;
   }
   function reset()
   {
      super.reset();
      _global.TradeGame.setLife(this.mMaxDamage);
      this.mAttackingSpecial = 0;
      this.releaseAllAttackSlots();
   }
   function canAttack()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.mAttackSlots.length)
      {
         if(this.mAttackSlots[_loc2_].open)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function getAttackSlot()
   {
      utils.ArrayUtils.shuffleArray(this.mAttackSlots);
      var _loc2_;
      var _loc4_;
      var _loc3_ = 0;
      while(_loc3_ < this.mAttackSlots.length)
      {
         _loc2_ = this.mAttackSlots[_loc3_];
         if(_loc2_.open)
         {
            _loc2_.open = false;
            return new flash.geom.Point(_loc2_.x,_loc2_.y);
         }
         _loc3_ = _loc3_ + 1;
      }
      return null;
   }
   function releaseAttackSlot(releaseSlot, ship)
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mAttackSlots.length)
      {
         _loc3_ = this.mAttackSlots[_loc2_];
         if(_loc3_.x == releaseSlot.x && _loc3_.y == releaseSlot.y)
         {
            _loc3_.open = true;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function releaseAllAttackSlots()
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mAttackSlots.length)
      {
         _loc3_ = this.mAttackSlots[_loc2_];
         _loc3_.open = true;
         _loc2_ = _loc2_ + 1;
      }
   }
   function takeDamage(damage, cannon)
   {
      if(this.mDamageTaken > this.mMaxDamage * 0.3)
      {
         BattleMap.checkTutorialEvent(BattleMap.TUTORIAL_EVENT_DAMAGE);
      }
      super.takeDamage(damage);
      if(!this.mDisplayDamage)
      {
         super.showDamage(true);
      }
      _global.clearTimeout(this.mHideDamageTimer);
      this.mHideDamageTimer = _global.setTimeout(mx.utils.Delegate.create(this,this.hideDamage),this.DAMAGE_HIDE_WAIT);
      _global.TradeGame.setLife(this.mMaxDamage - this.mDamageTaken);
   }
   function updateSpecialAttacking(change)
   {
      this.mAttackingSpecial += change;
      if(this.mAttackingSpecial < -1)
      {
         this.mAttackingSpecial = 0;
      }
   }
   function getTotalSpecialAttacking()
   {
      return this.mAttackingSpecial;
   }
   function getTotalAttacking()
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.mAttackSlots.length)
      {
         if(!this.mAttackSlots[_loc2_].open)
         {
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ += this.mAttackingSpecial;
      return _loc3_;
   }
   function hideDamage()
   {
      this.mHideDamageTimer = null;
      if(this.getTotalAttacking() < 1)
      {
         super.showDamage(false);
      }
   }
}
