btnUse.onRelease = function()
{
   if(_root.FunBrain_so.data.ShrinkCarScene == _root.desc)
   {
      _root.camera.scene.car.useBattery();
   }
   else if(_root.desc == "LivingRoomShrunk")
   {
      _root.camera.scene.useBatteryWithRemote();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no reason to use\nthe battery here.");
   }
   _root.closePopup();
};
interactive = true;
