btnUse.onRelease = function()
{
   if(_root.desc == "Farmhouse")
   {
      _root.camera.scene.useInvitation();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should save this\nfor the party tonight!");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
