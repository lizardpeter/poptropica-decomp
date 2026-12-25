scene = _root.camera.scene;
char = scene.char;
if(_root.camera.scene.char.avatar.itemFrame == "flashlight")
{
   btnEquip._visible = false;
}
else
{
   btnRemove._visible = false;
}
btnEquip.onRelease = function()
{
   if(scene.sharedContent.useFlashlight != undefined)
   {
      scene.sharedContent.useFlashlight();
   }
   else
   {
      _root.manualSay(char, "I can't use this here.");
   }
   _root.closePopup();
};
btnRemove.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.closePopup();
};
interactive = true;
