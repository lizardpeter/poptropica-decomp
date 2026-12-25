function updatePieces()
{
   for(i = 1; i <= 3; i++)
   {
      eventName = "japan_gotHaiku" + i;
      if(!_root.avatar.checkEvent(eventName, "Japan"))
      {
         this["haiku" + i]._visible = false;
      }
   }
}
_root.avatar.updateIslandData("Japan", Delegate.create(this, updatePieces));
