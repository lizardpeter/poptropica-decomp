class game.scene.location.Entrance extends game.scene.location.Location
{
   function Entrance(clip)
   {
      super(clip);
      super.type = game.scene.location.LocationType.ENTRANCE;
   }
}
