function showTongue()
{
   if(!licking)
   {
      licking = true;
      tongue._visible = true;
      tongue._xscale = 0;
      tongue.onEnterFrame = function()
      {
         this._xscale += (100 - this._xscale) / 2;
         if(this._xscale > 98)
         {
            this.onEnterFrame = function()
            {
               this._xscale += (- this._xscale) / 2;
               if(this._xscale < 2)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
                  licking = false;
               }
            };
         }
      };
   }
}
tongue._visible = false;
