btnUse.onRelease = function()
{
   if(_root.desc == "PoseidonTemple")
   {
      _root.camera.scene.useWater();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No point in\nusing it here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
