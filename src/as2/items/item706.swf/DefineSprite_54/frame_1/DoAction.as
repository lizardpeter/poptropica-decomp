btnExamine.onRelease = function()
{
   _root.popup("Zombie/notebook.swf", true, true);
};
if(!_root.avatar.FunBrain_so.data.zombieClueFrame)
{
   _root.avatar.FunBrain_so.data.zombieClueFrame = 1;
}
backVector.clues.gotoAndStop(_root.avatar.FunBrain_so.data.zombieClueFrame);
interactive = true;
