nextDepth = 0;
i = 1;
while(i <= 6)
{
   curFile = this["p" + i];
   curFile.onPress = function()
   {
      nextDepth++;
      this.swapDepths(nextDepth);
      this.xOffset = this._xmouse;
      this.yOffset = this._ymouse;
      this.onEnterFrame = function()
      {
         this._x += (_xmouse - (this._x + this.xOffset)) / 4;
         this._y += (_ymouse - (this._y + this.yOffset)) / 4;
         this._rotation = (_xmouse - (this._x + this.xOffset)) / 4;
      };
   };
   curFile.onRelease = curFile.onReleaseOutside = function()
   {
      this.onEnterFrame = function()
      {
         this._rotation += (- this._rotation) / 4;
      };
   };
   i++;
}
