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
      case "SilvaOfficeShrunk02":
         fld1.text = "OK";
         fld2.text = "CANCEL";
         msg.gotoAndStop(2);
         break;
   }
}
_root.useArrow();
init();
_alpha = 0;
onEnterFrame = function()
{
   if(_alpha < 100)
   {
      _alpha += 10;
   }
   else
   {
      delete onEnterFrame;
   }
};
