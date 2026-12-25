class game.scene.location.Dishwasher extends game.scene.location.InputLocation
{
   function Dishwasher(clip, button)
   {
      super(clip,button);
      super.type = game.scene.location.LocationType.DISHWASHER;
      super.label = "WASH DISH";
      super.orderType = game.character.OrderType.DIRTY;
   }
}
