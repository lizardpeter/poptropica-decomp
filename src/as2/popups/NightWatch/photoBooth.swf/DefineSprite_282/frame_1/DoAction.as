knob.onPress = function()
{
   this.startDrag(true, 0, 0, 0, 180);
   this.onEnterFrame = function()
   {
      focusDistance = this._parent._parent.focusTarget - this._y;
      if(focusDistance < 0)
      {
         focusDistance *= -1;
      }
      alphaAmount = focusDistance;
      focusDistance = Math.floor(focusDistance / 10);
      this._parent._parent.blurAmount = focusDistance;
      this._parent._parent.great_mc._alpha = 100 - alphaAmount;
      if(focusDistance == 0)
      {
         this._parent._parent.great_mc.great_txt._alpha = 60;
      }
      else
      {
         this._parent._parent.great_mc.great_txt._alpha = 0;
      }
      this._parent.kb._y = this._y;
   };
};
knob.onRelease = knob.onReleaseOutside = function()
{
   this.stopDrag();
   delete this.onEnterFrame;
};
