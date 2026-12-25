function setupBreakers()
{
   var _loc4_ = undefined;
   for(var _loc3_ = 0; _loc3_ < gTotalBreakers; _loc3_++)
   {
      _loc4_ = this["breakerSwitch" + _loc3_];
      _loc4_.onRollOver = _root.useArrow;
      _loc4_.onPress = function()
      {
         toggleBreaker(this);
      };
   }
}
function toggleBreaker(breaker)
{
   breaker.play();
   if(breaker._name == "breakerSwitch2")
   {
      trace("rod");
      _root.camera.scene.rodrickLeave();
      _root.closePopup();
   }
}
var gTotalBreakers = 8;
setupBreakers();
