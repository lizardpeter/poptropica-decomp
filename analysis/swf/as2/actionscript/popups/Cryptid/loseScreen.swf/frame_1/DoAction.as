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
      case "HelicopterChase":
         msg.gotoAndStop(1);
         break;
      case "HelicopterMap":
         msg.gotoAndStop(2);
         break;
      case "HimalayaClimb":
         msg.gotoAndStop(3);
         break;
      case "Surf":
         msg.gotoAndStop(4);
      default:
         return;
   }
}
bg.onRollOver = _root.useArrow;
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
