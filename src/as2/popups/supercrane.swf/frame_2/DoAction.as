function positionHandle()
{
   delY = baseY - handle._y;
   bar1._yscale = bar2._yscale = delY / radius * 100;
   handleShadow._y = handle._y;
   handleShadow._x = baseX - 100 * Math.cos(Math.abs(delY) / radius * 3.141592653589793 / 2);
   handle._xscale = handle._yscale = 30 * Math.cos(Math.abs(delY) / radius * 3.141592653589793 / 2) + 100;
   bar1._rotation = 100 - handle._xscale;
   bar2._rotation = -100 + handle._xscale;
   if(delY < 0)
   {
      bar1._rotation *= -1;
      bar2._rotation *= -1;
   }
   barShadow1._rotation = barShadow2._rotation = delY / radius * 90 - 90;
}
radius = 120;
baseX = 320;
baseY = 260;
upLimit = baseY - radius;
downLimit = baseY + radius;
if(_root.camera.scene.magnetOff)
{
   greenLight._visible = false;
   handle._y = downLimit;
   positionHandle();
}
else
{
   redLight._visible = false;
}
handle.onPress = function()
{
   dragging = true;
};
handle.onRelease = handle.onReleaseOutside = function()
{
   dragging = false;
};
onEnterFrame = function()
{
   if(dragging)
   {
      handle._y = _ymouse;
   }
   if(handle._y < upLimit)
   {
      handle._y = upLimit;
      greenLight._visible = true;
      redLight._visible = false;
      if(_root.camera.scene.magnetOff)
      {
         wait = 0;
         _root.takeClick._visible = true;
         onEnterFrame = function()
         {
            wait++;
            if(wait > 15)
            {
               _root.camera.scene.smash2();
               _root.unPauseGame();
               _root.popupBack._visible = false;
               _root.popupClip.removeMovieClip();
            }
         };
      }
   }
   else if(handle._y > downLimit)
   {
      handle._y = downLimit;
      greenLight._visible = false;
      redLight._visible = true;
      if(!_root.camera.scene.magnetOff)
      {
         wait = 0;
         _root.takeClick._visible = true;
         onEnterFrame = function()
         {
            wait++;
            if(wait > 15)
            {
               _root.camera.scene.smash1();
               _root.unPauseGame();
               _root.popupBack._visible = false;
               _root.popupClip.removeMovieClip();
            }
         };
      }
   }
   positionHandle();
};
