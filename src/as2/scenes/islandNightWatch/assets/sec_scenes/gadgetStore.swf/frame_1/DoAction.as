function setupPotty()
{
   potty.onEnterFrame = function()
   {
      potty._rotation = randRange(-2, 2);
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
if(_root.camera.scene.sharedContent.alertStage == 5)
{
   if(_root.camera.scene.char.avatar.checkEvent("nightwatch_snakeIsMissing"))
   {
      if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_sawSnakeInGadget"))
      {
         setupPotty();
      }
   }
}
