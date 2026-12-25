class game.scene.location.HostStand extends game.scene.location.Location
{
   function HostStand(clip)
   {
      super(clip);
      super.__set__type(game.scene.location.LocationType.HOSTSTAND);
   }
}
