class fx.VirtualCamera
{
   var mBoundsMax;
   var mBoundsMin;
   var mClip;
   var mInitClipPosition;
   var mPlanes;
   var mScreenHeight;
   var mScreenWidth;
   var mTargetScope;
   var mTarget = null;
   var MOVE_RATE = 0.25;
   function VirtualCamera(clip, screenWidth, screenHeight, mapXPos, mapYPos, mapWidth, mapHeight)
   {
      this.mClip = clip;
      this.mScreenWidth = screenWidth;
      this.mScreenHeight = screenHeight;
      this.mInitClipPosition = new flash.geom.Point(this.mClip._x,this.mClip._y);
      this.mBoundsMin = new flash.geom.Point(this.mScreenWidth - (mapXPos + mapWidth),this.mScreenHeight - (mapYPos + mapHeight));
      this.mBoundsMax = new flash.geom.Point(mapXPos,mapYPos);
   }
   function destroy()
   {
      this.mClip = null;
      this.mScreenWidth = null;
      this.mScreenHeight = null;
      this.mInitClipPosition = null;
      this.mBoundsMin = null;
      this.mBoundsMax = null;
      this.mPlanes = null;
   }
   function setTarget(scope, target, moveRate)
   {
      if(moveRate)
      {
         this.MOVE_RATE = moveRate;
      }
      this.mTargetScope = scope;
      this.mTarget = target;
   }
   function getTarget()
   {
      return this.mTarget;
   }
   function getTargetOffset(clip)
   {
      return new flash.geom.Point(this.mClip._x - clip._x,this.mClip._y - clip._y);
   }
   function getClipOffset(clip)
   {
      return new flash.geom.Point(this.mInitClipPosition.x - this.mClip._x,this.mInitClipPosition.y - this.mClip._y);
   }
   function addPlane(clip, scrollRate)
   {
      if(this.mPlanes == undefined)
      {
         this.mPlanes = new Array();
      }
      this.mPlanes.push({clip:clip,scrollRate:scrollRate});
   }
   function setMoveRate(rate)
   {
      this.MOVE_RATE = rate;
   }
   function followTarget()
   {
      var _loc6_;
      var _loc7_;
      var _loc5_;
      var _loc3_;
      var _loc4_;
      var _loc9_;
      var _loc8_;
      var _loc2_;
      if(this.mTarget != null)
      {
         _loc6_ = this.mScreenWidth * 0.5 + com.poptropica.models.PopModelConst.gameplayX;
         _loc7_ = this.mScreenHeight * 0.5 + com.poptropica.models.PopModelConst.gameplayY;
         _loc5_ = new flash.geom.Point(this.mTarget._x,this.mTarget._y);
         this.mTargetScope.localToGlobal(_loc5_);
         _loc3_ = _loc6_ - _loc5_.x;
         _loc4_ = _loc7_ - _loc5_.y;
         _loc9_ = this.mClip._x;
         _loc8_ = this.mClip._y;
         _loc2_ = this.MOVE_RATE;
         if(this.mClip._x + _loc3_ * _loc2_ > this.mBoundsMax.x)
         {
            this.mClip._x = this.mBoundsMax.x;
         }
         else if(this.mClip._x + _loc3_ * _loc2_ < this.mBoundsMin.x)
         {
            this.mClip._x = this.mBoundsMin.x;
         }
         else
         {
            this.mClip._x += _loc3_ * _loc2_;
         }
         if(this.mClip._y + _loc4_ * _loc2_ > this.mBoundsMax.y)
         {
            this.mClip._y = this.mBoundsMax.y;
         }
         else if(this.mClip._y + _loc4_ * _loc2_ < this.mBoundsMin.y)
         {
            this.mClip._y = this.mBoundsMin.y;
         }
         else
         {
            this.mClip._y += _loc4_ * _loc2_;
         }
         this.shiftPlanes(this.mClip._x - _loc9_,this.mClip._y - _loc8_);
         return new flash.geom.Point(_loc3_,_loc4_);
      }
   }
   function shiftPlanes(x, y)
   {
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc2_ = 0;
      while(_loc2_ < this.mPlanes.length)
      {
         _loc3_ = this.mPlanes[_loc2_].clip;
         _loc4_ = this.mPlanes[_loc2_].scrollRate;
         _loc5_ = (- x) * _loc4_;
         _loc6_ = (- y) * _loc4_;
         _loc3_._x += _loc5_;
         _loc3_._y += _loc6_;
         _loc2_ = _loc2_ + 1;
      }
   }
}
