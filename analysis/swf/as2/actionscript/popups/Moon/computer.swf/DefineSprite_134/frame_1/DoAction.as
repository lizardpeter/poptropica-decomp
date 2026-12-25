var doorOpen = false;
this.onEnterFrame = function()
{
   var _loc3_ = _parent._parent._parent.knobValue;
   if(_loc3_ > 0)
   {
      up._height = _loc3_ / 88 * 96;
      if(doorOpen == false)
      {
         if(_loc3_ >= 88 && !_root.camera.scene.char.avatar.checkEvent("moon_vehicleDoorOpen"))
         {
            _root.camera.scene.char.avatar.completeEvent("moon_vehicleDoorOpen");
            _parent.doorGraphic.play();
            doorOpen = true;
         }
      }
   }
   else
   {
      up._height = 1;
   }
   if(_loc3_ < 0)
   {
      down._height = Math.abs(_loc3_ / 87) * 96;
   }
   else
   {
      down._height = 1;
   }
};
