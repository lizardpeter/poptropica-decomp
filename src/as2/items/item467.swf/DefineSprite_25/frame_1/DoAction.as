btnUse.onRelease = function()
{
   if(_root.desc == "Beach" || _root.desc == "UnderBoardwalk")
   {
      _root.camera.scene.useMetalDetector();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nmetal detector here.");
   }
   _root.closePopup();
};
interactive = true;
