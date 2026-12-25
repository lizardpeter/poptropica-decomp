class effects.emitters.PointEmitter extends effects.emitters.ParticleEmitter
{
   function PointEmitter()
   {
      super(arguments);
   }
   function getNew()
   {
      return new effects.emitters.PointEmitter();
   }
   function resetParticle(particle)
   {
      particle.__get__clip()._x = 0;
      particle.__get__clip()._y = 0;
      super.resetParticle(particle);
   }
   function duplicate()
   {
      var _loc2_ = new effects.emitters.PointEmitter();
      super.cloneVariables(_loc2_);
      return _loc2_;
   }
}
