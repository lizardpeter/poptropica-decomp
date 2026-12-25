class effects.particles.GasParticle extends effects.particles.Particle
{
   var clip;
   var time;
   var velX;
   var velY;
   var INITIAL_YVEL_MIN = -8;
   var GRAVITY = 0.6;
   var DIVIDER = 2;
   var FRICTION = 0.98;
   var FRICTION_BOUNCE = 0.8;
   var VEL_MIN = 2;
   var ALPHA_CHANGE = 5;
   function GasParticle()
   {
      super();
   }
   function duplicate()
   {
      var _loc2_ = new effects.particles.GasParticle();
      super.cloneVariables(_loc2_);
      return _loc2_;
   }
   function reset()
   {
      super();
      this.clip._visible = true;
      this.clip._alpha = 100;
      this.clip._y = 0;
      this.clip._x = 0;
      this.clip._xscale = 1;
      this.clip._yscale = 1;
      this.velX = 0;
      this.velY = -2;
      this.time = 0;
   }
   function increment()
   {
      this.velX += Math.random() * 0.3 - 0.15;
      this.clip._x += this.velX;
      this.clip._y += this.velY;
      this.clip._xscale += 2;
      this.clip._yscale += 2;
      this.clip._alpha -= 0.3;
   }
}
