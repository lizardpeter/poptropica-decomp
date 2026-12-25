if(!_root.camera.scene.char.avatar.checkEvent("boardwalk_popcornFull"))
{
   btnUse._visible = false;
   backVector.popcorn._visible = false;
}
else
{
   btnUse._visible = true;
   backVector.popcorn._visible = true;
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.sharedContent.dumpPopcorn != undefined)
   {
      _root.camera.scene.char.avatar.deleteEvent("boardwalk_popcornFull");
      _root.camera.scene.sharedContent.dumpPopcorn();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t dump it here.");
   }
   _root.closePopup();
};
interactive = true;
