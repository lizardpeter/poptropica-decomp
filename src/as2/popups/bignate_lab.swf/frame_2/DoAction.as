function hexToRgb(val)
{
   var _loc1_ = {};
   _loc1_.red = val >> 16 & 255;
   _loc1_.green = val >> 8 & 255;
   _loc1_.blue = val & 255;
   return _loc1_;
}
function setHex()
{
   rgb = hexToRgb(dropColor);
}
function addColor()
{
   if(bottle.liquid._y == 0)
   {
      newR = rgb.red;
      newG = rgb.green;
      newB = rgb.blue;
      bottle.liquid._y = -1;
   }
   newR += (rgb.red - newR) / mixFactor;
   newG += (rgb.green - newG) / mixFactor;
   newB += (rgb.blue - newB) / mixFactor;
   drinkCT.redOffset = Math.round(newR);
   drinkCT.greenOffset = Math.round(newG);
   drinkCT.blueOffset = Math.round(newB);
   trans.colorTransform = drinkCT;
}
heatGlow._alpha = 0;
dropColor = 30207;
mixFactor = 40;
newR = 0;
newG = 0;
newB = 0;
takeClick._visible = false;
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
onEnterFrame = function()
{
   if(drinkCT.greenOffset > 100 && drinkCT.greenOffset < 130 && drinkCT.blueOffset > 50 && heatGlow._alpha > 25)
   {
      takeClick._visible = true;
      smoking = true;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 90)
         {
            _root.camera.scene.getStinkBomb();
            _root.pointer.gotoAndStop("loading");
            _root.unPauseGame();
            _root.popupBack._visible = false;
            _root.popupClip.removeMovieClip();
         }
      };
   }
   else
   {
      smoking = false;
   }
};
var trans = new flash.geom.Transform(bottle.liquid);
var drinkCT = new flash.geom.ColorTransform(1, 1, 1, 1, newR, newG, newB, 0);
trans.colorTransform = drinkCT;
