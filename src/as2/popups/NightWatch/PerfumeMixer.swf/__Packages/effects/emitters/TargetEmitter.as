class effects.emitters.TargetEmitter extends effects.emitters.ParticleEmitter
{
   function TargetEmitter()
   {
      super(arguments);
      this._targetPoint = new flash.geom.Point();
   }
   function updateTargetPoint(tx, ty) /*: 4 3 2 */
   {
      this._targetPoint.x = tx;
      this._targetPoint.y = ty;
   }
   function resetParticle(particle)
   {
      if(this._targetClip != null)
      {
         particle.__get__clip()._xscale = 100 + this._targetClip._xscale;
         particle.__get__clip()._yscale = 100 + this._targetClip._yscale;
         particle.__get__clip()._alpha = this._targetClip._alpha;
         particle.__get__clip()._x = this._targetClip._x;
         particle.__get__clip()._y = this._targetClip._y;
      }
      else
      {
         particle.__get__clip()._x = this._targetPoint.x;
         particle.__get__clip()._y = this._targetPoint.y;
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
      emitter.__set__targetClip(this._targetClip);
      emitter.__set__targetPoint(this._targetPoint);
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
