class game.scene.location.Trash extends game.scene.location.InputLocation
{
   function Trash(clip, button)
   {
      super(clip,button);
      super.type = game.scene.location.LocationType.TRASH;
      super.orderType = game.character.OrderType.DIRTY;
      super.label = "THROW AWAY ITEM";
   }
}
