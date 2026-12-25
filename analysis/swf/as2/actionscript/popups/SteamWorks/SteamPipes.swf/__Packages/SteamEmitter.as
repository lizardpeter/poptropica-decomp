class SteamEmitter
{
   var dispatchEvent;
   var mScope;
   var mTimer;
   var mWaitTimer;
   var MAX_WAIT_TIME = 21;
   var MIN_WAIT_TIME = 0;
   var WAIT_UPDATE_FREQUENCY = 0.2;
   var mWaitCounter = 0;
   var mWaitTime = SteamEmitter.prototype.MAX_WAIT_TIME;
   var mIntensity = 0;
   function SteamEmitter(scope)
   {
      this.mScope = scope;
      mx.events.EventDispatcher.initialize(this);
      this.mTimer = new FrameTimer();
   }
   function start(totalTime)
   {
      this.WAIT_UPDATE_FREQUENCY = totalTime / 30;
      this.mScope.onEnterFrame = Delegate.create(this,this.update);
      this.updateWaitTimer();
   }
   function clear(onlyTimer)
   {
      if(!onlyTimer)
      {
         delete this.mScope.onEnterFrame;
      }
      this.mTimer.clearTimer(this.mWaitTimer);
   }
   function setIntensity(intensity)
   {
      this.mIntensity = intensity;
   }
   function update()
   {
      this.mWaitCounter++;
      if(this.mWaitCounter > this.mWaitTime)
      {
         this.mWaitCounter = 0;
         this.createParticle();
      }
   }
   function createParticle()
   {
      var _loc6_ = utils.Utils.getRandomNumber(2 * this.mIntensity,18 * this.mIntensity);
      var _loc5_ = this.mScope.getNextHighestDepth();
      var _loc2_ = this.mScope.createEmptyMovieClip("steamParticle" + _loc5_,_loc5_);
      _loc2_.lineStyle(_loc6_,16777215,100);
      _loc2_.lineTo(1,1);
      var _loc4_ = 4 * this.mIntensity;
      var _loc3_ = 4 * this.mIntensity;
      _loc2_._x = utils.Utils.getRandomNumber(- _loc4_,_loc4_);
      _loc2_._y = utils.Utils.getRandomNumber(- _loc4_,_loc4_);
      _loc2_.velX = utils.Utils.getRandomNumber(- _loc3_,_loc3_);
      _loc2_.velY = utils.Utils.getRandomNumber(- _loc3_,_loc3_);
      _loc2_.onEnterFrame = Delegate.create(this,this.updateParticle,_loc2_);
   }
   function updateParticle(clip)
   {
      clip.velX *= 0.95;
      clip.velY *= 0.95;
      clip._x += clip.velX;
      clip._y += clip.velY;
      clip._alpha -= 10;
      if(clip._alpha <= 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function updateWaitTimer()
   {
      if(this.mWaitTime > this.MIN_WAIT_TIME)
      {
         this.mWaitTime--;
         this.mIntensity = (this.MAX_WAIT_TIME - this.mWaitTime) / this.MAX_WAIT_TIME;
         this.mWaitTimer = this.mTimer.setTimer(this.WAIT_UPDATE_FREQUENCY,Delegate.create(this,this.updateWaitTimer));
         this.dispatchEvent({type:"IntensityChange",value:this.mIntensity});
      }
   }
}
