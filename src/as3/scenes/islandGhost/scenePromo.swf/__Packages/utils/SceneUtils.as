class utils.SceneUtils
{
   function SceneUtils()
   {
      trace("SceneUtils is a static class and should not be instantiated.");
   }
   static function init(baseScope, cameraScope)
   {
      utils.SceneUtils.mBaseScope = baseScope;
      utils.SceneUtils.mCameraScope = cameraScope;
      mx.events.EventDispatcher.initialize(utils.SceneUtils);
   }
   static function createSceneShell()
   {
      delete utils.SceneUtils.mBaseScope.pan;
      delete utils.SceneUtils.mBaseScope.setPosition;
      utils.SceneUtils.mBaseScope.navBar._visible = false;
      utils.SceneUtils.createCharShell();
   }
   static function createCharShell()
   {
      utils.SceneUtils.mSceneContainer = utils.SceneUtils.mCameraScope.createEmptyMovieClip("scene", utils.SceneUtils.mCameraScope.getNextHighestDepth());
      utils.SceneUtils.mSceneContainer.initChars = mx.utils.Delegate.create(utils.SceneUtils, utils.SceneUtils.initChars);
      utils.SceneUtils.mCharContainer = utils.SceneUtils.mSceneContainer.createEmptyMovieClip("char", utils.SceneUtils.mSceneContainer.getNextHighestDepth());
      utils.SceneUtils.mBaseScope.loadSceneChars(0);
   }
   static function getElementsInContainer(clip, targetName, elementType) /*: 8 4 3 6 */
   {
      var _loc1_ = undefined;
      var _loc2_ = undefined;
      var _loc5_ = new Array();
      if(elementType == undefined)
      {
         elementType = "movieclip";
      }
      for(var _loc7_ in clip)
      {
         _loc1_ = clip[_loc7_];
         if(typeof _loc1_ == elementType)
         {
            _loc2_ = _loc1_._name;
            if(_loc2_.slice(0, targetName.length) == targetName)
            {
               _loc5_.push(_loc1_);
            }
         }
      }
      return _loc5_;
   }
   static function getDistanceBetweenClips(clip1, clip2) /*: 5 4 3 */
   {
      var _loc2_ = new flash.geom.Point(clip1._x, clip1._y);
      var _loc1_ = new flash.geom.Point(clip2._x, clip2._y);
      return flash.geom.Point.distance(_loc2_, _loc1_);
   }
   static function checkDistanceBetweenClips(clip1, clip2, range, imprecise) /*: 8 5 4 7 6 */
   {
      var _loc2_ = new flash.geom.Point(clip1._x, clip1._y);
      var _loc1_ = new flash.geom.Point(clip2._x, clip2._y);
      var _loc3_ = undefined;
      if(imprecise)
      {
         _loc3_ = Math.abs(_loc2_.x - _loc1_.x) + Math.abs(_loc2_.y - _loc1_.y);
      }
      else
      {
         _loc3_ = flash.geom.Point.distance(_loc2_, _loc1_);
      }
      if(_loc3_ <= range)
      {
         return true;
      }
      else
      {
         return false;
      }
   }
   static function initChars() /*: 2 */
   {
      utils.SceneUtils.mCharContainer.createBackPlayer();
      utils.SceneUtils.mCharContainer.avatar.nextFrame();
      utils.SceneUtils.mBaseScope.nextFrame();
      utils.SceneUtils.mCharContainer._visible = false;
      delete utils.SceneUtils.mCameraScope.onEnterFrame;
      delete utils.SceneUtils.mCharContainer.onEnterFrame;
      delete utils.SceneUtils.mCharContainer.onRollOver;
      delete utils.SceneUtils.mCharContainer.onRelease;
      delete utils.SceneUtils.mCharContainer.onPress;
      utils.SceneUtils.dispatchEvent({type: "CharLoadComplete"});
   }
}
