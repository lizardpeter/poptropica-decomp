class Zepplin extends Enemy
{
   var FIRE_ASSET;
   var mClip;
   var mContainer;
   var mCrashing;
   var mFireContainer;
   var mLeftGunAim;
   var mRightGunAim;
   var mAimingAtTarget = false;
   var mSavedWaypoint = null;
   function Zepplin(scope, position, asset)
   {
      super(scope,position,asset);
      this.FIRE_ASSET = "lightningBullet";
   }
   function update(cameraOffset)
   {
      super.update(cameraOffset);
      if(this.mAimingAtTarget)
      {
         this.mLeftGunAim.update();
         this.mRightGunAim.update();
         if(Math.abs(this.mLeftGunAim.getAngleDelta()) < 6.5 && Math.abs(this.mRightGunAim.getAngleDelta()) < 6.5)
         {
            this.mAimingAtTarget = false;
            this.fire(this.mClip.balloon.leftGun,cameraOffset);
            this.fire(this.mClip.balloon.rightGun,cameraOffset);
            if(this.mSavedWaypoint)
            {
               super.moveToTarget(this.mSavedWaypoint);
               this.mLeftGunAim.setRotationTargetPosition(new flash.geom.Point(-100,-100));
               this.mRightGunAim.setRotationTargetPosition(new flash.geom.Point(100,-100));
               this.mSavedWaypoint = null;
            }
         }
      }
      this.updateFire();
   }
   function fire(gun, cameraOffset)
   {
      if(!this.mCrashing)
      {
         this.createFire(gun,cameraOffset);
         return true;
      }
      return false;
   }
   function moveToTarget(position)
   {
      if(!this.mAimingAtTarget)
      {
         super.moveToTarget(position);
      }
      else
      {
         this.mSavedWaypoint = position;
      }
   }
   function fireAtTarget(position)
   {
      var _loc4_ = new flash.geom.Point(position.x - this.mClip._x - this.mClip.balloon._x - this.mClip.balloon.leftGun._x,position.y - this.mClip._y - this.mClip.balloon._y - this.mClip.balloon.leftGun._y);
      var _loc3_ = new flash.geom.Point(position.x - this.mClip._x - this.mClip.balloon._x - this.mClip.balloon.rightGun._x,position.y - this.mClip._y - this.mClip.balloon._y - this.mClip.balloon.rightGun._y);
      this.mLeftGunAim.setRotationTargetPosition(_loc4_);
      this.mRightGunAim.setRotationTargetPosition(_loc3_);
      this.mAimingAtTarget = true;
   }
   function destroy()
   {
      super.destroy();
   }
   function assetLoaded()
   {
      super.assetLoaded();
      this.mLeftGunAim = new MouseRotate(this.mContainer,this.mClip.balloon.leftGun,6);
      this.mRightGunAim = new MouseRotate(this.mContainer,this.mClip.balloon.rightGun,6);
      this.mLeftGunAim.setRotationTargetPosition(new flash.geom.Point(-100,-100));
      this.mRightGunAim.setRotationTargetPosition(new flash.geom.Point(100,-100));
   }
   function updateFire()
   {
      for(var _loc2_ in this.mFireContainer)
      {
         this.updateFireClip(this.mFireContainer[_loc2_]);
      }
   }
   function createFire(gun, cameraOffset)
   {
      var _loc17_ = 5;
      var _loc2_ = new flash.geom.Point(gun.target._x,gun.target._y);
      gun.localToGlobal(_loc2_);
      _loc2_.x += cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX;
      _loc2_.y += cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY;
      var _loc11_ = _loc2_.x;
      var _loc10_ = _loc2_.y;
      var _loc5_ = 100;
      var _loc6_ = this.mFireContainer.getNextHighestDepth();
      var _loc3_ = this.mFireContainer.attachMovie(this.FIRE_ASSET,this.FIRE_ASSET + _loc6_,_loc6_,{_x:_loc11_,_y:_loc10_,_xscale:_loc5_,_yscale:_loc5_});
      _loc3_._rotation = gun._rotation;
      var _loc7_ = 20;
      var _loc9_ = Math.sin(gun._rotation * 3.141592653589793 / 180) * _loc7_;
      var _loc8_ = Math.cos(gun._rotation * 3.141592653589793 / 180) * _loc7_ * -1;
      _loc3_.velX = _loc9_;
      _loc3_.velY = _loc8_;
      _loc3_.time = 0;
      fx.FullScreen.fadeColorScreen(false,0.1,0.03,1,this.mContainer._parent,16777215,70);
   }
   function updateFireClip(clip)
   {
      clip._x += clip.velX;
      clip._y += clip.velY;
      if(clip.time > 18)
      {
         clip._alpha -= 10;
      }
      else
      {
         clip.time = clip.time + 1;
      }
      if(clip._alpha < 0)
      {
         clip.removeMovieClip();
      }
   }
}
