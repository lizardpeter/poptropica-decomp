class MapCamera
{
   static var mTarget = null;
   static var MOVE_DELAY = 1;
   function MapCamera()
   {
   }
   static function init(clip, screenWidth, screenHeight, mapXPos, mapYPos, mapWidth, mapHeight) /*: 8 6 7 4 2 1 3 5 */
   {
      MapCamera.mClip = clip;
      MapCamera.mScreenWidth = screenWidth;
      MapCamera.mScreenHeight = screenHeight;
      MapCamera.mMapWidth = mapWidth;
      MapCamera.mMapHeight = mapHeight;
      MapCamera.mBoundsMin = new flash.geom.Point(MapCamera.mScreenWidth - (mapXPos + mapWidth), screenHeight - (mapYPos + mapHeight));
      MapCamera.mBoundsMax = new flash.geom.Point(mapXPos, mapYPos);
   }
   static function setTarget(scope, target) /*: 3 2 1 */
   {
      MapCamera.mTargetScope = scope;
      MapCamera.mTarget = target;
   }
   static function getTarget()
   {
      return MapCamera.mTarget;
   }
   static function getPlaneOffset(clip)
   {
      return new flash.geom.Point(MapCamera.mClip._x - clip._x, MapCamera.mClip._y - clip._y);
   }
   static function addPlane(clip, scrollRate)
   {
      if(MapCamera.mPlanes == undefined)
      {
         MapCamera.mPlanes = new Array();
      }
      MapCamera.mPlanes.push({clip: clip, scrollRate: scrollRate});
   }
   static function followTarget(offsetX, offsetY) /*: 12 8 6 */
   {
      if(MapCamera.mTarget != null)
      {
         if(offsetX == undefined)
         {
            offsetX = 0;
         }
         if(offsetY == undefined)
         {
            offsetY = 0;
         }
         _loc5_ = MapCamera.mScreenWidth * 0.5 + com.poptropica.models.PopModelConst.__get__gameplayX();
         _loc7_ = MapCamera.mScreenHeight * 0.5 + com.poptropica.models.PopModelConst.__get__gameplayY();
         _loc4_ = MapCamera.mTarget.getClip();
         _loc1_ = new flash.geom.Point(_loc4_._x + offsetX, _loc4_._y + offsetY);
         MapCamera.mTargetScope.localToGlobal(_loc1_);
         _loc2_ = _loc5_ - _loc1_.x;
         _loc3_ = _loc7_ - _loc1_.y;
         _loc10_ = MapCamera.mClip._x;
         _loc9_ = MapCamera.mClip._y;
         _loc11_ = false;
         if(MapCamera.mClip._x + _loc2_ > MapCamera.mBoundsMax.x)
         {
            MapCamera.mClip._x = MapCamera.mBoundsMax.x;
         }
         else if(MapCamera.mClip._x + _loc2_ < MapCamera.mBoundsMin.x)
         {
            MapCamera.mClip._x = MapCamera.mBoundsMin.x;
         }
         else
         {
            MapCamera.mClip._x += _loc2_ * MapCamera.MOVE_DELAY;
         }
         if(MapCamera.mClip._y + _loc3_ > MapCamera.mBoundsMax.y)
         {
            MapCamera.mClip._y = MapCamera.mBoundsMax.y;
         }
         else if(MapCamera.mClip._y + _loc3_ < MapCamera.mBoundsMin.y)
         {
            MapCamera.mClip._y = MapCamera.mBoundsMin.y;
         }
         else
         {
            MapCamera.mClip._y += _loc3_ * MapCamera.MOVE_DELAY;
         }
         MapCamera.shiftPlanes(MapCamera.mClip._x - _loc10_, MapCamera.mClip._y - _loc9_);
      }
   }
   static function shiftPlanes(x, y) /*: 6 5 4 */
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      for(var _loc1_ = 0; _loc1_ < MapCamera.mPlanes.length; _loc1_++)
      {
         _loc2_ = MapCamera.mPlanes[_loc1_].clip;
         _loc3_ = MapCamera.mPlanes[_loc1_].scrollRate;
         _loc2_._x += x * _loc3_;
         _loc2_._y += y * _loc3_;
      }
   }
}
