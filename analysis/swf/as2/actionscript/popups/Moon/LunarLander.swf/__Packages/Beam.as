class Beam extends MovieClip
{
   var onEnterFrame;
   var t;
   function Beam()
   {
      super();
      this._visible = false;
   }
   function doPulse()
   {
      this._alpha = 0;
      this._visible = true;
      this.t = 0;
      this.onEnterFrame = this.doUpdate;
   }
   function fadeIn()
   {
      this.t += 0.2;
      this._alpha = 50 - 50 * Math.cos(this.t);
      if(this.t >= 3.141592653589793)
      {
         delete this.onEnterFrame;
         this._alpha = 100;
      }
   }
   function doUpdate()
   {
      this.t += 0.05;
      this._alpha = 50 - 50 * Math.cos(this.t);
   }
}
