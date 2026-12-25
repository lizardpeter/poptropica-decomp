if(_root.avatar.checkEvent("vampire_filledBucket") == true)
{
   if(_root.avatar.checkEvent("vampire_wateredVine") != true)
   {
      backVector.bucket.nextFrame();
   }
}
btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useBucket != undefined)
   {
      _root.camera.scene.useBucket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to\ndo with it here.");
   }
   _root.closePopup();
};
interactive = true;
