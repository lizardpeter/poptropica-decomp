var activeTarget = "";
this.onEnterFrame = function()
{
   if(this._currentframe > 125 && this._currentframe < 155)
   {
      activeTarget = "flare";
   }
   else if(this._currentframe > 210 && this._currentframe < 240)
   {
      activeTarget = "plates";
   }
   else if(this._currentframe > 335 && this._currentframe < 400)
   {
      activeTarget = "bear";
   }
   else if(this._currentframe > 465 && this._currentframe < 495)
   {
      activeTarget = "ghost";
   }
   else
   {
      activeTarget = "";
   }
};
