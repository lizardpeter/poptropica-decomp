class game.scene.location.SodaMachine extends game.scene.location.InputLocation
{
   function SodaMachine(clip, button)
   {
      super(clip, button);
      super.__set__type(game.scene.location.LocationType.SODA_MACHINE);
      super.__set__orderType(game.character.OrderType.SODA);
      super.__set__label("POUR SODA");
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
