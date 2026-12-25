class shared.VirtualCamera
{
   var mTarget = null;
   var MOVE_RATE = 0.25;
   var mPanRate = shared.VirtualCamera.prototype.MOVE_RATE;
   function VirtualCamera(clip, screenWidth, screenHeight, mapXPos, mapYPos, mapWidth, mapHeight) /*: 9 4 5 7 3 2 6 8 */
   {
      this.mClip = clip;
      this.mScreenWidth = screenWidth;
      this.mScreenHeight = screenHeight;
      this.mInitClipPosition = new flash.geom.Point(this.mClip._x, this.mClip._y);
      this.mBoundsMin = new flash.geom.Point(this.mScreenWidth - (mapXPos + mapWidth), this.mScreenHeight - (mapYPos + mapHeight));
      this.mBoundsMax = new flash.geom.Point(mapXPos, mapYPos);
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
   function setTarget(scope, target, panRate) /*: 5 4 3 2 */
   {
      if(panRate)
      {
         this.mPanRate = panRate;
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
      return new flash.geom.Point(this.mClip._x - clip._x, this.mClip._y - clip._y);
   }
   function getClipOffset(clip)
   {
      return new flash.geom.Point(this.mInitClipPosition.x - this.mClip._x, this.mInitClipPosition.y - this.mClip._y);
   }
   function addPlane(clip, scrollRate)
   {
      if(this.mPlanes == undefined)
      {
         this.mPlanes = new Array();
      }
      this.mPlanes.push({clip: clip, scrollRate: scrollRate});
   }
   function setMoveRate(rate)
   {
      this.MOVE_RATE = rate;
   }
   function followTarget()
   {
      if(this.mTarget != null)
      {
         _loc6_ = this.mScreenWidth * 0.5 + com.poptropica.models.PopModelConst.__get__gameplayX();
         _loc7_ = this.mScreenHeight * 0.5 + com.poptropica.models.PopModelConst.__get__gameplayY();
         _loc3_ = new flash.geom.Point(this.mTarget._x, this.mTarget._y);
         this.mTargetScope.localToGlobal(_loc3_);
         _loc4_ = _loc6_ - _loc3_.x;
         _loc5_ = _loc7_ - _loc3_.y;
         _loc9_ = this.mClip._x;
         _loc8_ = this.mClip._y;
         _loc2_ = this.MOVE_RATE;
         if(this.mClip._x + _loc4_ * _loc2_ > this.mBoundsMax.x)
         {
            this.mClip._x = this.mBoundsMax.x;
         }
         else if(this.mClip._x + _loc4_ * _loc2_ < this.mBoundsMin.x)
         {
            this.mClip._x = this.mBoundsMin.x;
         }
         else
         {
            this.mClip._x += _loc4_ * _loc2_;
         }
         if(this.mClip._y + _loc5_ * _loc2_ > this.mBoundsMax.y)
         {
            this.mClip._y = this.mBoundsMax.y;
         }
         else if(this.mClip._y + _loc5_ * _loc2_ < this.mBoundsMin.y)
         {
            this.mClip._y = this.mBoundsMin.y;
         }
         else
         {
            this.mClip._y += _loc5_ * _loc2_;
         }
         this.shiftPlanes((this.mClip._x - _loc9_) * 2, (this.mClip._y - _loc8_) * 2);
      }
   }
   function shiftPlanes(x, y) /*: 9 8 7 */
   {
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      var _loc5_ = undefined;
      for(var _loc3_ = 0; _loc3_ < this.mPlanes.length; _loc3_++)
      {
         _loc2_ = this.mPlanes[_loc3_].clip;
         _loc6_ = this.mPlanes[_loc3_].scrollRate;
         _loc4_ = x * _loc6_;
         _loc5_ = y * _loc6_;
         if(_loc2_._x + _loc4_ >= 0 - (_loc2_._width + this.mBoundsMax.x))
         {
            if(_loc2_._x + _loc4_ <= 0)
            {
               _loc2_._x += _loc4_;
            }
            else
            {
               _loc2_._x = 0;
            }
         }
         else
         {
            _loc2_._x = _loc2_._width;
         }
         if(_loc2_._y + _loc5_ >= 0 - (_loc2_._height + this.mBoundsMax.y))
         {
            if(_loc2_._y + _loc5_ <= 0)
            {
               _loc2_._y += _loc5_;
            }
            else
            {
               _loc2_._y = 0;
            }
         }
         else
         {
            _loc2_._y = _loc2_._height;
         }
      }
   }
}
