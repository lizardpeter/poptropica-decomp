class fx.VirtualCamera
{
   var _debug;
   var _dynamicRegistration;
   var _mapHeight;
   var _mapWidth;
   var _mapX;
   var _mapY;
   var _waypoints;
   var mBoundsMax;
   var mBoundsMin;
   var mClip;
   var mInitClipPosition;
   var mPlanes;
   var mScreenHeight;
   var mScreenWidth;
   var mTarget = null;
   var mTargetPosition = null;
   var _zoomScale = 100;
   var _targetZoom = 100;
   var _zoomStep = 10;
   var _moveRate = 0.25;
   var _baseMoveRate = 0.25;
   var _deadZone = 1;
   var _constantRate = false;
   function VirtualCamera(clip, screenWidth, screenHeight, mapXPos, mapYPos, mapWidth, mapHeight)
   {
      this.mClip = clip;
      this.mScreenWidth = screenWidth;
      this.mScreenHeight = screenHeight;
      this.mInitClipPosition = new flash.geom.Point(this.mClip._x,this.mClip._y);
      this._mapX = mapXPos;
      this._mapY = mapYPos;
      this._mapWidth = mapWidth;
      this._mapHeight = mapHeight;
      this.mBoundsMin = new flash.geom.Point(null,null);
      this.mBoundsMax = new flash.geom.Point(null,null);
      if(this._mapWidth != undefined && this._mapX != undefined)
      {
         this.mBoundsMin.x = this.mScreenWidth - (this._mapX + this._mapWidth);
         this.mBoundsMax.x = this._mapX;
      }
      if(this._mapHeight != undefined && this._mapY != undefined)
      {
         this.mBoundsMin.y = this.mScreenHeight - (this._mapY + this._mapHeight);
         this.mBoundsMax.y = this._mapY;
      }
      this._dynamicRegistration = new fx.DynamicRegistration();
      this._waypoints = new utils.Waypoints();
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
   function setTarget(target)
   {
      this.mTargetPosition = null;
      this.mTarget = target;
   }
   function setTargetPosition(x, y)
   {
      this.mTarget = null;
      this.mTargetPosition = new flash.geom.Point(x,y);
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
   function setMoveRate(rate, constant)
   {
      this.zoom(this._targetZoom);
      this._moveRate = this._baseMoveRate = rate;
      this._constantRate = constant;
      if(constant)
      {
         this._deadZone = this._moveRate * 1.5;
      }
      else
      {
         this._deadZone = 1;
      }
   }
   function zoom(scale, step)
   {
      this._targetZoom = scale;
      if(step == undefined)
      {
         this.setZoomScale(this._targetZoom);
      }
      else
      {
         this._zoomStep = step;
      }
   }
   function followPoints(points, loop)
   {
      this._waypoints.follow(points,loop);
      this.setTargetPosition(this._waypoints.destination.x,this._waypoints.destination.y);
   }
   function endFollowPoints()
   {
      this._waypoints.end();
   }
   function update()
   {
      var _loc12_;
      var _loc8_;
      var _loc10_;
      var _loc11_;
      var _loc4_;
      var _loc9_;
      var _loc5_;
      var _loc6_;
      var _loc2_;
      var _loc3_;
      var _loc14_;
      var _loc13_;
      var _loc7_;
      if(this.mTarget != null || this.mTargetPosition != null)
      {
         _loc12_ = this.updateZoom();
         _loc8_ = this._zoomScale / 100;
         _loc10_ = this.mScreenWidth * 0.5;
         _loc11_ = this.mScreenHeight * 0.5;
         _loc4_ = new flash.geom.Point(this.mTarget._x,this.mTarget._y);
         if(this.mTargetPosition != null)
         {
            _loc4_ = this.mTargetPosition.clone();
         }
         _loc9_ = _loc4_.clone();
         _loc4_.x *= _loc8_;
         _loc4_.y *= _loc8_;
         _loc4_.x += this.mClip._x;
         _loc4_.y += this.mClip._y;
         _loc5_ = _loc10_ - _loc4_.x;
         _loc6_ = _loc11_ - _loc4_.y;
         _loc2_ = _loc5_ * this._moveRate;
         _loc3_ = _loc6_ * this._moveRate;
         _loc14_ = this.mClip._x;
         _loc13_ = this.mClip._y;
         if(this._constantRate)
         {
            if(_loc2_ >= this._deadZone)
            {
               _loc2_ = this._moveRate;
            }
            else if(_loc2_ <= - this._deadZone)
            {
               _loc2_ = - this._moveRate;
            }
            else
            {
               _loc2_ = _loc5_;
            }
            if(_loc3_ >= this._deadZone)
            {
               _loc3_ = this._moveRate;
            }
            else if(_loc3_ <= - this._deadZone)
            {
               _loc3_ = - this._moveRate;
            }
            else
            {
               _loc3_ = _loc6_;
            }
         }
         if(Math.abs(_loc5_) >= this._deadZone || Math.abs(_loc6_) >= this._deadZone || _loc12_)
         {
            this._dynamicRegistration.setRegistration(this.mClip,_loc9_.x,_loc9_.y);
            if(this.mClip._x + _loc2_ > this.mBoundsMax.x && this.mBoundsMax.x != null)
            {
               this.mClip._x = this.mBoundsMax.x;
               _loc2_ = 0;
            }
            else if(this.mClip._x + _loc2_ < this.mBoundsMin.x && this.mBoundsMin.x != null)
            {
               this.mClip._x = this.mBoundsMin.x;
               _loc2_ = 0;
            }
            else
            {
               this.mClip._x += _loc2_;
            }
            if(this.mClip._y + _loc3_ > this.mBoundsMax.y && this.mBoundsMax.y != null)
            {
               this.mClip._y = this.mBoundsMax.y;
               _loc3_ = 0;
            }
            else if(this.mClip._y + _loc3_ < this.mBoundsMin.y && this.mBoundsMin.y != null)
            {
               this.mClip._y = this.mBoundsMin.y;
               _loc3_ = 0;
            }
            else
            {
               this.mClip._y += _loc3_;
            }
         }
         else
         {
            if(this.mClip._x + _loc5_ > this.mBoundsMax.x && this.mBoundsMax.x != null)
            {
               this.mClip._x = this.mBoundsMax.x;
            }
            else if(this.mClip._x + _loc5_ < this.mBoundsMin.x && this.mBoundsMin.x != null)
            {
               this.mClip._x = this.mBoundsMin.x;
            }
            else
            {
               this.mClip._x += _loc5_;
            }
            if(this.mClip._y + _loc6_ > this.mBoundsMax.y && this.mBoundsMax.y != null)
            {
               this.mClip._y = this.mBoundsMax.y;
            }
            else if(this.mClip._y + _loc6_ < this.mBoundsMin.y && this.mBoundsMin.y != null)
            {
               this.mClip._y = this.mBoundsMin.y;
            }
            else
            {
               this.mClip._y += _loc6_;
            }
            _loc2_ = 0;
            _loc3_ = 0;
         }
         if(this._waypoints.following && _loc2_ == 0 && _loc3_ == 0)
         {
            _loc7_ = this._waypoints.next();
            if(_loc7_ != null)
            {
               this.setTargetPosition(_loc7_.x,_loc7_.y);
            }
         }
         this.shiftPlanes(this.mClip._x - _loc14_,this.mClip._y - _loc13_);
         return new flash.geom.Point(_loc5_,_loc6_);
      }
   }
   function setZoomScale(scale)
   {
      var _loc2_ = scale / 100;
      this.mBoundsMin = new flash.geom.Point(this.mScreenWidth - (this._mapX + this._mapWidth * _loc2_),this.mScreenHeight - (this._mapY + this._mapHeight * _loc2_));
      this.mBoundsMax = new flash.geom.Point(this._mapX,this._mapY);
      this._zoomScale = scale;
      this._moveRate = this._baseMoveRate * _loc2_;
      this._dynamicRegistration.set_xscale2(this.mClip,this._zoomScale);
      this._dynamicRegistration.set_yscale2(this.mClip,this._zoomScale);
   }
   function updateZoom()
   {
      if(this._zoomScale != this._targetZoom)
      {
         if(this._targetZoom > this._zoomScale && this._zoomScale + this._zoomStep < this._targetZoom)
         {
            this.setZoomScale(this._zoomScale + this._zoomStep);
         }
         else if(this._targetZoom < this._zoomScale && this._zoomScale - this._zoomStep > this._targetZoom)
         {
            this.setZoomScale(this._zoomScale - this._zoomStep);
         }
         else
         {
            this.setZoomScale(this._targetZoom);
         }
         return true;
      }
      return false;
   }
   function shiftPlanes(x, y)
   {
      var _loc2_;
      var _loc8_;
      var _loc4_;
      var _loc5_;
      var _loc9_ = this._zoomScale / 100;
      var _loc3_ = 0;
      var _loc7_;
      var _loc6_;
      while(_loc3_ < this.mPlanes.length)
      {
         _loc2_ = this.mPlanes[_loc3_].clip;
         _loc8_ = this.mPlanes[_loc3_].scrollRate;
         _loc4_ = (- x) / _loc9_ * _loc8_;
         _loc5_ = (- y) / _loc9_ * _loc8_;
         _loc7_ = 0;
         _loc6_ = 0;
         if(_loc2_._x + _loc4_ <= - this.mBoundsMin.x)
         {
            if(_loc2_._x + _loc4_ >= _loc7_ && _loc2_._x + _loc4_ + this.mClip._x <= - _loc7_)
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
            _loc2_._x = - this.mBoundsMin.x;
         }
         if(_loc2_._y + _loc5_ <= - this.mBoundsMin.y)
         {
            if(_loc2_._y + _loc5_ >= _loc6_ && _loc2_._y + _loc5_ + this.mClip._y <= - _loc6_)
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
            _loc2_._y = - this.mBoundsMin.y;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function set debug(debug)
   {
      this._debug = debug;
   }
   function set deadZone(deadZone)
   {
      this._deadZone = deadZone;
   }
   function get zoomScale()
   {
      return this._zoomScale;
   }
   function get position()
   {
      var _loc2_ = new flash.geom.Point(this.mTarget._x,this.mTarget._y);
      if(this.mTargetPosition != null)
      {
         _loc2_ = this.mTargetPosition.clone();
      }
      return _loc2_;
   }
   function get viewPort()
   {
      return new flash.geom.Rectangle(this.mClip._x,this.mClip._y,this.mScreenWidth,this.mScreenHeight);
   }
}
