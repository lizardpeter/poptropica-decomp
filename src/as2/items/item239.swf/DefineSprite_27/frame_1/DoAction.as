function useMatches()
{
   if(_root.camera.scene.overlay.shape._visible)
   {
      _root.camera.scene.overlay.shape.nextFrame();
      _root.avatar.itemFrame = "cryptidLantern";
      _root.avatar.loadPart("item", "cryptidLantern");
      _root.camera.scene.gateExit._visible = true;
      _root.camera.scene.overlay.holdingLantern = true;
   }
   _root.avatar.completeEvent("cryptid_usedMatches");
   _root.avatar.deleteItem(239);
   _root.pickedItem = 238;
   _root.popupBack._visible = false;
   _root.popup("getcard.swf");
}
btnUse.onRelease = function()
{
   if(_root.avatar.checkItem(238))
   {
      useMatches();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I have nothing to light.");
      _root.popupBack.btnClose.onRelease();
   }
};
interactive = true;
