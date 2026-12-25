class fx.FullScreen
{
   static var mClips = new Array();
   static var mShakeStates = [10,-10];
   static var mShakeState = 0;
   static var mShakeTime = 0.2;
   static var mContainer = null;
   function FullScreen()
   {
   }
   static function colorScreen(scope, color, alpha, id)
   {
      if(id == undefined)
      {
         id = 0;
      }
      if(mContainer == null)
      {
         mContainer = scope.createEmptyMovieClip("overlays",scope.getNextHighestDepth());
      }
      var _loc3_ = mContainer.getNextHighestDepth();
      var _loc2_ = mContainer.createEmptyMovieClip("overlay" + _loc3_,_loc3_);
      _loc2_.beginFill(color,alpha);
      _loc2_.moveTo(scope._x,scope._y);
      _loc2_.lineTo(scope._width,scope._y);
      _loc2_.lineTo(scope._width,scope._height);
      _loc2_.lineTo(scope._x,scope._height);
      mClips[id] = _loc2_;
   }
   static function clear(id)
   {
      if(id != undefined)
      {
         if(mClips[id])
         {
            mClips[id].removeMovieClip();
            mClips[id] = null;
         }
      }
      else
      {
         mContainer.removeMovieClip();
         mClips = new Array();
         mContainer = null;
      }
   }
   static function fadeColorScreen(fadeIn, fadeTime, fadeDelay, id, scope, color, alpha)
   {
      var _loc1_;
      if(id == undefined)
      {
         id = 0;
      }
      if(scope != undefined)
      {
         colorScreen(scope,color,alpha,id);
      }
      _loc1_ = mClips[id];
      if(fadeDelay == 0)
      {
         fadeDelay = 0;
      }
      if(fadeIn == undefined)
      {
         fadeIn = true;
      }
      if(fadeTime == undefined)
      {
         fadeTime = 0.2;
      }
      var _loc2_;
      if(fadeIn)
      {
         _loc1_._alpha = 0;
         _loc2_ = 100;
         caurina.transitions.Tweener.addTween(_loc1_,{_alpha:_loc2_,delay:fadeDelay,time:fadeTime,transition:"linear"});
      }
      else
      {
         _loc1_._alpha = 100;
         _loc2_ = 0;
         caurina.transitions.Tweener.addTween(_loc1_,{_alpha:_loc2_,delay:fadeDelay,time:fadeTime,transition:"linear",onComplete:mx.utils.Delegate.create(fx.FullScreen,clear),onCompleteParams:[id]});
      }
   }
   static function shake(shakeNow, scope, shakePoints, shakeTime, onlyOnce)
   {
      if(shakeNow == undefined)
      {
         shakeNow = true;
      }
      if(shakeTime != undefined)
      {
         mShakeTime = shakeTime;
      }
      if(shakePoints != undefined)
      {
         mShakeStates = shakePoints;
      }
      var _loc2_;
      var _loc9_;
      if(shakeNow)
      {
         _loc2_ = mShakeStates[mShakeState];
         mShakeState++;
         if(mShakeState == mShakeStates.length)
         {
            mShakeState = 0;
         }
         if(onlyOnce)
         {
            _loc9_ = 0;
            for(var _loc5_ in shakePoints)
            {
               _loc2_ = shakePoints[_loc5_];
               caurina.transitions.Tweener.addTween(scope,{_y:scope._y + _loc2_,delay:_loc9_,time:mShakeTime,transition:"linear"});
               _loc9_ += shakeTime;
            }
            caurina.transitions.Tweener.addTween(scope,{_y:0,time:mShakeTime,delay:_loc9_,transition:"linear"});
         }
         else
         {
            caurina.transitions.Tweener.addTween(scope,{_y:scope._y + _loc2_,time:mShakeTime,transition:"linear",onComplete:mx.utils.Delegate.create(fx.FullScreen,shake),onCompleteParams:[true,scope]});
         }
      }
      else
      {
         scope._y = 0;
         caurina.transitions.Tweener.removeTweens(scope);
      }
   }
}
