function updatePieces()
{
   i = 1;
   while(i <= 3)
   {
      eventName = "japan_gotHaiku" + i;
      if(!_root.avatar.checkEvent(eventName,"Japan"))
      {
         this["haiku" + i]._visible = false;
      }
      i++;
   }
}
_root.avatar.updateIslandData("Japan",Delegate.create(this,updatePieces));
