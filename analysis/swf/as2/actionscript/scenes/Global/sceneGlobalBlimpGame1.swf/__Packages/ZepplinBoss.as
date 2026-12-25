class ZepplinBoss extends Zepplin
{
   var MAX_DAMAGE;
   var mClip;
   var mContainer;
   var mCurrentTarget;
   var mFireContainer;
   var mStormClip;
   var mTotalDamage;
   var mCannonCharge = 0;
   var MIN_CANNON_CHARGE = 100;
   var CANNON_CHARGE_RATE = 20;
   var mStormWait = 0;
   var STORM_WAIT_TIME = 25;
   var DAMAGE_BAR_ASSET = "damageBar";
   var mDamageBar = null;
   function ZepplinBoss(scope, position, asset)
   {
      super(scope,position,asset);
   }
   function destroy()
   {
      super.destroy();
      this.mDamageBar.removeMovieClip();
      this.mDamageBar = null;
   }
   function update(cameraOffset)
   {
      super.update(cameraOffset);
      if(this.mCannonCharge >= this.MIN_CANNON_CHARGE)
      {
         if(this.mCurrentTarget)
         {
            if(utils.SceneUtils.checkDistanceBetweenClips(this.mClip,this.mCurrentTarget,350,true))
            {
               this.mCannonCharge = 0;
               this.setChargeScale(this.mCannonCharge);
               super.fireAtTarget(new flash.geom.Point(this.mCurrentTarget._x,this.mCurrentTarget._y));
            }
         }
      }
      this.updateChargeBall();
      if(this.mStormWait > this.STORM_WAIT_TIME)
      {
         this.mStormWait = 0;
         if(Math.random() > 0.5)
         {
            this.doFlash();
         }
      }
      else
      {
         this.mStormWait = this.mStormWait + 1;
      }
   }
   function checkBulletHit(target, basic)
   {
      for(var _loc3_ in this.mFireContainer)
      {
         if(target.hitTest(this.mFireContainer[_loc3_]))
         {
            return this.mFireContainer[_loc3_];
         }
      }
      return null;
   }
   function chargeCannon()
   {
      if(this.mCannonCharge < this.MIN_CANNON_CHARGE)
      {
         this.mCannonCharge += this.CANNON_CHARGE_RATE;
         this.setChargeScale(this.mCannonCharge * 1.7);
      }
   }
   function setChargeScale(scale)
   {
      trace("setChargeScale : " + scale);
      caurina.transitions.Tweener.addTween(this.mClip.balloon.chargeBall1,{time:0.5,_xscale:scale,_yscale:scale,_alpha:scale});
      caurina.transitions.Tweener.addTween(this.mClip.balloon.chargeBall2,{time:0.5,_xscale:scale,_yscale:scale,_alpha:scale});
   }
   function updateChargeBall()
   {
      if(this.mCannonCharge > 0)
      {
         this.mClip.balloon.chargeBall1._rotation += this.mCannonCharge / 10;
         this.mClip.balloon.chargeBall2._rotation += this.mCannonCharge / 10;
      }
   }
   function set currentTarget(target)
   {
      this.mCurrentTarget = target;
   }
   function setStormClip(clip)
   {
      this.mStormClip = clip;
   }
   function takeDamage(damage)
   {
      super.takeDamage(damage);
      if(this.mDamageBar == null)
      {
         this.showDamageBar();
      }
      if(this.mTotalDamage >= this.MAX_DAMAGE)
      {
         this.hideDamageBar();
      }
      else
      {
         this.mDamageBar.total._xscale = this.mTotalDamage / this.MAX_DAMAGE * 100;
      }
   }
   function doFlash()
   {
      if(Math.random() > 0.5)
      {
         this.mStormClip.cloud1._alpha = 100;
         caurina.transitions.Tweener.addTween(this.mStormClip.cloud1,{time:0.25,_alpha:0,transition:"linear"});
         if(Math.random() > 0.5)
         {
            this.mStormClip.bolt1._alpha = 100;
            caurina.transitions.Tweener.addTween(this.mStormClip.bolt1,{time:0.1,_alpha:0,transition:"linear"});
         }
         else
         {
            this.mStormClip.bolt2._alpha = 100;
            caurina.transitions.Tweener.addTween(this.mStormClip.bolt2,{time:0.1,_alpha:0,transition:"linear"});
         }
      }
      else
      {
         this.mStormClip.cloud2._alpha = 100;
         caurina.transitions.Tweener.addTween(this.mStormClip.cloud2,{time:0.25,_alpha:0,transition:"linear"});
         if(Math.random() > 0.5)
         {
            this.mStormClip.bolt3._alpha = 100;
            caurina.transitions.Tweener.addTween(this.mStormClip.bolt3,{time:0.1,_alpha:0,transition:"linear"});
         }
         else
         {
            this.mStormClip.bolt4._alpha = 100;
            caurina.transitions.Tweener.addTween(this.mStormClip.bolt4,{time:0.1,_alpha:0,transition:"linear"});
         }
      }
      this.chargeCannon();
      fx.FullScreen.fadeColorScreen(false,0.1,0.03,1,this.mContainer._parent,16777215,70);
   }
   function showDamageBar()
   {
      var _loc4_ = new MovieClipLoader();
      var _loc2_ = new Object();
      var _loc3_ = this.mContainer.getNextHighestDepth();
      _loc4_.addListener(_loc2_);
      _loc2_.onLoadInit = Delegate.create(this,this.setupDamageBar);
      this.mDamageBar.removeMovieClip();
      this.mDamageBar = this.mContainer.createEmptyMovieClip(this.DAMAGE_BAR_ASSET + _loc3_,_loc3_);
      _loc4_.loadClip(Map.EXTERNAL_ASSET_PREFIX + this.DAMAGE_BAR_ASSET + ".swf",this.mDamageBar);
   }
   function setupDamageBar(clip)
   {
      this.mDamageBar._y = this.mClip._y - this.mClip._height * 0.64;
      this.mDamageBar._x = this.mClip._x - this.mDamageBar._width * 0.5;
      this.mDamageBar.total._xscale = this.mTotalDamage / this.MAX_DAMAGE * 100;
      this.mDamageBar._alpha = 0;
      if(this.mClip._xscale < 0)
      {
         this.mDamageBar._xscale = -100;
      }
      caurina.transitions.Tweener.addTween(this.mDamageBar,{_alpha:100,time:0.5});
   }
   function hideDamageBar()
   {
      if(!caurina.transitions.Tweener.isTweening(this.mDamageBar))
      {
         caurina.transitions.Tweener.addTween(this.mDamageBar,{_alpha:0,time:0.5});
      }
   }
}
