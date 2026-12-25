class effects.particles.Particle
{
   static var DEPTH_SEPARATION = 500;
   var _atEnd = false;
   var _isMaster = false;
   function Particle()
   {
   }
   function reset()
   {
      this._atEnd = false;
   }
   function increment()
   {
      this.end();
   }
   function duplicate()
   {
      var _loc2_ = new effects.particles.Particle();
      this.cloneVariables(_loc2_);
      return _loc2_;
   }
   function cloneVariables(particle)
   {
      particle.__set__collisionManager(<effects.particles.collision.CollisionManager>(this._collisionManager));
      particle.__set__dualEffect(this._dualEffect.duplicate());
      particle.__set__sequenceEffect(this._sequenceEffect.duplicate());
      particle.__set__trailEffect(this._trailEffect.duplicate());
      if(this._isMaster)
      {
         particle.__set__initFunctions(this._initFunctions);
      }
   }
   function initMaster()
   {
      this._isMaster = true;
      this.__get__clip()._visible = false;
      if(this._initFunctions)
      {
         _loc2_ = 0;
         _loc2_;
         while(_loc2_ < this._initFunctions.length)
         {
            _loc3_ = this._initFunctions[_loc2_];
            _loc3_(this);
            _loc2_++;
         }
      }
   }
   function addInitFunction(initFunction)
   {
      if(!this._initFunctions)
      {
         this._initFunctions = new Array();
      }
      this._initFunctions.push(initFunction);
   }
   function update(emitter)
   {
      if(this._isActive)
      {
         if(this._atEnd)
         {
            if(this._sequenceEffect != null)
            {
               if(this._sequenceEffect.__get__atEnd())
               {
                  this._sequenceEffect.stop();
                  emitter.onParticleEnd(this);
                  return;
               }
               this._sequenceEffect.update();
               return;
            }
            if(this._trailEffect != null)
            {
               if(this._trailEffect.__get__atEnd())
               {
                  emitter.onParticleEnd(this);
                  return;
               }
               this._trailEffect.update();
               return;
            }
            emitter.onParticleEnd(this);
            return;
         }
         else
         {
            this.increment();
            if(this._dualEffect != null)
            {
               this._dualEffect.update();
            }
            if(this._trailEffect != null)
            {
               this._trailEffect.update();
            }
            if(this._collisionManager)
            {
               this._collisionManager.update(this);
            }
         }
      }
   }
   function start()
   {
      if(this._clip.original)
      {
         this._clip.original._visible = true;
      }
      if(this._sequenceEffect != null)
      {
         this._sequenceEffect.__set__visible(false);
      }
      if(this._dualEffect != null)
      {
         this._dualEffect.start();
         this._dualEffect.__set__visible(true);
      }
      if(this._trailEffect != null)
      {
         this._trailEffect.start();
      }
      this._atEnd = false;
      this._isActive = true;
   }
   function stop()
   {
      this._isActive = false;
   }
   function destroy()
   {
      if(this._sequenceEffect != null)
      {
         this._sequenceEffect.destroy();
      }
      if(this._dualEffect != null)
      {
         this._dualEffect.destroy();
      }
      if(this._trailEffect != null)
      {
         this._trailEffect.destroy();
      }
      this._clip.removeMovieClip();
   }
   function end(emitter)
   {
      this._clip.original._visible = false;
      if(this._sequenceEffect != null)
      {
         this._sequenceEffect.start();
         this._clip.particle_next._visible = true;
      }
      if(this._dualEffect != null)
      {
         this._dualEffect.stop();
         this._dualEffect.__set__visible(false);
      }
      if(this._trailEffect != null)
      {
         this._trailEffect.cease();
      }
      this._atEnd = true;
   }
   function addCollision(targets, handler)
   {
      if(!this._collisionManager)
      {
         this._collisionManager = new effects.particles.collision.CollisionManager();
      }
      this._collisionManager.addCollisionSet(new effects.particles.collision.CollisionSet(targets, handler));
   }
   function addSequenceEffect(effect)
   {
      this._sequenceEffect = effect;
   }
   function addDualEffect(effect)
   {
      this._dualEffect = effect;
   }
   function addTrailEffect(effect)
   {
      this._trailEffect = effect;
   }
   function addClip(particleClip)
   {
      this._clip = particleClip;
      if(this._sequenceEffect != null)
      {
         this.createSequenceEffect();
      }
      if(this._dualEffect != null)
      {
         this.createDualEffect();
      }
      if(this._trailEffect != null)
      {
         this.createTrailEffect();
      }
      if(this._clip.hit)
      {
         this._hit = this._clip.hit;
      }
      else
      {
         this._hit = this._clip;
      }
   }
   function createSequenceEffect()
   {
      this._clip.createEmptyMovieClip("particle_next", this._clip.getNextHighestDepth());
      this._sequenceEffect.__set__container(this._clip.particle_next);
      this._sequenceEffect.createEffect();
   }
   function createDualEffect()
   {
      this._dualEffect.__set__container(this._clip.createEmptyMovieClip("particle_dual", this._clip.getNextHighestDepth()));
      this._dualEffect.createEffect();
   }
   function createTrailEffect()
   {
      var _loc4_ = -effects.particles.Particle.DEPTH_SEPARATION + this._clip.getDepth();
      var _loc3_ = this._clip._parent.createEmptyMovieClip("trail_container_" + this._clip.getDepth(), _loc4_);
      this._trailEffect.__set__container(_loc3_);
      if(this._trailEffect.__get__emitter() instanceof effects.emitters.TargetEmitter)
      {
         _loc2_ = <effects.emitters.TargetEmitter>(this._trailEffect.__get__emitter().duplicate());
         _loc2_.__set__targetClip(this._clip);
         this._trailEffect.__set__emitter(_loc2_);
      }
      else
      {
         throw new Error("Error: Emitter must be of TargetEmitter type.");
      }
      this._trailEffect.createEffect();
   }
   function set clip(mClip)
   {
      this._clip = mClip;
   }
   function get clip()
   {
      return this._clip;
   }
   function set loop(loop)
   {
      this._loop = loop;
   }
   function get loop()
   {
      return this._loop;
   }
   function set atEnd(atEnd)
   {
      this._atEnd = atEnd;
   }
   function get atEnd()
   {
      return this._atEnd;
   }
   function set sequenceEffect(sequenceEffect)
   {
      this._sequenceEffect = sequenceEffect;
   }
   function get sequenceEffect()
   {
      return this._sequenceEffect;
   }
   function set dualEffect(dualEffect)
   {
      this._dualEffect = dualEffect;
   }
   function get dualEffect()
   {
      return this._dualEffect;
   }
   function set trailEffect(trailEffect)
   {
      this._trailEffect = trailEffect;
   }
   function get trailEffect()
   {
      return this._trailEffect;
   }
   function set collisionManager(collideMngr)
   {
      this._collisionManager = collideMngr;
   }
   function get collisionManager()
   {
      return this._collisionManager;
   }
   function get isActive()
   {
      return this._isActive;
   }
   function get hit()
   {
      return this._hit;
   }
   function set initFunctions(initFunctions)
   {
      this._initFunctions = initFunctions;
   }
   function set isMaster(isMaster)
   {
      this._isMaster = isMaster;
   }
   function get isMaster()
   {
      return this._isMaster;
   }
   function set assetPath(assetPath)
   {
      this._assetPath = assetPath;
   }
   function get assetPath()
   {
      return this._assetPath;
   }
   function set linkageName(linkageName)
   {
      this._linkageName = linkageName;
   }
   function get linkageName()
   {
      return this._linkageName;
   }
}
