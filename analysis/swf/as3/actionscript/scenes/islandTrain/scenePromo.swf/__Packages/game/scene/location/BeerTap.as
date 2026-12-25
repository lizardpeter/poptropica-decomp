class game.scene.location.BeerTap extends game.scene.location.InputLocation
{
   var _animationClip;
   function BeerTap(clip, button)
   {
      super(clip,button);
      super.type = game.scene.location.LocationType.BEER_TAP;
      super.orderType = game.character.OrderType.BEER;
      super.label = "POUR ROOT BEER";
   }
   function begin()
   {
      super.begin();
      this._animationClip.play();
   }
   function end()
   {
      super.end();
      this._animationClip.gotoAndStop(1);
   }
   function reset()
   {
      super.reset();
      this._animationClip.gotoAndStop(1);
   }
   function activationCompleteEvent(event)
   {
      super.activationCompleteEvent(event);
      this._animationClip.gotoAndStop(1);
   }
}
