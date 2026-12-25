btnUse.onRelease = function()
{
   if(_root.desc == "GatedMansions")
   {
      _root.camera.scene.useDrink();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I'm not thirsty.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
