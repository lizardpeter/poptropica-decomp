var activeTarget = "";
this.onEnterFrame = function()
{
   if(this._currentframe > 125 && this._currentframe < 180)
   {
      activeTarget = "rain";
   }
   else if(this._currentframe > 445 && this._currentframe < 505)
   {
      activeTarget = "thunder";
   }
   else if(this._currentframe > 700 && this._currentframe < 730)
   {
      activeTarget = "balloon";
   }
   else if(this._currentframe > 790 && this._currentframe < 820)
   {
      activeTarget = "splash";
   }
   else
   {
      activeTarget = "";
   }
};
