btnUse.onRelease = function()
{
   if(_root.desc == "HallwayCloset")
   {
      _root.camera.scene.useSupplyKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This key goes to the\nMuseum Supply Room.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
