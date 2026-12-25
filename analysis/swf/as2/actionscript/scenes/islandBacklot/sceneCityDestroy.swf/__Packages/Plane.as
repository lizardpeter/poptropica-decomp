class Plane extends GameElemBase
{
   var MAX_SHOOT_TIME;
   var MIN_SHOOT_TIME;
   var _active;
   var _aimedAtPlayer;
   var _asset;
   var _cruiseSpeed;
   var _diveTime;
   var _dx;
   var _dy;
   var _gameObj;
   var _player;
   var _state;
   var _timeToShoot;
   var damage;
   var destroyWhenHit;
   var hazardous;
   var hitForce;
   var hitRotations;
   var onlyDestroyFromAbove;
   var requirePlayerMovingVertically;
   function Plane(container, player, gameObj)
   {
      super(container,player,gameObj);
      this.MIN_SHOOT_TIME = 100;
      this.MAX_SHOOT_TIME = 200;
      this.hazardous = true;
      this.destroyWhenHit = true;
      this.onlyDestroyFromAbove = false;
      this.requirePlayerMovingVertically = false;
      this.hitForce = 0;
      this.hitRotations = 0;
      this.damage = 0.3;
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
   function init(obj)
   {
      this._dx = obj.dx;
      this._dy = obj.dy;
      this._cruiseSpeed = Math.abs(this._dx);
      this._aimedAtPlayer = false;
      this.determineNextShot();
      this._state = "cruise";
   }
   function determineNextShot()
   {
      this._timeToShoot = getTimer() + this.MIN_SHOOT_TIME + Math.random() * (this.MAX_SHOOT_TIME - this.MIN_SHOOT_TIME);
   }
   function update()
   {
      var _loc7_;
      var _loc8_;
      var _loc3_;
      var _loc9_;
      var _loc4_;
      var _loc2_;
      var _loc6_;
      var _loc5_;
      if(this._active)
      {
         this._asset._x += this._dx;
         this._asset._y += this._dy;
         _loc7_ = Math.atan(this._dy / this._dx);
         _loc8_ = 180 * _loc7_ / 3.141592653589793;
         this._asset._rotation = _loc8_;
         if(this._asset._x < -100 && this._dx < 0 || this._asset._x > 1040 && this._dx > 0)
         {
            this._dx = - this._dx;
            this._asset._xscale = this._dx >= 0 ? -100 : 100;
         }
         _loc3_ = 20;
         _loc9_ = this._player.clip._y - 100;
         _loc4_ = Math.atan((_loc9_ - this._asset._y) / (this._player.clip._x - this._asset._x));
         _loc2_ = 180 * _loc4_ / 3.141592653589793;
         if(this._player.clip._x - this._asset._x >= 0)
         {
            _loc2_ += 180;
         }
         _loc3_ = 5;
         if(this._state == "cruise")
         {
            if(Math.abs(-35 - _loc2_) < _loc3_ && this._dx < 0 || Math.abs(220 - _loc2_) < _loc3_ && this._dx > 0)
            {
               this._state = "dive";
               _loc6_ = Math.abs(this._dx) / this._dx;
               _loc5_ = 10;
               this.turn(_loc6_ * Math.cos(_loc4_) * _loc5_,_loc6_ * Math.sin(_loc4_) * _loc5_);
               this._diveTime = 0.6 + Math.random() * 0.7;
               com.greensock.TweenMax.delayedCall(this._diveTime,this.pullUp,null,this);
            }
         }
         if(this._state == "dive")
         {
            if(getTimer() > this._timeToShoot && Math.abs(this._player.clip._y - this.asset._y) < 300)
            {
               this.shoot(_loc2_);
            }
         }
      }
   }
   function turn(newDx, newDy)
   {
      com.greensock.TweenMax.to(this,0.3,{_dx:newDx});
      com.greensock.TweenMax.to(this,0.3,{_dy:newDy});
   }
   function pullUp()
   {
      this._state = "pullUp";
      this.turn(this._dx,- this._dy);
      com.greensock.TweenMax.delayedCall(this._diveTime,this.backToCruise,null,this);
   }
   function backToCruise()
   {
      this._dy = 0;
      this._dx = Math.abs(this._dx) / this._dx * this._cruiseSpeed;
      this._state = "cruise";
   }
   function shoot(degrees)
   {
      var _loc2_ = new flash.geom.Point(-51,0);
      this._asset.localToGlobal(_loc2_);
      this._gameObj.sceneContainer.globalToLocal(_loc2_);
      this.dispatchEvent({type:"Fire",bulletType:"planeBullet",x:_loc2_.x,y:_loc2_.y,degrees:degrees + 180});
      this.determineNextShot();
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
