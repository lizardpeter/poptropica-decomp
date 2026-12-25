class effects.ParticleEffect
{
   var _container;
   var _emitter;
   var _emitters;
   var _paramsArray;
   var _particleMaster;
   var _particles;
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
      var _loc2_ = new effects.ParticleEffect(this._emitter.duplicate(),this._particleMaster.duplicate(),this._container);
      _loc2_.paramsArray = this._paramsArray;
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
         this.addEffectLayer(this._emitter.duplicate(),this._particles[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function addEffectLayer(emitter, particle)
   {
      particle.clip.swapDepths(DEPTH_SEPARATION * this._emitters.length);
      emitter.create(this._container,particle);
      this._emitters.push(emitter);
      this._emitter = emitter;
   }
   function update(manager)
   {
      var _loc2_;
      if(this._isActive)
      {
         if(this._atEnd)
         {
            manager.onEffectEnd(this);
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < this._emitters.length)
            {
               this._emitters[_loc2_].update(this);
               _loc2_ = _loc2_ + 1;
            }
         }
      }
   }
   function start()
   {
      this._isActive = true;
      this._atEnd = false;
      this._numActiveEmitters = 0;
      var _loc2_ = 0;
      while(_loc2_ < this._emitters.length)
      {
         this._emitters[_loc2_].start();
         this._numActiveEmitters = this._numActiveEmitters + 1;
         _loc2_ = _loc2_ + 1;
      }
   }
   function cease()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._emitters.length)
      {
         this._emitters[_loc2_].cease();
         _loc2_ = _loc2_ + 1;
      }
   }
   function stop()
   {
      this._isActive = false;
   }
   function destroy()
   {
      stop();
      var _loc2_ = 0;
      while(_loc2_ < this._emitters.length)
      {
         this._emitters[_loc2_].destroy();
         _loc2_ = _loc2_ + 1;
      }
   }
   function onEmitterEnd(emitter)
   {
      emitter.stop();
      this._numActiveEmitters = this._numActiveEmitters - 1;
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
         return undefined;
      }
      var _loc2_ = 0;
      while(_loc2_ < args.length)
      {
         this.checkObj(args[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function checkObj(obj)
   {
      var _loc4_;
      var _loc5_;
      var _loc2_;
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
      else
      {
         if(!(obj instanceof MovieClip))
         {
            throw new Error("ParticleEffect: Error: Improper argument Object, must be a MovieClip or a URL(String).  Check that the clip naming is correct.");
         }
         if(!this._particleMaster.clip)
         {
            _loc2_ = this._particleMaster;
         }
         else
         {
            _loc2_ = this._particleMaster.duplicate();
            _loc2_.initMaster();
         }
         _loc2_.addClip(MovieClip(obj));
         this.addParticle(_loc2_);
      }
   }
   function loadClip(path)
   {
      var _loc2_;
      if(!this._particleMaster.clip)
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
      _loc3_.onLoadInit = mx.utils.Delegate.create(this,this.onLoaded);
      _loc5_.addListener(_loc3_);
      var _loc4_ = this._container.getNextHighestDepth();
      _loc2_.addClip(this._container.createEmptyMovieClip("particle" + _loc4_,_loc4_));
      _loc2_.assetPath = path;
      _loc5_.loadClip(path,_loc2_.clip);
      this.addParticle(_loc2_);
   }
   function onLoaded(particleClip)
   {
   }
   function attachClip(linkageName)
   {
      var _loc2_;
      if(!this._particleMaster.clip)
      {
         _loc2_ = this._particleMaster;
      }
      else
      {
         _loc2_ = this._particleMaster.duplicate();
         _loc2_.initMaster();
      }
      _loc2_.addClip(this._container.attachMovie(linkageName,"particle" + this._container.getNextHighestDepth(),this._container.getNextHighestDepth()));
      _loc2_.linkageName = linkageName;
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
