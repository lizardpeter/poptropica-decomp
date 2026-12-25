class SpeedMeter extends MovieClip
{
   var arrow;
   var glow;
   var onEnterFrame;
   var t;
   var ymax;
   var ymin = 43;
   var yalarm = 109;
   function SpeedMeter()
   {
      super();
      this._visible = this.glow._visible = false;
      this.t = 0;
      this.ymax = this.arrow._y;
   }
   function update(pct)
   {
      this.arrow._y = this.ymax + pct * (this.ymin - this.ymax);
      if(this.arrow._y < this.yalarm)
      {
         this.onEnterFrame = this.doAlarm;
         if(this.glow._visible == false)
         {
            this.glow._visible = true;
         }
      }
   }
   function inDanger()
   {
      if(this.arrow._y < this.yalarm)
      {
         return true;
      }
      return false;
   }
   function doAlarm()
   {
      this.t += 0.1;
      this.glow._alpha = 50 - 50 * Math.cos(this.t);
      if(this.arrow._y > this.yalarm)
      {
         this.onEnterFrame = this.fadeOut;
      }
   }
   function fadeOut()
   {
      this.glow._alpha -= this.glow._alpha / 4;
      if(this.glow._alpha <= 2)
      {
         delete this.onEnterFrame;
         this.glow._visible = false;
         this.t = 0;
      }
   }
}
