function openDoor()
{
   onEnterFrame = function()
   {
      this._xscale += (-30 - this._xscale) / 4;
      if(this._xscale < 0)
      {
         shape._alpha = 100;
      }
      if(this._xscale < -29)
      {
         this._xscale = -30;
         delete this.onEnterFrame;
      }
   };
}
function closeDoor()
{
   onEnterFrame = function()
   {
      this._xscale += (100 - this._xscale) / 4;
      if(this._xscale > 0)
      {
         shape._alpha = 0;
      }
      if(this._xscale > 99)
      {
         this._xscale = 100;
         delete this.onEnterFrame;
      }
   };
}
