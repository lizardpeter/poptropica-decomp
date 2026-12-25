class BulletPlane extends GameElemBase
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
   function BulletPlane(container, player, gameObj)
   {
      super(container,player,gameObj);
      this.hazardous = true;
      this.destroyWhenHit = true;
      this.onlyDestroyFromAbove = false;
      this.hitForce = 1;
      this.hitRotations = 0;
      this.damage = 0.08;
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
      var _loc3_ = 20;
      var _loc4_ = degrees * 3.141592653589793 / 180;
      this._dx = Math.cos(_loc4_) * _loc3_;
      this._dy = Math.sin(_loc4_) * _loc3_;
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
      this._asset.play();
      this._active = false;
   }
}
