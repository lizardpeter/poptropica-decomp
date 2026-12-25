class effects.ParticleEffect
{
   static var DEPTH_SEPARATION = 500;
   var _atEnd = false;
   var _isLooping = false;
   var _isActive = false;
   var _numActiveEmitters = 0;
   function ParticleEffect(emitter, particleMaster, container)
   {
      this._emitter = emitter;
      this._particleMaster = particleMaster;
      this._particleMaster.initMaster();
      this._container = container;
      this._paramsArray = arguments.slice(3);
   }
   function duplicate()
   {
      var _loc2_ = new effects.ParticleEffect(this._emitter.duplicate(), this._particleMaster.duplicate(), this._container);
      _loc2_.__set__paramsArray(this._paramsArray);
      return _loc2_;
   }
   function createEffect()
   {
      if(this._emitter == null)
      {
         throw new Error("ParticleEffect: Error: An emitter has not been specified");
      }
      if(this._particleMaster == null)
      {
         throw new Error("ParticleEffect: Error: A particle has not been specified");
      }
      if(this._container == null)
      {
         throw new Error("ParticleEffect: Error: A container movieclip has not been specified");
      }
      this.initArgs(this._paramsArray);
   }
   function init()
   {
      this._isActive = false;
      this._atEnd = false;
      this._emitters = new Array();
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         this.addEffectLayer(this._emitter.duplicate(), this._particles[_loc2_]);
         _loc2_++;
      }
   }
   function addEffectLayer(emitter, particle)
   {
      particle.__get__clip().swapDepths(effects.ParticleEffect.DEPTH_SEPARATION * this._emitters.length);
      emitter.create(this._container, particle);
      this._emitters.push(emitter);
      this._emitter = emitter;
   }
   function update(manager)
   {
      if(this._isActive)
      {
         if(this._atEnd)
         {
            manager.onEffectEnd(this);
         }
         else
         {
            for(_loc2_ = 0; _loc2_ < this._emitters.length; _loc2_++)
            {
               this._emitters[_loc2_].update(this);
            }
         }
      }
   }
   function start()
   {
      this._isActive = true;
      this._atEnd = false;
      this._numActiveEmitters = 0;
      for(var _loc2_ = 0; _loc2_ < this._emitters.length; _loc2_++)
      {
         this._emitters[_loc2_].start();
         this._numActiveEmitters++;
      }
   }
   function cease()
   {
      for(var _loc2_ = 0; _loc2_ < this._emitters.length; _loc2_++)
      {
         this._emitters[_loc2_].cease();
      }
   }
   function stop()
   {
      this._isActive = false;
   }
   function destroy()
   {
      stop();
      for(var _loc2_ = 0; _loc2_ < this._emitters.length; _loc2_++)
      {
         this._emitters[_loc2_].destroy();
      }
   }
   function onEmitterEnd(emitter)
   {
      emitter.stop();
      this._numActiveEmitters--;
      this.checkForEnd();
   }
   function checkForEnd()
   {
      if(this._numActiveEmitters <= 0)
      {
         this._atEnd = true;
         stop();
      }
   }
   function getNextParticle()
   {
      return this._emitter.getNextParticle();
   }
   function startNextParticle()
   {
      this._emitter.startNextParticleManual();
   }
   function initArgs(args)
   {
      this._particles = new Array();
      if(args.length == 0)
      {
         this._particleMaster.addClip(this._container.particle);
         if(!(this._container.particle instanceof MovieClip))
         {
            throw new Error("ParticleEffect: Error: If a specific effect MovieClip is not specified in the constructor the container MovieClip must contain a MovieClip named: particle");
         }
         this._particles.push(this._particleMaster);
         this.init();
         return;
      }
      else
      {
         for(_loc2_ = 0; _loc2_ < args.length; _loc2_++)
         {
            this.checkObj(args[_loc2_]);
         }
      }
   }
   function checkObj(obj)
   {
      if(obj instanceof String || typeof obj == "string")
      {
         _loc4_ = String(obj);
         _loc5_ = _loc4_.split(".");
         if(_loc5_[1] == "swf")
         {
            this.loadClip(String(obj));
         }
         else
         {
            this.attachClip(_loc4_);
         }
      }
      else if(obj instanceof MovieClip)
      {
         _loc2_ = undefined;
         if(!this._particleMaster.__get__clip())
         {
            _loc2_ = this._particleMaster;
         }
         else
         {
            _loc2_ = this._particleMaster.duplicate();
            _loc2_.initMaster();
         }
         _loc2_.addClip(<MovieClip>(obj));
         this.addParticle(_loc2_);
      }
      else
      {
         throw new Error("ParticleEffect: Error: Improper argument Object, must be a MovieClip or a URL(String).  Check that the clip naming is correct.");
      }
   }
   function loadClip(path)
   {
      var _loc2_ = undefined;
      if(!this._particleMaster.__get__clip())
      {
         _loc2_ = this._particleMaster;
      }
      else
      {
         _loc2_ = this._particleMaster.duplicate();
         _loc2_.initMaster();
      }
      var _loc5_ = new MovieClipLoader();
      var _loc3_ = new Object();
      _loc3_.onLoadInit = mx.utils.Delegate.create(this, this.onLoaded);
      _loc5_.addListener(_loc3_);
      var _loc4_ = this._container.getNextHighestDepth();
      _loc2_.addClip(this._container.createEmptyMovieClip("particle" + _loc4_, _loc4_));
      _loc2_.__set__assetPath(path);
      _loc5_.loadClip(path, _loc2_.__get__clip());
      this.addParticle(_loc2_);
   }
   function onLoaded(particleClip)
   {
   }
   function attachClip(linkageName)
   {
      var _loc2_ = undefined;
      if(!this._particleMaster.__get__clip())
      {
         _loc2_ = this._particleMaster;
      }
      else
      {
         _loc2_ = this._particleMaster.duplicate();
         _loc2_.initMaster();
      }
      _loc2_.addClip(this._container.attachMovie(linkageName, "particle" + this._container.getNextHighestDepth(), this._container.getNextHighestDepth()));
      _loc2_.__set__linkageName(linkageName);
      this.addParticle(_loc2_);
   }
   function addParticle(particle)
   {
      this._particles.push(particle);
      if(this._paramsArray.length == this._particles.length)
      {
         this.init();
      }
   }
   function get container()
   {
      return this._container;
   }
   function set container(container)
   {
      this._container = container;
   }
   function get emitter()
   {
      return this._emitter;
   }
   function set emitter(emitter)
   {
      this._emitter = emitter;
   }
   function get particle()
   {
      return this._particleMaster;
   }
   function set particle(particle)
   {
      this._particleMaster = particle;
   }
   function get paramsArray()
   {
      return this._paramsArray;
   }
   function set paramsArray(paramsArray)
   {
      this._paramsArray = paramsArray;
   }
   function set atEnd(atEnd)
   {
      this._atEnd = atEnd;
   }
   function get atEnd()
   {
      return this._atEnd;
   }
   function get isActive()
   {
      return this._isActive;
   }
   function set visible(visible)
   {
      this._container._visible = visible;
   }
}
