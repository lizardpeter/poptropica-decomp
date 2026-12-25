numPagesFound = 0;
for(i = 1; i <= 4; i++)
{
   eventToCheck = "backlot_gotPage" + i;
   if(_root.avatar.checkEvent(eventToCheck))
   {
      numPagesFound++;
   }
}
backVector.pages.gotoAndStop(numPagesFound);
btnExamine._visible = numPagesFound == 4;
btnExamine.onRelease = function()
{
   _root.popup("Backlot/movieScript.swf", true, true);
};
interactive = true;
