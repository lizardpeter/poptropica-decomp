class game.scene.location.BeerTap extends game.scene.location.InputLocation
{
   function BeerTap(clip, button)
   {
      super(clip, button);
      super.__set__type(game.scene.location.LocationType.BEER_TAP);
      super.__set__orderType(game.character.OrderType.BEER);
      super.__set__label("POUR ROOT BEER");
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
