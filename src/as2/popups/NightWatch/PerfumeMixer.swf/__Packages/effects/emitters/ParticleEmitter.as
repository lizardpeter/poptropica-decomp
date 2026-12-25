class effects.emitters.ParticleEmitter extends MovieClip
{
   static var START_AT_ONCE = "start_at_once";
   static var START_EACH_FRAME = "start_each_frame";
   static var START_TIME_DELAY = "start_time_delay";
   static var START_RANDOM_TIME_DELAY = "start_random_time_delay";
   static var START_CONTROLLED = "start_controlled";
   static var ALL = effects.emitters.ParticleEmitter.START_AT_ONCE;
   static var EACH_FRAME = effects.emitters.ParticleEmitter.START_EACH_FRAME;
   static var DELAY = effects.emitters.ParticleEmitter.START_TIME_DELAY;
   static var RANDOM_DELAY = effects.emitters.ParticleEmitter.START_RANDOM_TIME_DELAY;
   static var CONTROLLED = effects.emitters.ParticleEmitter.START_CONTROLLED;
   var _start_method = effects.emitters.ParticleEmitter.START_RANDOM_TIME_DELAY;
   static var DEFAULT_CREATED_AS_NEEDED = true;
   var _createAsNeeded = effects.emitters.ParticleEmitter.DEFAULT_CREATED_AS_NEEDED;
   static var DEFAULT_LOOPING = true;
   var _isLooping = effects.emitters.ParticleEmitter.DEFAULT_LOOPING;
   static var DEFAULT_PARTICLE_MAX = 50;
   var _particlesMax = effects.emitters.ParticleEmitter.DEFAULT_PARTICLE_MAX;
   static var DEFAULT_PARTICLE_AMOUNT = 0;
   var _particlesNum = effects.emitters.ParticleEmitter.DEFAULT_PARTICLE_AMOUNT;
   var _delayMin = 10;
   var _delayMax = 30;
   var _numActiveParticles = 0;
   var _numEmitted = 0;
   var _particlesTotal = 0;
   var _atEnd = false;
   var _isEnding = false;
   var _isActive = false;
   var _particlesPerFrame = 1;
   var _startEachFrame = false;
   function ParticleEmitter()
   {
      super();
      this._particles = new Array();
      this._isActive = false;
      this._isEnding = false;
      this._startEachFrame = false;
      if(arguments[0] instanceof Array)
      {
         this.define.apply(this, arguments[0]);
      }
      else
      {
         this.define.apply(this, arguments);
      }
   }
   function define(particlesNum, startMethodString, loop, createAsNeeded, particlesPerFrame) /*: 7 6 5 3 2 4 */
   {
      if(!particlesNum)
      {
         this._particlesNum = effects.emitters.ParticleEmitter.DEFAULT_PARTICLE_AMOUNT;
      }
      else
      {
         this._particlesNum = particlesNum;
      }
      if(!startMethodString)
      {
         this._start_method = effects.emitters.ParticleEmitter.START_RANDOM_TIME_DELAY;
      }
      else
      {
         this._start_method = startMethodString;
      }
      if(loop == null)
      {
         this._isLooping = effects.emitters.ParticleEmitter.DEFAULT_LOOPING;
      }
      else
      {
         this.__set__loop(loop);
      }
      if(createAsNeeded == null)
      {
         this._createAsNeeded = effects.emitters.ParticleEmitter.DEFAULT_CREATED_AS_NEEDED;
      }
      else
      {
         this.__set__createAsNeeded(createAsNeeded);
      }
      if(!particlesPerFrame)
      {
         this._particlesPerFrame = 1;
      }
      else
      {
         this._particlesPerFrame = particlesPerFrame;
      }
   }
   function getNew()
   {
      return new effects.emitters.ParticleEmitter();
   }
   function create(container, particleMaster) /*: 4 3 2 */
   {
      this._container = container;
      this._particleMaster = particleMaster;
      this.createParticles();
   }
   function start()
   {
      this._isActive = true;
      this._isEnding = false;
      this._atEnd = false;
      this._numActiveParticles = 0;
      this._numEmitted = 0;
      switch(this._start_method)
      {
         case effects.emitters.ParticleEmitter.START_AT_ONCE:
            this.startAllParticles();
            break;
         case effects.emitters.ParticleEmitter.START_EACH_FRAME:
            this._startEachFrame = true;
            break;
         case effects.emitters.ParticleEmitter.START_TIME_DELAY:
            this.startNextParticleDelay();
            break;
         case effects.emitters.ParticleEmitter.START_RANDOM_TIME_DELAY:
            this.startNextParticleRandomDelay();
            break;
         case effects.emitters.ParticleEmitter.START_CONTROLLED:
            break;
         default:
            throw new Error("ERROR: ParticleEmitter: start: incorrect start method specified");
      }
   }
   function getNextParticle()
   {
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         if(!this._particles[_loc2_].isActive)
         {
            this.resetParticle(this._particles[_loc2_]);
            return this._particles[_loc2_];
         }
         _loc2_++;
      }
      return this.createParticle();
   }
   function startNextParticleManual()
   {
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         if(!this._particles[_loc2_].isActive)
         {
            this.resetParticle(this._particles[_loc2_]);
            this._particles[_loc2_].start();
            this._numActiveParticles++;
            this._numEmitted++;
            return;
         }
         _loc2_++;
      }
      this.createParticle().start();
      this._numActiveParticles++;
      this._numEmitted++;
   }
   function startAllParticles()
   {
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         if(!this._particles[_loc2_].isActive)
         {
            this.resetParticle(this._particles[_loc2_]);
            this._particles[_loc2_].start();
            this._numActiveParticles++;
            this._numEmitted++;
         }
         _loc2_++;
      }
   }
   function startNextParticle()
   {
      if(!this._isLooping)
      {
         if(this._numEmitted >= this._particlesNum)
         {
            this.cease();
            return;
         }
      }
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         if(!this._particles[_loc2_].isActive)
         {
            this.resetParticle(this._particles[_loc2_]);
            this._particles[_loc2_].start();
            this._numActiveParticles++;
            this._numEmitted++;
            return;
         }
         _loc2_++;
      }
      if(this._createAsNeeded)
      {
         if(this._particlesTotal < this._particlesMax)
         {
            this.createParticle().start();
            this._numActiveParticles++;
            this._numEmitted++;
         }
      }
   }
   function startNextParticleDelay()
   {
      this._timer = setInterval(mx.utils.Delegate.create(this, this.startNextParticle), this._delayMax);
   }
   function startNextParticleRandomDelay()
   {
      clearInterval(this._timer);
      this._timer = setInterval(mx.utils.Delegate.create(this, this.startNextParticleRandomDelay), effects.emitters.ParticleEmitter.randomRange(this._delayMin, this._delayMax));
      this.startNextParticle();
   }
   function cease()
   {
      if(!this._isEnding)
      {
         this._isEnding = true;
         clearInterval(this._timer);
      }
   }
   function stop()
   {
      clearInterval(this._timer);
      this._isActive = false;
   }
   function destroy()
   {
      this.stop();
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         this._particles[_loc2_].destroy();
         _loc2_++;
      }
      this._particles = null;
      this._particleMaster.destroy();
   }
   function update(effect)
   {
      if(this._isActive)
      {
         if(this._atEnd)
         {
            effect.onEmitterEnd(this);
         }
         else
         {
            this.updateParticles();
            if(this._startEachFrame && !this._isEnding)
            {
               this.startNextParticle();
               _loc2_ = 0;
               _loc2_;
               while(_loc2_ < this._particlesPerFrame)
               {
                  this.startNextParticle();
                  _loc2_++;
               }
            }
         }
      }
   }
   function updateParticles()
   {
      var _loc2_ = 0;
      _loc2_;
      while(_loc2_ < this._particles.length)
      {
         this.updateParticle(this._particles[_loc2_]);
         this._particles[_loc2_].update(this);
         _loc2_++;
      }
   }
   function onParticleEnd(particle)
   {
      particle.stop();
      this._numActiveParticles--;
      if(this._isEnding || !this._isLooping)
      {
         this.checkForEnd();
      }
   }
   function checkForEnd()
   {
      if(this._numActiveParticles == 0)
      {
         this._atEnd = true;
      }
   }
   function createParticles()
   {
      this._particles = new Array();
      this._particles.push(this._particleMaster);
      this.resetParticle(this._particleMaster);
      this._particlesTotal++;
      if(this._start_method == effects.emitters.ParticleEmitter.START_AT_ONCE)
      {
         _loc2_ = 0;
         _loc2_;
         while(_loc2_ < this._particlesNum - 1)
         {
            this.createParticle();
            _loc2_++;
         }
      }
   }
   function createParticle()
   {
      this._particlesTotal++;
      var _loc2_ = this._particleMaster.duplicate();
      var _loc3_ = this._particleMaster.__get__clip().getDepth() + this._particlesTotal;
      if(this._particleMaster.__get__assetPath().length > 0)
      {
         _loc4_ = new MovieClipLoader();
         _loc2_.addClip(this._container.createEmptyMovieClip("particle_" + _loc3_, _loc3_));
         _loc4_.loadClip(this._particleMaster.__get__assetPath(), _loc2_.clip);
         _loc2_.clip._visible = false;
      }
      else if(this._particleMaster.__get__linkageName().length > 0)
      {
         _loc2_.addClip(this._container.attachMovie(this._particleMaster.__get__linkageName(), "particle_" + _loc3_, _loc3_));
      }
      else
      {
         _loc2_.addClip(this._particleMaster.__get__clip().duplicateMovieClip("particle_" + _loc3_, _loc3_));
      }
      this._particles.push(_loc2_);
      this.resetParticle(_loc2_);
      return _loc2_;
   }
   function destroyParticle(particle)
   {
      this.removeFromArray(particle, this._particles);
      particle.destroy();
   }
   function addResetFunction(resetFunction)
   {
      if(!this._resetFunctions)
      {
         this._resetFunctions = new Array();
      }
      this._resetFunctions.push(resetFunction);
   }
   function resetParticle(particle)
   {
      if(this._resetFunctions)
      {
         _loc2_ = 0;
         _loc2_;
         while(_loc2_ < this._resetFunctions.length)
         {
            _loc3_ = this._resetFunctions[_loc2_];
            _loc3_(particle);
            _loc2_++;
         }
      }
      particle.reset();
   }
   function addUpdateFunction(updateFunction)
   {
      if(!this._updateFunctions)
      {
         this._updateFunctions = new Array();
      }
      this._updateFunctions.push(updateFunction);
   }
   function updateParticle(particle)
   {
      if(this._updateFunctions)
      {
         _loc2_ = 0;
         _loc2_;
         while(_loc2_ < this._updateFunctions.length)
         {
            _loc3_ = this._updateFunctions[_loc2_];
            _loc3_(particle);
            _loc2_++;
         }
      }
   }
   function duplicate()
   {
      var _loc2_ = new effects.emitters.ParticleEmitter();
      this.cloneVariables(_loc2_);
      return _loc2_;
   }
   function cloneVariables(particleEmitter)
   {
      particleEmitter.__set__particleMaster(this._particleMaster);
      particleEmitter.__set__start_method(this._start_method);
      particleEmitter.__set__delayMin(this._delayMin);
      particleEmitter.__set__delayMax(this._delayMax);
      particleEmitter.__set__particlesNum(this._particlesNum);
      particleEmitter.__set__particlesMax(this._particlesMax);
      particleEmitter.__set__loop(this._isLooping);
      particleEmitter.__set__createAsNeeded(this._createAsNeeded);
      particleEmitter.__set__particlesPerFrame(this._particlesPerFrame);
      particleEmitter.__set__resetFunctions(this._resetFunctions);
      particleEmitter.__set__updateFunctions(this._updateFunctions);
   }
   function delayRange(min, max) /*: 4 3 2 */
   {
      this._delayMin = min;
      this._delayMax = max;
   }
   static function randomRange(min, max)
   {
      return min + Math.random() * (max - min);
   }
   function removeFromArray(input, array)
   {
      var _loc1_ = 0;
      _loc1_;
      while(_loc1_ < array.length)
      {
         if(array[_loc1_] == input)
         {
            array = array.splice(_loc1_, 1);
            break;
         }
         _loc1_++;
      }
      return array;
   }
   function set container(container)
   {
      this._container = container;
   }
   function get container()
   {
      return this._container;
   }
   function get particleMaster()
   {
      return this._particleMaster;
   }
   function set particleMaster(particleMaster)
   {
      this._particleMaster = particleMaster;
   }
   function get particlesNum()
   {
      return this._particlesNum;
   }
   function set particlesNum(particlesNum)
   {
      this._particlesNum = particlesNum;
   }
   function get particlesMax()
   {
      return this._particlesMax;
   }
   function set particlesMax(particlesMax)
   {
      this._particlesMax = particlesMax;
   }
   function get particlesPerFrame()
   {
      return this._particlesPerFrame;
   }
   function set particlesPerFrame(ppf)
   {
      this._particlesPerFrame = ppf;
   }
   function get start_method()
   {
      return this._start_method;
   }
   function set start_method(start_method)
   {
      this._start_method = start_method;
   }
   function get delayMin()
   {
      return this._delayMin;
   }
   function set delayMin(delayMin)
   {
      this._delayMin = delayMin;
   }
   function get delayMax()
   {
      return this._delayMax;
   }
   function set delayMax(delayMax)
   {
      this._delayMax = delayMax;
   }
   function get delay()
   {
      return this._delayMax;
   }
   function set delay(delay)
   {
      this._delayMax = delay;
   }
   function set atEnd(atEnd)
   {
      this._atEnd = atEnd;
   }
   function get atEnd()
   {
      return this._atEnd;
   }
   function set isEnding(isEnding)
   {
      this._isEnding = isEnding;
   }
   function get isEnding()
   {
      return this._isEnding;
   }
   function get loop()
   {
      return this._isLooping;
   }
   function set loop(loop)
   {
      this._isLooping = loop;
      if(!this._isLooping)
      {
         this._particlesMax = this._particlesNum;
      }
   }
   function get createAsNeeded()
   {
      return this._createAsNeeded;
   }
   function set createAsNeeded(createAsNeeded)
   {
      this._createAsNeeded = createAsNeeded;
      if(!this._createAsNeeded)
      {
         this._particlesMax = this._particlesNum;
      }
   }
   function set resetFunctions(resetFunctions)
   {
      this._resetFunctions = resetFunctions;
   }
   function set updateFunctions(updateFunctions)
   {
      this._updateFunctions = updateFunctions;
   }
   function get particlesTotal()
   {
      return this._particlesTotal;
   }
   function get isActive()
   {
      return this._isActive;
   }
}
