btnUse.onRelease = function()
{
   if(_root.camera.scene.UseBlueberries != undefined)
   {
      _root.camera.scene.UseBlueberries();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I really shouldn't\neat these right now.");
   }
   _root.closePopup();
};
interactive = true;
