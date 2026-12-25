class PlayerPlane extends Plane
{
   var mBulletHitClip;
   var mBulletHoles;
   var mHitClip;
   var mRandomAnimationTimer;
   var mBulletHitClipInitX = 0;
   var BULLET_HOLE_ASSET = "bulletHole";
   var MAX_BULLET_HOLES = 40;
   var mAnimationReady = true;
   function PlayerPlane(scope, asset, position)
   {
      super(scope,asset,position);
      this.mBulletHoles = new Array();
      this.mRandomAnimationTimer = _global.setTimeout(Delegate.create(this,this.cycleRandomAnimation),utils.Utils.getRandomNumber(5000,10000));
      this.mHitClip.gotoAndStop("ready");
   }
   function destroy()
   {
      this.mBulletHoles = null;
      _global.clearTimeout(this.mRandomAnimationTimer);
   }
   function toString()
   {
      return "PlayerPlane";
   }
   function create()
   {
      super.create();
      this.mBulletHitClipInitX = this.mBulletHitClip._x;
   }
   function cycleRandomAnimation()
   {
      this.mRandomAnimationTimer = _global.setTimeout(Delegate.create(this,this.cycleRandomAnimation),utils.Utils.getRandomNumber(5000,10000));
      this.doAnimation();
   }
   function doAnimation(angry, label)
   {
      var _loc5_;
      var _loc3_;
      if(this.mAnimationReady)
      {
         this.mAnimationReady = false;
         if(label == undefined)
         {
            _loc5_ = ["yell","surprised"];
            _loc3_ = ["lookDown","lookLeft_lookRight"];
            label = _loc3_[utils.Utils.getRandomNumber(0,_loc3_.length,Math.floor)];
            if(angry)
            {
               label = _loc5_[utils.Utils.getRandomNumber(0,_loc5_.length,Math.floor)];
            }
         }
         this.mHitClip.gotoAndPlay(label);
         _global.setTimeout(Delegate.create(this,this.animationReady),1500);
      }
   }
   function animationReady()
   {
      this.mAnimationReady = true;
   }
   function addBulletHole()
   {
      var _loc3_ = this.mHitClip.getNextHighestDepth();
      var _loc2_ = this.mHitClip.attachMovie(this.BULLET_HOLE_ASSET,"bullet" + _loc3_,_loc3_);
      _loc2_._y = utils.Utils.getRandomNumber(-6,65);
      _loc2_._x = utils.Utils.getRandomNumber(-18,18);
      _loc2_._rotation = utils.Utils.getRandomNumber(0,359);
      _loc2_._xscale = _loc2_._yscale = utils.Utils.getRandomNumber(50,75);
      _loc2_._alpha = utils.Utils.getRandomNumber(40,80);
      var _loc4_;
      if(this.mBulletHoles.length >= this.MAX_BULLET_HOLES)
      {
         _loc4_ = this.mBulletHoles.pop();
         _loc4_.removeMovieClip();
      }
      this.mBulletHoles.push(_loc2_);
      this.doAnimation(true);
   }
   function crash()
   {
      this.doAnimation(true);
      super.crash();
      super.dive();
   }
   function takeDamage(damage)
   {
      super.takeDamage(damage);
      if(utils.Utils.pickRandomNumber([0,1,2,3]) == 0)
      {
         this.addBulletHole();
      }
   }
   function updateMaxVelocity(rotation)
   {
      super.updateMaxVelocity(rotation);
      if(this.mMaxVelocity > this.MAX_VELOCITY * 0.85)
      {
         this.doAnimation(false,utils.Utils.pickRandomElement(["steerRight_steerLeft","steerForward"]));
      }
   }
}
