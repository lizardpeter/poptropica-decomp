btnUse.onRelease = function()
{
   if(_root.FunBrain_so.data.ShrinkCarScene == _root.desc)
   {
      _root.camera.scene.car.useScrewDriver();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't need to use\nthe screwdriver here.");
   }
   _root.closePopup();
};
interactive = true;
