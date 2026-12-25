class Cannon extends GameElemBase
{
   var MAX_SHOOT_TIME;
   var MIN_SHOOT_TIME;
   var _active;
   var _aimedAtPlayer;
   var _asset;
   var _gameObj;
   var _player;
   var _prevOnScreen;
   var _timeToShoot;
   var destroyWhenHit;
   var hazardous;
   var isOnScreen;
   var onlyDestroyFromAbove;
   function Cannon(container, player, gameObj)
   {
      super(container,player,gameObj);
      this.MIN_SHOOT_TIME = 1000;
      this.MAX_SHOOT_TIME = 3000;
      this.hazardous = false;
      this.destroyWhenHit = true;
      this.onlyDestroyFromAbove = false;
      mx.events.EventDispatcher.initialize(this);
   }
   function dispatchEvent()
   {
   }
   function addEventListener()
   {
   }
   function removeEventListener()
   {
   }
   function destroy()
   {
      super.destroy();
   }
   function init()
   {
      this._aimedAtPlayer = false;
      this.determineNextShot();
   }
   function determineNextShot()
   {
      this._timeToShoot = getTimer() + this.MIN_SHOOT_TIME + Math.random() * (this.MAX_SHOOT_TIME - this.MIN_SHOOT_TIME);
   }
   function update()
   {
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(this._active && this.isOnScreen)
      {
         if(!this._prevOnScreen)
         {
            this.determineNextShot();
         }
         this._prevOnScreen = this.isOnScreen;
         _loc4_ = this._player.clip._y - 100;
         _loc3_ = Math.atan((_loc4_ - this._asset._y) / (this._player.clip._x - this._asset._x));
         _loc2_ = 180 * _loc3_ / 3.141592653589793;
         if(this._player.clip._x - this._asset._x >= 0)
         {
            _loc2_ += 180;
         }
         while(_loc2_ < 0)
         {
            _loc2_ += 360;
         }
         if(_loc2_ <= 190 || _loc2_ >= 350)
         {
            this._asset.barrel._rotation = _loc2_;
            this._aimedAtPlayer = true;
            if(getTimer() > this._timeToShoot)
            {
               this._asset.barrel.play();
               com.greensock.TweenMax.delayedCall(0.8,this.shoot,null,this);
               this.determineNextShot();
            }
         }
         else
         {
            this._aimedAtPlayer = false;
         }
      }
   }
   function shoot()
   {
      var _loc4_ = this._player.clip._y - 100;
      var _loc3_ = Math.atan((_loc4_ - this._asset._y) / (this._player.clip._x - this._asset._x));
      var _loc5_ = 180 * _loc3_ / 3.141592653589793;
      if(this._player.clip._x - this._asset._x >= 0)
      {
         _loc5_ += 180;
      }
      while(_loc5_ < 0)
      {
         _loc5_ += 360;
      }
      var _loc2_;
      if(_loc5_ <= 190 || _loc5_ >= 350)
      {
         _loc2_ = new flash.geom.Point(-45,0);
         this._asset.barrel.localToGlobal(_loc2_);
         this._gameObj.sceneContainer.globalToLocal(_loc2_);
         this.dispatchEvent({type:"Fire",bulletType:"cannonShot",x:_loc2_.x,y:_loc2_.y,degrees:_loc5_ + 180});
      }
   }
   function get hitShape()
   {
      return this._asset;
   }
   function hit()
   {
      this._asset.play();
      this._active = false;
   }
}
