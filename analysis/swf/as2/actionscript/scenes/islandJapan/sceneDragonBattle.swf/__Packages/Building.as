class Building
{
   var dispatchEvent;
   var mClip;
   var mContainer;
   var mID;
   var mPyro;
   var mDamage = 0;
   var mFireIntensity = 0;
   var mBurning = false;
   var mTotalFlames = 0;
   var MAX_DAMAGE = 100;
   var MAX_FIRE_INTENSITY = 35;
   var FLAME_ASSET = "FireEffect";
   var MAX_FLAMES = 2;
   var DAMAGE_RATE = 4;
   var REPAIR_RATE = 2;
   var mDestroyed = false;
   var mBurnCounter = 0;
   var BURN_WAIT = 31;
   var mInitX = 0;
   var mInitY = 0;
   var mSmokeCounter = 0;
   var SMOKE_WAIT = 4;
   var SMOKE_ASSET = "smoke";
   function Building(container, clip)
   {
      trace("Building :: new building : " + arguments);
      this.mContainer = container;
      this.mClip = clip;
      this.mInitX = this.mClip._x;
      this.mInitY = this.mClip._y;
      this.mPyro = new fx.Pyro(this.mContainer);
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
   }
   function reset()
   {
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.mClip._x = this.mInitX;
      this.mClip._y = this.mInitY;
      this.mBurnCounter = 0;
      this.mBurning = false;
      this.mDestroyed = false;
      this.mFireIntensity = 0;
      this.mDamage = 0;
      this.removeFlames();
   }
   function toString()
   {
      return "Building " + this.mClip;
   }
   function update(cameraOffset)
   {
      if(!this.mDestroyed)
      {
         if(this.mBurning)
         {
            if(this.mSmokeCounter > this.SMOKE_WAIT)
            {
               this.addSmoke();
               this.mSmokeCounter = 0;
            }
            else
            {
               this.mSmokeCounter++;
            }
            if(this.mBurnCounter > this.BURN_WAIT)
            {
               this.addFlames();
               this.mBurnCounter = 0;
               this.takeDamage();
            }
            else
            {
               this.mBurnCounter++;
            }
         }
         else
         {
            this.mClip._alpha = 100;
         }
      }
   }
   function getClip()
   {
      return this.mClip;
   }
   function isBurning()
   {
      return this.mBurning;
   }
   function checkHits(actor)
   {
      if(!this.mDestroyed)
      {
         if(actor.checkBulletHit(this.mClip,true))
         {
            if(actor.toString() == "Player")
            {
               this.repair();
            }
            else if(actor.toString() == "Enemy")
            {
               this.takeDamage(true);
            }
         }
      }
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function collapse()
   {
      caurina.transitions.Tweener.addTween(this.mClip,{time:4,transition:"easeOutSine",_y:this.mClip._height,onComplete:Delegate.create(this,this.collapsed)});
   }
   function repair()
   {
      if(!this.mDestroyed && this.mBurning)
      {
         if(this.mFireIntensity > 0)
         {
            this.mFireIntensity -= this.REPAIR_RATE;
         }
         else
         {
            this.removeFlames();
            this.dispatchEvent({type:"Extinguished",id:this.mID});
            this.mBurnCounter = 0;
            this.mBurning = false;
            this.mFireIntensity = 0;
         }
      }
   }
   function takeDamage(fromEnemy)
   {
      if(!this.mDestroyed)
      {
         if(!this.mBurning)
         {
            this.dispatchEvent({type:"Burning",id:this.mID});
         }
         this.mBurning = true;
         if(this.mFireIntensity < this.MAX_FIRE_INTENSITY)
         {
            this.mFireIntensity += this.DAMAGE_RATE;
         }
         if(!fromEnemy || !this.mBurning && fromEnemy)
         {
            this.mDamage += this.DAMAGE_RATE;
            if(this.mDamage > this.MAX_DAMAGE)
            {
               this.mDestroyed = true;
               this.dispatchEvent({type:"MaxDamage",id:this.mID});
            }
         }
      }
   }
   function collapsed()
   {
      this.dispatchEvent({type:"Collapsed",id:this.mID});
   }
   function addSmoke()
   {
      var _loc3_;
      var _loc4_;
      var _loc2_;
      for(var _loc9_ in this.mClip)
      {
         if(String(this.mClip[_loc9_]._name).indexOf(this.FLAME_ASSET) > -1)
         {
            _loc3_ = this.mClip.getNextHighestDepth();
            _loc4_ = utils.Utils.getRandomNumber(20,60);
            _loc2_ = this.mClip.attachMovie(this.SMOKE_ASSET,this.SMOKE_ASSET + _loc3_,_loc3_,{_x:this.mClip[_loc9_]._x + utils.Utils.getRandomNumber(-5,5),_y:this.mClip[_loc9_]._y - this.mClip[_loc9_]._height + utils.Utils.getRandomNumber(-3,3),_xscale:_loc4_,_yscale:_loc4_});
            _loc2_.onEnterFrame = Delegate.create(this,this.updateSmoke,_loc2_);
         }
      }
   }
   function updateSmoke(clip)
   {
      clip._y -= 5;
      clip._alpha -= 3;
      clip._xscale = clip._yscale += 2;
      clip._rotation += 3;
      if(clip._alpha < 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
         false;
      }
   }
   function addFlames()
   {
      var _loc2_;
      var _loc4_;
      var _loc3_;
      var _loc5_;
      if(this.mTotalFlames < this.MAX_FLAMES)
      {
         _loc2_ = this.mClip.getNextHighestDepth();
         _loc4_ = [40,60,75,100,120];
         _loc3_ = _loc4_[this.mTotalFlames] + utils.Utils.getRandomNumber(-10,10);
         _loc5_ = this.mClip.attachMovie(this.FLAME_ASSET,this.FLAME_ASSET + _loc2_,_loc2_,{_x:utils.Utils.getRandomNumber((- this.mClip.art._width) * 0.35,this.mClip.art._width * 0.35),_y:utils.Utils.getRandomNumber((- this.mClip.art._height) * 0.35,this.mClip.art._height * 0.35),_xscale:0,_yscale:0});
         caurina.transitions.Tweener.addTween(_loc5_,{_xscale:_loc3_,_yscale:_loc3_,time:0.5});
         this.mTotalFlames++;
      }
   }
   function removeFlames()
   {
      for(var _loc5_ in this.mClip)
      {
         if(String(this.mClip[_loc5_]._name).indexOf(this.FLAME_ASSET) > -1)
         {
            caurina.transitions.Tweener.removeTweens(this.mClip[_loc5_]);
            caurina.transitions.Tweener.addTween(this.mClip[_loc5_],{_alpha:0,time:0.5,onComplete:Delegate.create(this,this.removeClip,this.mClip[_loc5_])});
         }
      }
      this.mTotalFlames = 0;
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
}
