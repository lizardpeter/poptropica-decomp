for(i = 1; i <= 3; i++)
{
   eventName = "japan_gotHaiku" + i;
   if(!_root.avatar.checkEvent(eventName))
   {
      backVector["haiku" + i]._visible = false;
   }
}
btnExamine.onRelease = function()
{
   _root.popup("Japan/haiku.swf", true);
};
