if(_root.avatar.FunBrain_so.data.zombieCameraEquipped)
{
   btnEquip._visible = false;
}
else
{
   btnRemove._visible = false;
}
btnEquip.onRelease = btnRemove.onRelease = function()
{
   if(_root.camera.scene.sharedContent.equipCamera != undefined)
   {
      _root.camera.scene.sharedContent.equipCamera();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t use this here.");
   }
   _root.closePopup();
};
interactive = true;
