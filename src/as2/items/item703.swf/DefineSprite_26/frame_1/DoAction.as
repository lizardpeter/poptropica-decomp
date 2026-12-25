btnUse.onRelease = function()
{
   if(_root.desc == "TrashRoom")
   {
      _root.camera.scene.useWalnut();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need for a walnut\nright now.");
   }
   _root.closePopup();
};
interactive = true;
