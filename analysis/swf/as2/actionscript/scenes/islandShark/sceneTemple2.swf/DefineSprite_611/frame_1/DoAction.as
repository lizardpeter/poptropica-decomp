oddCount = 0;
sec0._visible = false;
i = 1;
while(i <= 40)
{
   sec = _parent.attachMovie("Section","sec" + i,1000 - i);
   sec.num = i;
   sec._x = sec0._x;
   sec._y = sec0._y;
   oddCount++;
   if(oddCount == 1)
   {
      sec._xscale = sec._yscale = 85;
   }
   else if(oddCount == 2)
   {
      sec._visible = false;
   }
   else if(oddCount != 3)
   {
      if(oddCount == 4)
      {
         sec._visible = false;
         oddCount = 0;
      }
   }
   if(sec.num != 1)
   {
      sec.face._visible = false;
   }
   sec.onEnterFrame = function()
   {
      this.lastX = this._x;
      this.lastY = this._y;
      this.lastRotation = this._rotation;
      if(this.num == 1)
      {
         lastSec = sec0;
      }
      else
      {
         lastSec = this._parent["sec" + (this.num - 1)];
      }
      this._x = lastSec._x;
      this._y = lastSec._y;
      this._rotation = lastSec._rotation;
   };
   i++;
}
