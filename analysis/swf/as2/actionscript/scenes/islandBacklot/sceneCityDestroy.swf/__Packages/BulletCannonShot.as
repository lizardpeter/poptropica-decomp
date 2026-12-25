class BulletCannonShot extends GameElemBase
{
   var _active;
   var _asset;
   var _dx;
   var _dy;
   var damage;
   var destroyWhenHit;
   var hazardous;
   var hitForce;
   var hitRotations;
   var onlyDestroyFromAbove;
   function BulletCannonShot(container, player, gameObj)
   {
      super(container,player,gameObj);
      this.hazardous = true;
      this.destroyWhenHit = true;
      this.onlyDestroyFromAbove = false;
      this.hitForce = 20;
      this.hitRotations = 2;
      this.damage = 0.1;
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
   function init(degrees)
   {
      var _loc4_ = 10;
      var _loc3_ = degrees * 3.141592653589793 / 180;
      this._dx = Math.cos(_loc3_) * _loc4_;
      this._dy = Math.sin(_loc3_) * _loc4_;
      super.init();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      super.destroy();
   }
   function update()
   {
      var _loc3_;
      var _loc2_;
      if(this._active)
      {
         this._asset._x += this._dx;
         this._asset._y += this._dy;
         _loc3_ = Math.atan(this._dy / this._dx);
         _loc2_ = 180 * _loc3_ / 3.141592653589793;
         if(this._dx > 0)
         {
            _loc2_ += 180;
         }
         this._asset._rotation = _loc2_;
      }
   }
   function get hitShape()
   {
      return this._asset;
   }
   function hit()
   {
      this._asset.gotoAndPlay(2);
      this._active = false;
   }
}
