knob.onPress = function()
{
   this.startDrag(true,0,0,0,180);
   this.onEnterFrame = function()
   {
      num = Math.round(this._y / 25.714285714285715);
      this._parent._parent.theFrame = num + 1;
      i = 0;
      while(i < 8)
      {
         if(i == num)
         {
            this._parent._parent["l" + i].gotoAndStop(2);
         }
         else
         {
            this._parent._parent["l" + i].gotoAndStop(1);
         }
         i++;
      }
      this._parent.kb._y = this._y;
   };
};
knob.onRelease = knob.onReleaseOutside = function()
{
   this.stopDrag();
   delete this.onEnterFrame;
};
