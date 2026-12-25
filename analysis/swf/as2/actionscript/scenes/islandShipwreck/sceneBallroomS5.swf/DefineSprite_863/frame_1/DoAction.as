snowNumber = 15;
var flakes = new Array("snow");
i = 0;
while(i < snowNumber)
{
   newSnow = snow.attachMovie("star","snow" + i,i);
   newSnow._x = Math.random() * 10;
   newSnow._y = Math.random() * 10;
   newSnow.maxSnowSpeed = Math.random() * 10 + 10;
   newSnow.wind = Math.random() * 6;
   newSnow._xscale = newSnow._yscale = Math.random() * 50 + 50;
   newSnow.swapDepths(newSnow._xscale);
   prevSnow = newSnow;
   newSnow.onEnterFrame = function()
   {
      if(this._y < - mask_mc._height)
      {
         this._y = Math.random() * 10;
         if(this._x > mask_mc._x + mask_mc._width / 2 || this._x < mask_mc._x - mask_mc._width / 2)
         {
            this._x = Math.random() * 10;
         }
         else
         {
            this._x += this.wind - 4;
         }
      }
      else if(this._x > mask_mc._x + mask_mc._width / 2 || this._x < mask_mc._x - mask_mc._width / 2)
      {
         this._x = Math.random() * 10;
         if(this._y < - mask_mc._height)
         {
            this._y = Math.random() * 10;
         }
         else
         {
            this._y -= this.maxSnowSpeed + 1;
         }
      }
      else
      {
         this._y -= this.maxSnowSpeed + 1;
         this._x += this.wind - 4;
      }
   };
   i++;
}
