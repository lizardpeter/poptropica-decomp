numPagesFound = 0;
i = 1;
while(i <= 4)
{
   eventToCheck = "backlot_gotPage" + i;
   if(_root.avatar.checkEvent(eventToCheck))
   {
      numPagesFound++;
   }
   i++;
}
backVector.pages.gotoAndStop(numPagesFound);
btnExamine._visible = numPagesFound == 4;
btnExamine.onRelease = function()
{
   _root.popup("Backlot/movieScript.swf",true,true);
};
interactive = true;
