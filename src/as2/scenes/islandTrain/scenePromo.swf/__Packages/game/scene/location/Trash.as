class game.scene.location.Trash extends game.scene.location.InputLocation
{
   function Trash(clip, button)
   {
      super(clip, button);
      super.__set__type(game.scene.location.LocationType.TRASH);
      super.__set__orderType(game.character.OrderType.DIRTY);
      super.__set__label("THROW AWAY ITEM");
   }
}
