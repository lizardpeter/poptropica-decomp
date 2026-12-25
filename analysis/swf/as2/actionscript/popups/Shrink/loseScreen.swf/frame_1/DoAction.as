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
   var _loc0_;
   if((_loc0_ = _root.desc) === "SilvaOfficeShrunk02")
   {
      fld1.text = "OK";
      fld2.text = "CANCEL";
      msg.gotoAndStop(2);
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
