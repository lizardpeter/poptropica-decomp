class game.scene.location.Dishwasher extends game.scene.location.InputLocation
{
   function Dishwasher(clip, button)
   {
      super(clip, button);
      super.__set__type(game.scene.location.LocationType.DISHWASHER);
      super.__set__label("WASH DISH");
      super.__set__orderType(game.character.OrderType.DIRTY);
   }
}
