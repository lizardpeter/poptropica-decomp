function init()
{
   _visible = true;
   heatBlob._alpha = 0;
   onEnterFrame = makeEffects;
}
function makeEffects()
{
   laserLine._alpha = Math.random() * 75 + 25;
   if(heatBlob._alpha < 100)
   {
      heatBlob._alpha += 1;
   }
}
_visible = false;
