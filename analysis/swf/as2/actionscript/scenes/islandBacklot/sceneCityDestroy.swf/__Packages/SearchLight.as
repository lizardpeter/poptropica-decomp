class SearchLight extends GameElemBase
{
   var _active;
   var _asset;
   var _player;
   var destroyWhenHit;
   var hazardous;
   var onlyDestroyFromAbove;
   function SearchLight(container, player, gameObj)
   {
      super(container,player,gameObj);
      this.hazardous = false;
      this.destroyWhenHit = true;
      this.onlyDestroyFromAbove = false;
   }
   function destroy()
   {
      super.destroy();
   }
   function init()
   {
      this._active = true;
   }
   function update()
   {
      if(this._active)
      {
         this.pointAtPlayer();
      }
   }
   function pointAtPlayer()
   {
      var _loc2_ = Math.atan((this._player.clip._y - this._asset._y) / (this._player.clip._x - this._asset._x));
      var _loc3_ = 180 * _loc2_ / 3.141592653589793;
      if(this._player.clip._x - this._asset._x >= 0)
      {
         _loc2_ += 3.141592653589793;
         _loc3_ += 180;
      }
      this._asset.beam._rotation = _loc3_;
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
