class game.scene.location.CoffeeMaker extends game.scene.location.InputLocation
{
   function CoffeeMaker(clip, button)
   {
      super(clip, button);
      super.__set__type(game.scene.location.LocationType.COFFEE_MAKER);
      super.__set__orderType(game.character.OrderType.COFFEE);
      super.__set__label("POUR COFFEE");
   }
}
