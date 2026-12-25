class MapCamera
{
   static var mBoundsMax;
   static var mBoundsMin;
   static var mClip;
   static var mMapHeight;
   static var mMapWidth;
   static var mPlanes;
   static var mScreenHeight;
   static var mScreenWidth;
   static var mTargetScope;
   static var mTarget = null;
   static var MOVE_DELAY = 1;
   function MapCamera()
   {
   }
   static function init(clip, screenWidth, screenHeight, mapXPos, mapYPos, mapWidth, mapHeight)
   {
      mClip = clip;
      mScreenWidth = screenWidth;
      mScreenHeight = screenHeight;
      mMapWidth = mapWidth;
      mMapHeight = mapHeight;
      mBoundsMin = new flash.geom.Point(mScreenWidth - (mapXPos + mapWidth),screenHeight - (mapYPos + mapHeight));
      mBoundsMax = new flash.geom.Point(mapXPos,mapYPos);
   }
   static function setTarget(scope, target)
   {
      mTargetScope = scope;
      mTarget = target;
   }
   static function getTarget()
   {
      return mTarget;
   }
   static function getPlaneOffset(clip)
   {
      return new flash.geom.Point(mClip._x - clip._x,mClip._y - clip._y);
   }
   static function addPlane(clip, scrollRate)
   {
      if(mPlanes == undefined)
      {
         mPlanes = new Array();
      }
      mPlanes.push({clip:clip,scrollRate:scrollRate});
   }
   static function followTarget(offsetX, offsetY)
   {
      var _loc5_;
      var _loc7_;
      var _loc4_;
      var _loc1_;
      var _loc2_;
      var _loc3_;
      var _loc10_;
      var _loc9_;
      var _loc11_;
      if(mTarget != null)
      {
         if(offsetX == undefined)
         {
            offsetX = 0;
         }
         if(offsetY == undefined)
         {
            offsetY = 0;
         }
         _loc5_ = mScreenWidth * 0.5 + com.poptropica.models.PopModelConst.gameplayX;
         _loc7_ = mScreenHeight * 0.5 + com.poptropica.models.PopModelConst.gameplayY;
         _loc4_ = mTarget.getClip();
         _loc1_ = new flash.geom.Point(_loc4_._x + offsetX,_loc4_._y + offsetY);
         mTargetScope.localToGlobal(_loc1_);
         _loc2_ = _loc5_ - _loc1_.x;
         _loc3_ = _loc7_ - _loc1_.y;
         _loc10_ = mClip._x;
         _loc9_ = mClip._y;
         _loc11_ = false;
         if(mClip._x + _loc2_ > mBoundsMax.x)
         {
            mClip._x = mBoundsMax.x;
         }
         else if(mClip._x + _loc2_ < mBoundsMin.x)
         {
            mClip._x = mBoundsMin.x;
         }
         else
         {
            mClip._x += _loc2_ * MOVE_DELAY;
         }
         if(mClip._y + _loc3_ > mBoundsMax.y)
         {
            mClip._y = mBoundsMax.y;
         }
         else if(mClip._y + _loc3_ < mBoundsMin.y)
         {
            mClip._y = mBoundsMin.y;
         }
         else
         {
            mClip._y += _loc3_ * MOVE_DELAY;
         }
         shiftPlanes(mClip._x - _loc10_,mClip._y - _loc9_);
      }
   }
   static function shiftPlanes(x, y)
   {
      var _loc2_;
      var _loc3_;
      var _loc1_ = 0;
      while(_loc1_ < mPlanes.length)
      {
         _loc2_ = mPlanes[_loc1_].clip;
         _loc3_ = mPlanes[_loc1_].scrollRate;
         _loc2_._x += x * _loc3_;
         _loc2_._y += y * _loc3_;
         _loc1_ = _loc1_ + 1;
      }
   }
}
