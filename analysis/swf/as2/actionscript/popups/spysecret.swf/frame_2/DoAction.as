nextDepth = 0;
limit = 470;
i = 1;
while(i <= 1)
{
   curSheet = this["sheet" + i];
   curSheet.gotoAndStop(i - 4);
   curSheet.back = this["back" + i];
   curSheet.onPress = function()
   {
      this.xOffset = this._xmouse;
      this.yOffset = this._ymouse;
      this.onEnterFrame = function()
      {
         this._x += (_xmouse - (this._x + this.xOffset)) / 4;
         this._y += (_ymouse - (this._y + this.yOffset)) / 4;
         if(this._x >= limit)
         {
            this._x = limit;
         }
         if(this._x > limit - 70)
         {
            this._rotation += (- this._rotation) / 4;
         }
         else
         {
            this._rotation += ((_xmouse - (this._x + this.xOffset)) / 8 - this._rotation) / 4;
         }
      };
   };
   curSheet.onRelease = curSheet.onReleaseOutside = function()
   {
      this.onEnterFrame = function()
      {
         this._rotation += (- this._rotation) / 4;
      };
   };
   i++;
}
