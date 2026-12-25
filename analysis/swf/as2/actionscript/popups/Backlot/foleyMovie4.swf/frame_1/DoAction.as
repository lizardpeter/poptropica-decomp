var activeTarget = "";
this.onEnterFrame = function()
{
   if(this._currentframe > 115 && this._currentframe < 135)
   {
      activeTarget = "fan";
   }
   else if(this._currentframe > 220 && this._currentframe < 245)
   {
      activeTarget = "stomp";
   }
   else if(this._currentframe > 395 && this._currentframe < 425)
   {
      activeTarget = "gorilla";
   }
   else if(this._currentframe > 710 && this._currentframe < 740)
   {
      activeTarget = "wind";
   }
   else
   {
      activeTarget = "";
   }
};
