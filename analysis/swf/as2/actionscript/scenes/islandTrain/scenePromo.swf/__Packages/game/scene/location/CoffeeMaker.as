class game.scene.location.CoffeeMaker extends game.scene.location.InputLocation
{
   function CoffeeMaker(clip, button)
   {
      super(clip,button);
      super.type = game.scene.location.LocationType.COFFEE_MAKER;
      super.orderType = game.character.OrderType.COFFEE;
      super.label = "POUR COFFEE";
   }
}
