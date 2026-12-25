class Target extends game3d.Entity
{
   var _rotation;
   var mouth;
   var noScale;
   var omega;
   var onEnterFrame;
   var tAngle;
   var RAD_PER_DEG = 0.017453292519943295;
   var MIN_ANGLE = -160;
   var MAX_ANGLE = 43.199999999999996;
   var MAX_OMEGA = 3;
   var DEG_PER_RAD = 57.29577951308232;
   function Target()
   {
      super();
      this.hitType = 2;
      this.noScale = true;
   }
   function hitMouth(mc)
   {
      return mc.hitTest(this.mouth);
   }
   function doStart()
   {
      this.omega = -2 + 4 * Math.random();
      this.tAngle = this.MIN_ANGLE + Math.random() * (this.MAX_ANGLE - this.MIN_ANGLE);
      this.onEnterFrame = this.doTurn;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doTurn()
   {
      if(Math.abs(this._rotation - this.tAngle) < 4)
      {
         this.tAngle = this.MIN_ANGLE + Math.random() * (this.MAX_ANGLE - this.MIN_ANGLE);
      }
      if(this.tAngle > this._rotation)
      {
         this.omega += 0.8;
      }
      else
      {
         this.omega -= 0.8;
      }
      if(Math.abs(this.omega) > this.MAX_OMEGA)
      {
         this.omega = this.omega <= 0 ? - this.MAX_OMEGA : this.MAX_OMEGA;
      }
      this._rotation += this.omega;
   }
}
