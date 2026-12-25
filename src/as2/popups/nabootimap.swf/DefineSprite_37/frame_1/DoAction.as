stop();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
bg._x = bgVector._x;
bg._y = bgVector._y;
speckCount = 0;
for(i = 1; i <= 1000; i++)
{
   speckCount++;
   speck = bgVector.attachMovie("Speck", "speck" + speckCount, speckCount);
   speck._x = Math.random() * (bgVector._width - 100) + 50;
   speck._y = Math.random() * (bgVector._height - 100) + 50;
   speck._rotation = Math.random() * 360;
   speck._xscale = Math.random() * 100 + 10;
   speck._yscale = Math.random() * 100 + 10;
   speck._alpha = Math.random() * 75 + 25;
}
var bgBitmap = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
