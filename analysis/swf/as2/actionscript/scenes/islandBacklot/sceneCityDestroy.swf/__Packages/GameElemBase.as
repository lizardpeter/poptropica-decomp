class GameElemBase
{
   var _active;
   var _asset;
   var _gameObj;
   var _player;
   var requirePlayerMovingVertically;
   function GameElemBase(container, player, gameObj)
   {
      this._gameObj = gameObj;
      this._asset = container;
      this._player = player;
      this._active = true;
      this.requirePlayerMovingVertically = false;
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
   function get isOnScreen()
   {
      var _loc3_ = this._asset.getBounds(_root);
      var _loc5_ = new flash.geom.Rectangle(_loc3_.xMin,_loc3_.yMin,_loc3_.xMax - _loc3_.xMin,_loc3_.yMax - _loc3_.yMin);
      var _loc4_ = _loc5_.intersection(new flash.geom.Rectangle(20,60,600,460));
      return _loc4_.width > 1 && _loc4_.height > 1;
   }
   function get active()
   {
      return this._active;
   }
   function get asset()
   {
      return this._asset;
   }
   function attack()
   {
   }
   function get clip()
   {
      return this._asset;
   }
}
