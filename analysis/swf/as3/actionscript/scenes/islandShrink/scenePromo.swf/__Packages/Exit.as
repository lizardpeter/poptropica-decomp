class Exit extends VelocityModifier
{
   function Exit(asset)
   {
      super(asset,0,new flash.geom.Point(0,0));
   }
   function checkPlayerHit(player)
   {
      if(!super.lock)
      {
         if(super.checkPlayerHit(player))
         {
            super.lock = true;
            super.exit();
            return true;
         }
      }
      return false;
   }
}
