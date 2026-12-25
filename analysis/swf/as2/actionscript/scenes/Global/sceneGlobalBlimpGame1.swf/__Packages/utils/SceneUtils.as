class utils.SceneUtils
{
   static var addEventListener;
   static var dispatchEvent;
   static var mBaseScope;
   static var mCameraScope;
   static var mCharContainer;
   static var mSceneContainer;
   function SceneUtils()
   {
      trace("SceneUtils is a static class and should not be instantiated.");
   }
   static function init(baseScope, cameraScope)
   {
      mBaseScope = baseScope;
      mCameraScope = cameraScope;
      mx.events.EventDispatcher.initialize(utils.SceneUtils);
   }
   static function createSceneShell()
   {
      delete mBaseScope.pan;
      delete mBaseScope.setPosition;
      mBaseScope.navBar._visible = false;
      createCharShell();
   }
   static function createCharShell()
   {
      mSceneContainer = mCameraScope.createEmptyMovieClip("scene",mCameraScope.getNextHighestDepth());
      mSceneContainer.initChars = mx.utils.Delegate.create(utils.SceneUtils,initChars);
      mCharContainer = mSceneContainer.createEmptyMovieClip("char",mSceneContainer.getNextHighestDepth());
      mBaseScope.loadSceneChars(0);
   }
   static function getElementsInContainer(clip, targetName, elementType)
   {
      var _loc1_;
      var _loc2_;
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
            if(_loc2_.slice(0,targetName.length) == targetName)
            {
               _loc5_.push(_loc1_);
            }
         }
      }
      return _loc5_;
   }
   static function getDistanceBetweenClips(clip1, clip2)
   {
      var _loc2_ = new flash.geom.Point(clip1._x,clip1._y);
      var _loc1_ = new flash.geom.Point(clip2._x,clip2._y);
      return flash.geom.Point.distance(_loc2_,_loc1_);
   }
   static function checkDistanceBetweenClips(clip1, clip2, range, imprecise)
   {
      var _loc2_ = new flash.geom.Point(clip1._x,clip1._y);
      var _loc1_ = new flash.geom.Point(clip2._x,clip2._y);
      var _loc3_;
      if(imprecise)
      {
         _loc3_ = Math.abs(_loc2_.x - _loc1_.x) + Math.abs(_loc2_.y - _loc1_.y);
      }
      else
      {
         _loc3_ = flash.geom.Point.distance(_loc2_,_loc1_);
      }
      if(_loc3_ <= range)
      {
         return true;
      }
      return false;
   }
   static function initChars()
   {
      mCharContainer.createBackPlayer();
      mCharContainer.avatar.nextFrame();
      mBaseScope.nextFrame();
      mCharContainer._visible = false;
      delete mCameraScope.onEnterFrame;
      delete mCharContainer.onEnterFrame;
      delete mCharContainer.onRollOver;
      delete mCharContainer.onRelease;
      delete mCharContainer.onPress;
      dispatchEvent({type:"CharLoadComplete"});
   }
}
