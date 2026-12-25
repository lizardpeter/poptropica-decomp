class effects.EffectsManager
{
   var _effects;
   static var FLAME = "effect_flame";
   var _numActiveEffects = 0;
   var _atEnd = false;
   var _isActive = false;
   function EffectsManager()
   {
      trace("EffectsManager new");
      this.init();
   }
   function init()
   {
      this._isActive = false;
      this._atEnd = false;
      this._effects = new Array();
   }
   function update()
   {
      var _loc2_;
      if(this._isActive)
      {
         _loc2_ = 0;
         while(_loc2_ < this._effects.length)
         {
            this._effects[_loc2_].update(this);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function makeActive()
   {
      this._atEnd = false;
      this._isActive = true;
      this._numActiveEffects = 0;
   }
   function start()
   {
      var _loc2_ = 0;
      this._atEnd = false;
      this._isActive = true;
      this._numActiveEffects = 0;
      while(_loc2_ < this._effects.length)
      {
         this._effects[_loc2_].start();
         this._numActiveEffects = this._numActiveEffects + 1;
         _loc2_ = _loc2_ + 1;
      }
   }
   function cease()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._effects.length)
      {
         this._effects[_loc2_].cease();
         _loc2_ = _loc2_ + 1;
      }
   }
   function onEffectEnd(effect)
   {
      effect.stop();
      this._numActiveEffects = this._numActiveEffects - 1;
      this.checkForEnd();
   }
   function checkForEnd()
   {
      if(this._numActiveEffects <= 0)
      {
         stop();
         this.destroy();
         this._atEnd = true;
      }
   }
   function stop()
   {
      trace("EffectsManager: stop");
      this._isActive = false;
      var _loc2_ = 0;
      while(_loc2_ < this._effects.length)
      {
         this._effects[_loc2_].stop();
         _loc2_ = _loc2_ + 1;
      }
   }
   function destroy()
   {
      trace("EffectsManager: destroy");
      var _loc2_ = 0;
      while(_loc2_ < this._effects.length)
      {
         this._effects[_loc2_].destroy();
         _loc2_ = _loc2_ + 1;
      }
      this._effects.length = 0;
   }
   function addEffect(effect)
   {
      effect.createEffect();
      this._effects.push(effect);
      return effect;
   }
   function addEffectParams()
   {
      var _loc3_ = arguments[0];
      var _loc5_ = arguments[1];
      var _loc6_ = arguments[2];
      var _loc7_ = arguments.slice(3);
      var _loc4_ = new effects.ParticleEffect(_loc3_,_loc5_,_loc6_,arguments.slice(3));
      return this.addEffect(_loc4_);
   }
   function addPresetInternal(effectType, container)
   {
      var _loc0_;
      if((_loc0_ = effectType) !== FLAME)
      {
         throw new Error("EffectsManager: Error: The specified effectType was not found, check EffectsManager static variables for efectType names ");
      }
      var _loc2_ = new effects.emitters.PointEmitter();
      _loc2_.define(10,effects.emitters.ParticleEmitter.EACH_FRAME);
      var _loc3_ = this.addEffect(new effects.ParticleEffect(_loc2_,new effects.particles.FlameParticle(),container,container.particle_back,container.particle_front));
      this._effects.push(_loc3_);
      return _loc3_;
   }
   function addSequenceEffect()
   {
      var _loc5_;
      var _loc4_;
      if(arguments.length < 2)
      {
         throw new Error("EffectsManager: addSequence requires at least 2 ParticleEffects as argumnets");
      }
      var _loc3_ = arguments.length - 1;
      while(_loc3_ > 0)
      {
         _loc4_ = effects.ParticleEffect(arguments[_loc3_]);
         _loc4_.emitter.loop = false;
         _loc5_ = effects.ParticleEffect(arguments[_loc3_ - 1]);
         _loc5_.particle.addSequenceEffect(_loc4_);
         _loc3_ = _loc3_ - 1;
      }
      this.addEffect(_loc5_);
      return _loc5_;
   }
   function addTrailedEffect(effectBase, effectTrail)
   {
      effectBase.particle.addTrailEffect(effectTrail);
      this.addEffect(effectBase);
      return effectBase;
   }
   function get atEnd()
   {
      return this._atEnd;
   }
   function get isActive()
   {
      return this._isActive;
   }
}
