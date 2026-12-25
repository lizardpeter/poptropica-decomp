stop();
btnExamine.onRelease = function()
{
   _root.popupClip.loadMovie("popups/bignate_comic.swf");
};
i = 2;
while(i <= 9)
{
   eventName = "gotComic" + i;
   if(!_root.camera.scene.char.avatar.checkEvent(eventName))
   {
      this["c" + i]._visible = false;
   }
   i++;
}
interactive = true;
if(_root.camera.scene.char.avatar.checkEvent("completedComic"))
{
   nextFrame();
}
