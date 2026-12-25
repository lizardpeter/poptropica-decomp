i = 1;
while(i <= 3)
{
   eventName = "japan_gotHaiku" + i;
   if(!_root.avatar.checkEvent(eventName))
   {
      backVector["haiku" + i]._visible = false;
   }
   i++;
}
btnExamine.onRelease = function()
{
   _root.popup("Japan/haiku.swf",true);
};
