class code.DartGame.GameObjects.Dart
{
   static var DART_TYPE_0 = 0;
   static var DART_TYPE_1 = 1;
   static var DART_TYPE_2 = 2;
   static var DART_TYPE_3 = 3;
   static var _LIBRARY_ID_DART_0 = "DartRatty";
   static var _LIBRARY_ID_DART_1 = "DartOsprey";
   static var _LIBRARY_ID_DART_2 = "DartPeregrine";
   static var _LIBRARY_ID_DART_3 = "DartEagle";
   static var _LIBRARY_ID_DART_GUIDE = "DartGuide";
   static var _DART_PULL_BACK_PERSPECTIVE_SCALE = 0.4;
   static var _GRAVITY = 1.293;
   static var _DART_IN_AIR_PERSPECTIVE_SCALE = 0.939875;
   static var _DART_INITIAL_SPEED_X_SCALE = 0.25;
   static var _DART_INITIAL_SPEED_Y_SCALE = 0.29;
   static var _DART_INITIAL_SPEED_Z_SCALE = 0.12;
   static var _DART_FINAL_SCALE = 40;
   function Dart(parentContainer, dartID, dartType, maximumHeight)
   {
      this._dartContainer = parentContainer.createEmptyMovieClip("dartContainer_INSTANCE_" + dartID, parentContainer.getNextHighestDepth());
      this.hide();
      switch(dartType)
      {
         case code.DartGame.GameObjects.Dart.DART_TYPE_0:
            this._dartClip = this._dartContainer.attachMovie(code.DartGame.GameObjects.Dart._LIBRARY_ID_DART_0, "dart_INSTANCE_" + dartID, this._dartContainer.getNextHighestDepth());
            break;
         case code.DartGame.GameObjects.Dart.DART_TYPE_1:
            this._dartClip = this._dartContainer.attachMovie(code.DartGame.GameObjects.Dart._LIBRARY_ID_DART_1, "dart_INSTANCE_" + dartID, this._dartContainer.getNextHighestDepth());
            break;
         case code.DartGame.GameObjects.Dart.DART_TYPE_2:
            this._dartClip = this._dartContainer.attachMovie(code.DartGame.GameObjects.Dart._LIBRARY_ID_DART_2, "dart_INSTANCE_" + dartID, this._dartContainer.getNextHighestDepth());
            break;
         case code.DartGame.GameObjects.Dart.DART_TYPE_3:
            this._dartClip = this._dartContainer.attachMovie(code.DartGame.GameObjects.Dart._LIBRARY_ID_DART_3, "dart_INSTANCE_" + dartID, this._dartContainer.getNextHighestDepth());
            break;
      }
      this._maximumHeight = maximumHeight;
      this._nextScale = this._squishFactor = 1;
      this._onBoard = this._beenThrown = false;
      this._aimBasePosition = new flash.geom.Point(0, 0);
   }
   function updatePosition(newLocation)
   {
      this._dartContainer._x = newLocation.x;
      this._dartContainer._y = newLocation.y;
   }
   function set aimBasePosition(newPosition)
   {
      this._aimBasePosition = new flash.geom.Point(newPosition.x, newPosition.y);
   }
   function getDartLocation()
   {
      return new flash.geom.Point(this._dartContainer._x, this._dartContainer._y);
   }
   function setInitialSpeeds(targetLocation)
   {
      this._dartSpeedX = (targetLocation.x - this._dartContainer._x) * code.DartGame.GameObjects.Dart._DART_INITIAL_SPEED_X_SCALE;
      this._dartSpeedY = (targetLocation.y - this._dartContainer._y) * code.DartGame.GameObjects.Dart._DART_INITIAL_SPEED_Y_SCALE;
      this._dartSpeedZ = this._dartSpeedY * code.DartGame.GameObjects.Dart._DART_INITIAL_SPEED_Z_SCALE;
   }
   function resetRotation()
   {
      this._dartContainer._rotation = 0;
   }
   function prepareDartAnimation()
   {
      this._dartSpeedY += code.DartGame.GameObjects.Dart._GRAVITY;
      this._dartSpeedX *= code.DartGame.GameObjects.Dart._DART_IN_AIR_PERSPECTIVE_SCALE;
      this._dartSpeedY *= code.DartGame.GameObjects.Dart._DART_IN_AIR_PERSPECTIVE_SCALE;
      this._nextScale = this._dartContainer._yscale + this._dartSpeedZ;
   }
   function move()
   {
      this._dartContainer._x += 0.5 * this._dartSpeedX;
      this._dartContainer._y += this._dartSpeedY;
   }
   function scale()
   {
      this._squishFactor *= 1.0125;
      this._dartContainer._xscale = this._squishFactor * this._nextScale;
      this._dartContainer._yscale = this._nextScale;
   }
   function rotate(newPosition)
   {
      if(newPosition.y < this._aimBasePosition.y + 1)
      {
         newPosition.y = this._aimBasePosition.y + 1;
      }
      var _loc2_ = new flash.geom.Point(this._aimBasePosition.x - newPosition.x, this._aimBasePosition.y - newPosition.y);
      var _loc4_ = Math.atan2(_loc2_.y, _loc2_.x);
      this._radius = Math.sqrt(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y);
      var _loc3_ = undefined;
      if(this._radius < 20)
      {
         _loc3_ = this._radius / 20 * (180 * _loc4_ / 3.141592653589793 + 90);
      }
      else
      {
         _loc3_ = 180 * _loc4_ / 3.141592653589793 + 90;
      }
      if(_loc3_ > 45)
      {
         _loc3_ = 45;
      }
      else if(_loc3_ < -45)
      {
         _loc3_ = -45;
      }
      this._dartContainer._rotation = _loc3_;
   }
   function setNewScale(mouseLocationY, targetLocationY)
   {
      if(mouseLocationY < targetLocationY)
      {
         this._dartContainer._y = targetLocationY;
      }
      else
      {
         this._dartContainer._y = mouseLocationY;
      }
      this._dartContainer._xscale = this._dartContainer._yscale = 100 + this._radius / 3;
   }
   function markAsThrown()
   {
      this._beenThrown = true;
   }
   function get beenThrown()
   {
      return this._beenThrown;
   }
   function hitBoard()
   {
      this._onBoard = true;
   }
   function get onBoard()
   {
      return this._onBoard;
   }
   function shake(shrinkage)
   {
      this._dartContainer._yscale = (100 - shrinkage) / 100 * code.DartGame.GameObjects.Dart._DART_FINAL_SCALE;
   }
   function checkForHitBoard()
   {
      return this._nextScale < code.DartGame.GameObjects.Dart._DART_FINAL_SCALE;
   }
   function checkForHitFloor()
   {
      return this._dartContainer._y > this._maximumHeight;
   }
   function checkForHitCeiling()
   {
      return this._dartContainer._y + this._dartContainer._height < 0;
   }
   function setInitialScale()
   {
      this._squishFactor = 1;
      this._dartContainer._xscale = this._dartContainer._yscale = 100;
   }
   function setFinalScale()
   {
      this._dartContainer._yscale = code.DartGame.GameObjects.Dart._DART_FINAL_SCALE;
   }
   function show()
   {
      this._dartContainer._visible = true;
   }
   function hide()
   {
      this._dartContainer._visible = false;
   }
   function isVisible()
   {
      return this._dartContainer._visible;
   }
   function swapDepths(clipToSwap)
   {
      this._dartContainer.swapDepths(clipToSwap);
   }
}
