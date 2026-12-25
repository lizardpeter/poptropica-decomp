var activeTarget = "";
this.onEnterFrame = function()
{
   if(this._currentframe > 2 && this._currentframe < 40)
   {
      activeTarget = "buffalo";
   }
   else if(this._currentframe > 85 && this._currentframe < 115)
   {
      activeTarget = "clop";
   }
   else if(this._currentframe > 185 && this._currentframe < 220)
   {
      activeTarget = "train";
   }
   else if(this._currentframe > 505 && this._currentframe < 520)
   {
      activeTarget = "kick";
   }
   else
   {
      activeTarget = "";
   }
};
