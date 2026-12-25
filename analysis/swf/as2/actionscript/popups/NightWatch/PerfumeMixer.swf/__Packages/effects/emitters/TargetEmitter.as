class effects.emitters.TargetEmitter extends effects.emitters.ParticleEmitter
{
   var _targetClip;
   var _targetPoint;
   function TargetEmitter()
   {
      super(arguments);
      this._targetPoint = new flash.geom.Point();
   }
   function updateTargetPoint(tx, ty)
   {
      this._targetPoint.x = tx;
      this._targetPoint.y = ty;
   }
   function resetParticle(particle)
   {
      if(this._targetClip != null)
      {
         particle.clip._xscale = 100 + this._targetClip._xscale;
         particle.clip._yscale = 100 + this._targetClip._yscale;
         particle.clip._alpha = this._targetClip._alpha;
         particle.clip._x = this._targetClip._x;
         particle.clip._y = this._targetClip._y;
      }
      else
      {
         particle.clip._x = this._targetPoint.x;
         particle.clip._y = this._targetPoint.y;
      }
      super.resetParticle(particle);
   }
   function duplicate()
   {
      var _loc2_ = new effects.emitters.TargetEmitter();
      this.cloneVariables(_loc2_);
      return _loc2_;
   }
   function cloneVariables(emitter)
   {
      super.cloneVariables(emitter);
      emitter.targetClip = this._targetClip;
      emitter.targetPoint = this._targetPoint;
   }
   function get targetClip()
   {
      return this._targetClip;
   }
   function set targetClip(targetClip)
   {
      this._targetClip = targetClip;
   }
   function get targetPoint()
   {
      return this._targetPoint;
   }
   function set targetPoint(targetPoint)
   {
      this._targetPoint = targetPoint;
   }
}
