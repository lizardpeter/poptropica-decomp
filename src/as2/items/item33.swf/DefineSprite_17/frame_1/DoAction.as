if(_root.island != "Time" && _root.island != "FactMonster")
{
   btnUse._visible = false;
}
btnUse.onRelease = function()
{
   _root.popupClip.loadMovie("popups/timemachine.swf");
};
interactive = true;
