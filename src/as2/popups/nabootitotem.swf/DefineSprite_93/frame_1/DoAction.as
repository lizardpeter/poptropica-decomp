this._yscale = 0;
wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 60)
   {
      if(this._yscale < 100)
      {
         this._yscale += 4;
      }
   }
};
