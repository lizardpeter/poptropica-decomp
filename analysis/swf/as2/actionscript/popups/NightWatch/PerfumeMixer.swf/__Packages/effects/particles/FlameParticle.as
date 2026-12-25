class effects.particles.FlameParticle extends effects.particles.Particle
{
   var clip;
   var maxScale;
   var shrinking;
   var velY;
   var INITIAL_YVEL_MIN = -18;
   var INITIAL_YVEL_VARIANT = 5;
   var INITIAL_XVEL_MIN = 5;
   var GRAVITY = 0.9;
   var ROTATION_RANGE = 80;
   var ROTATION_STEP = 20;
   var SCALE_CHANGE = 5;
   var LIFE_MIN = 20;
   var LIFE_VARIANT = 4;
   var SCALE_MIN = 40;
   var SCALE_VARIANT = 20;
   var ALPHA_CHANGE = 5;
   function FlameParticle()
   {
      super();
   }
   function duplicate()
   {
      var _loc2_ = new effects.particles.FlameParticle();
      super.cloneVariables(_loc2_);
      return _loc2_;
   }
   function reset()
   {
      super();
      this.clip._visible = true;
      this.clip._rotation = Math.random() * 180 - 90;
      this.clip._x += Math.random() * 40 - 20;
      this.maxScale = Math.random() * 50 + 100;
      this.clip._xscale = this.clip._yscale = 0;
      this.velY = 0;
      this.shrinking = false;
   }
   function increment()
   {
      this.velY += -0.5;
      this.clip._y += this.velY;
      this.clip._x -= this.clip._x / 20;
      this.clip._rotation -= this.clip._rotation / 8;
      if(this.shrinking)
      {
         this.clip._xscale = this.clip._yscale += this.velY * 1;
         if(this.clip._xscale < 10)
         {
            this.clip._visible = false;
            super.end();
         }
      }
      else
      {
         this.clip._xscale = this.clip._yscale += 20;
         if(this.clip._xscale > this.maxScale)
         {
            this.shrinking = true;
         }
      }
   }
}
