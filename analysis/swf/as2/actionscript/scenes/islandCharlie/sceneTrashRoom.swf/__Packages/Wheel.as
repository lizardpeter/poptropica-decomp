class Wheel extends MovieClip
{
   var omega;
   var onEnterFrame;
   var started;
   var tOmega;
   var vectorArt;
   function Wheel()
   {
      super();
      this.omega = 0;
      _root.convertToBitmap(this.vectorArt,true);
   }
   function doStart(s)
   {
      this.tOmega = s;
      this.started = true;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.tOmega != this.omega)
      {
         this.omega += (this.tOmega - this.omega) / 10;
         if(Math.abs(this.tOmega - this.omega) < 1)
         {
            this.omega = this.tOmega;
            if(this.omega == 0)
            {
               delete this.onEnterFrame;
            }
         }
      }
      this._rotation += this.omega;
   }
   function setTarget(s)
   {
      this.tOmega = s;
   }
   function setOmega(s)
   {
      this.tOmega = this.omega = s;
   }
}
