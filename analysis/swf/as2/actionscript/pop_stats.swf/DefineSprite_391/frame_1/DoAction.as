function addText(txt)
{
   newsText._y = 0;
   newsText.htmlText += txt;
   if(newsText.textHeight > 135)
   {
      btnScrollDown._alpha = 100;
   }
}
newsText.autoSize = true;
var vel = 0;
var maxVel = 8;
var accel = 0;
btnScrollUp.onRollOver = _root.useArrow;
btnScrollDown.onRollOver = _root.useArrow;
btnScrollUp.onPress = function()
{
   if(this._alpha < 100)
   {
      return undefined;
   }
   accel = 1.2;
   btnScrollDown._alpha = 100;
};
btnScrollDown.onPress = function()
{
   if(this._alpha < 100)
   {
      return undefined;
   }
   accel = -1.2;
   btnScrollUp._alpha = 100;
};
btnScrollUp.onRelease = btnScrollUp.onReleaseOutside = btnScrollDown.onRelease = btnScrollDown.onReleaseOutside = function()
{
   accel = 0;
};
onEnterFrame = function()
{
   vel += Math.abs(vel) < maxVel ? accel : 0;
   vel *= 0.8;
   if(Math.abs(vel) < 0.2)
   {
      vel = 0;
   }
   newsText._y += vel;
   if(newsText._y > 0 && vel > 0)
   {
      newsText._y = 0;
      vel = 0;
      accel = 0;
      btnScrollUp._alpha = 25;
   }
   if(newsText._y < 130 - newsText.textHeight && vel < 0)
   {
      newsText._y = 130 - newsText.textHeight;
      vel = 0;
      accel = 0;
      btnScrollDown._alpha = 25;
   }
};
