function init()
{
   btnRetry.onRelease = function()
   {
      _root.camera.scene.doRetry();
   };
   btnQuit.onRelease = function()
   {
      _root.camera.scene.doQuit();
   };
   switch(_root.desc)
   {
      case "Rooftops":
         msg.gotoAndStop(1);
         break;
      case "MidwayRight":
         msg.gotoAndStop(2);
         break;
      case "MidwayLeft":
         msg.gotoAndStop(2);
         break;
      case "PinkertonCar":
         msg.gotoAndStop(2);
         break;
      case "TeslaCabin":
         msg.gotoAndStop(5);
         break;
      case "FerrisWheel":
         if(_root.camera.scene.startingOver)
         {
            msg.gotoAndStop(4);
         }
         else
         {
            msg.gotoAndStop(3);
         }
      default:
         return;
   }
}
_root.useArrow();
init();
_alpha = 0;
onEnterFrame = function()
{
   if(_alpha < 100)
   {
      _alpha = _alpha + 10;
   }
   else
   {
      delete onEnterFrame;
   }
};
