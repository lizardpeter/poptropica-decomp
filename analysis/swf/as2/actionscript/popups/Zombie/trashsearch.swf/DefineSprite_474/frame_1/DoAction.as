function pickup()
{
   this.offsetX = this._x - _xmouse;
   this.offsetY = this._y - _ymouse;
   this.onEnterFrame = function()
   {
      this.dist = Math.sqrt(_xmouse * _xmouse + _ymouse * _ymouse);
      if(this.dist < this.maxR)
      {
         this.nextX = _xmouse + this.offsetX;
         this.nextY = _ymouse + this.offsetY;
      }
      else
      {
         mouseRadians = Math.atan(_ymouse / _xmouse);
         if(_xmouse >= 0)
         {
            mouseRadians += 3.141592653589793;
         }
         this.nextX = (- this.maxR) * Math.cos(mouseRadians);
         this.nextY = (- this.maxR) * Math.sin(mouseRadians);
      }
      this._x += (this.nextX - this._x) / 2;
      this._y += (this.nextY - this._y) / 2;
   };
}
function drop()
{
   delete this.onEnterFrame;
}
r1 = 100;
r2 = 160;
numLevels = 5;
numScraps = 9;
rStep = (r2 - r1) / numLevels;
scrapCount = 0;
scrapsPerLevel = 16;
brightness = -50;
trashShadow.swapDepths(10000);
key.onPress = function()
{
   delete this.onPress;
   key.swapDepths(20000);
   key.accel = 0;
   key.speed = 0;
   key.wait = 0;
   key.onEnterFrame = function()
   {
      this.accel = (250 - this._xscale) / 10;
      this.speed += this.accel;
      this.speed *= 0.9;
      this._xscale = this._yscale += this.speed;
      this._rotation += (- this._rotation) / 8;
      this.wait++;
      if(this.wait > 60)
      {
         _root.unPauseGame();
         _root.popupBack._visible = false;
         _root.camera.scene.getSodaPop();
         _root.popupClip.removeMovieClip();
      }
   };
};
i = 0;
while(i <= numLevels - 1)
{
   j = 1;
   while(j <= scrapsPerLevel)
   {
      if(i > 2)
      {
         numScraps = 9;
      }
      scrapCount++;
      scrapNum = Math.ceil(Math.random() * numScraps);
      trace(scrapNum);
      scrap = attachMovie("Scrap" + scrapNum,"scrap" + scrapCount,scrapCount);
      scrap.radians = Math.random() * 3.141592653589793 * 2;
      scrap.maxR = r1 + i * rStep;
      scrap.r = Math.random() * scrap.maxR;
      scrap._x = scrap.r * Math.cos(scrap.radians);
      scrap._y = scrap.r * Math.sin(scrap.radians);
      scrap._xscale = scrap._yscale = scrap.maxR / 2;
      scrap._rotation = Math.random() * 360;
      scrap.onPress = pickup;
      scrap.onRelease = scrap.onReleaseOutside = drop;
      brightness = 112 - (r2 - i * rStep) / 1;
      var myElements_array = [1,0,0,0,brightness,0,1,0,0,brightness,0,0,1,0,brightness,0,0,0,1,0];
      var myColorMatrix_filter = new flash.filters.ColorMatrixFilter(myElements_array);
      scrap.filters = [myColorMatrix_filter];
      j++;
   }
   i++;
}
