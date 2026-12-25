var myBitmapData = new flash.display.BitmapData(bitColorArea._width, bitColorArea._height, false, 13421772);
bitColorArea.attachBitmap(myBitmapData, this.getNextHighestDepth());
myBitmapData.draw(colorRegion);
newColor = "0x" + myBitmapData.getPixel(colorPick._x - bitColorArea._x, colorPick._y - bitColorArea._y).toString(16);
var colorPicked = new Color(_parent.buttColor);
var dripColor = new Color(_parent.drip);
colorPicked.setRGB(newColor);
barStart = bar._width / 2;
pickerFudge = 2;
sliderFudge = 10;
slider.onPress = function()
{
   startDrag(this, 0, bar._x + sliderFudge, bar._y + bar._height / 2, bar._width - sliderFudge, bar._y + bar._height / 2);
   this.onEnterFrame = function()
   {
      myBitmapData.draw(colorRegion);
      newColor = "0x" + myBitmapData.getPixel(colorPick._x - bitColorArea._x, colorPick._y - bitColorArea._y).toString(16);
      colorPicked.setRGB(newColor);
      curBarPos = this._x;
      if(curBarPos == barStart)
      {
         colorRegion.black._alpha = 0;
         colorRegion.white._alpha = 0;
      }
      else if(curBarPos < barStart)
      {
         colorRegion.white._alpha = 0;
         if(curBarPos <= bar._x + sliderFudge)
         {
            colorRegion.black._alpha = 100;
         }
         else
         {
            colorRegion.black._alpha = 0 - (curBarPos - 10 - barStart / 100 - 100);
         }
      }
      else if(curBarPos > barStart)
      {
         colorRegion.black._alpha = 0;
         if(curBarPos >= bar._width - sliderFudge)
         {
            colorRegion.white._alpha = 100;
         }
         else
         {
            colorRegion.white._alpha = curBarPos + 10 - barStart / 100 - 100;
         }
      }
   };
};
colorPick.onRollOver = colorRegion.onRollOver = slider.onRollOver = _root.popupBack.btnClose.onRollOver = _root.useArrow;
slider.onRelease = slider.onReleaseOutside = function()
{
   this.stopDrag();
   delete this.onEnterFrame;
};
colorPick.onPress = colorRegion.onPress = function()
{
   startDrag(colorPick, 1, colorRegion.white._x + pickerFudge, colorRegion.white._y + pickerFudge, colorRegion.white._width - pickerFudge, colorRegion.white._height - pickerFudge);
   colorPick.onEnterFrame = function()
   {
      newColor = "0x" + myBitmapData.getPixel(this._x - bitColorArea._x, this._y - bitColorArea._y).toString(16);
      colorPicked.setRGB(newColor);
   };
};
colorPick.onRelease = colorRegion.onRelease = colorPick.onReleaseOutside = colorRegion.onReleaseOutside = function()
{
   colorPick.stopDrag();
   delete colorPick.onEnterFrame;
};
