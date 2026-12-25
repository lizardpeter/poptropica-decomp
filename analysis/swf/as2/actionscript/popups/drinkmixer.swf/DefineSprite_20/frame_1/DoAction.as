function stopSpout()
{
   handle.gotoAndPlay("up");
   delete _parent.onEnterFrame;
   delete onEnterFrame;
   wait = 0;
}
function hexToRgb(val)
{
   var _loc1_ = {};
   _loc1_.red = val >> 16 & 0xFF;
   _loc1_.green = val >> 8 & 0xFF;
   _loc1_.blue = val & 0xFF;
   return _loc1_;
}
wait = 0;
hit.onPress = function()
{
   maxWait = (130 - _parent.glass.colorClip._yscale) / 6;
   handle.gotoAndPlay("down");
   _parent.onEnterFrame = function()
   {
      _parent.pour(hit._parent);
   };
   onEnterFrame = function()
   {
      wait++;
      if(wait > maxWait)
      {
         _parent.addColor(rgb.red,rgb.green,rgb.blue);
      }
      if(Math.abs(hit._xmouse) > hit._width / 2)
      {
         stopSpout();
      }
   };
};
hit.onRelease = stopSpout;
rgb = hexToRgb(dropColor);
