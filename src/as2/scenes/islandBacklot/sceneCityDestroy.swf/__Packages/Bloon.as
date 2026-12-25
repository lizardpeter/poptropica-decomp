class Bloon extends GameElemBase
{
   function Bloon(container, player, gameObj) /*: 6 5 4 3 */
   {
      super(container, player, gameObj);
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
   function init() /*: 6 */
   {
      com.greensock.TweenMax.to(this._asset, 1, {_y: this._asset._y - 10, ease: com.greensock.easing.Sine.easeInOut, repeat: -1, yoyo: true});
   }
   function update()
   {
   }
   function get hitShape()
   {
      return this._asset;
   }
   function hit()
   {
      this._asset.bloon.play();
      this._asset.mcString.play();
      this._active = false;
      com.greensock.TweenMax.killTweensOf(this._asset);
   }
}
