stop();
btnExamine.onRelease = function()
{
   _root.popupClip.loadMovie("popups/bignate_comic.swf");
};
for(i = 2; i <= 9; i++)
{
   eventName = "gotComic" + i;
   if(!_root.camera.scene.char.avatar.checkEvent(eventName))
   {
      this["c" + i]._visible = false;
   }
}
interactive = true;
if(_root.camera.scene.char.avatar.checkEvent("completedComic"))
{
   nextFrame();
}
