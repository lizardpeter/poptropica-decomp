class Wheel
{
   var _background;
   var _clickableRadius;
   var _container;
   var _currentAcceleration;
   var _currentAngle;
   var _currentAngularMomentum;
   var _isSpeedingUp;
   var _newRotationAmount;
   var _offsetRotationAngle;
   var _previousAngle;
   var _previousRotation;
   var _rotatableContainer;
   var _rotationHistory;
   var _startPositionX;
   var _startPositionY;
   var _startWheel;
   var _stopPositionX;
   var _stopPositionY;
   var _turnArrow;
   var _turnArrowCounter;
   var _wheelActive;
   var _wheelMarker;
   var _wheelMovieClip;
   static var _LIBRARY_ID_WHEEL = "lib.wheel.png";
   static var _DRAG_FACTOR = 0.8;
   static var _ANGULAR_MOMENTUM_INCREMENT = 1.2;
   static var _MIN_ACTIVE_ANGULAR_MOMENTUM = 0.4;
   static var _MAX_ANGULAR_MOMENTUM = 20;
   static var _HIDE_ARROW_ANGULAR_MOMENTUM = 3;
   static var _MAX_ROTATION_ANGLE = 20;
   static var _TURN_ARROW_COUNTER_INCREMENT = 2 * Math.PI / 80;
   function Wheel(parentContainer, id, newClickableRadius, startingPositionX, startingPositionY)
   {
      if(undefined == startingPositionX)
      {
         startingPositionX = 0;
      }
      if(undefined == startingPositionY)
      {
         startingPositionY = 0;
      }
      this._clickableRadius = newClickableRadius;
      this._container = parentContainer.createEmptyMovieClip("wheelContainer" + id + "MC",parentContainer.getNextHighestDepth());
      this._background = this._container.createEmptyMovieClip("wheelBackground" + id + "MC",this._container.getNextHighestDepth());
      var _loc7_ = this._clickableRadius * (Math.SQRT2 - 1);
      var _loc8_ = this._clickableRadius * Math.SQRT2 / 2;
      this._background.lineStyle(3,0,0);
      this._background.moveTo(this._clickableRadius,0);
      this._background.beginFill(0,0);
      this._background.curveTo(this._clickableRadius,_loc7_,_loc8_,_loc8_);
      this._background.curveTo(_loc7_,this._clickableRadius,0,this._clickableRadius);
      this._background.curveTo(- _loc7_,this._clickableRadius,- _loc8_,_loc8_);
      this._background.curveTo(- this._clickableRadius,_loc7_,- this._clickableRadius,0);
      this._background.curveTo(- this._clickableRadius,- _loc7_,- _loc8_,- _loc8_);
      this._background.curveTo(- _loc7_,- this._clickableRadius,0,- this._clickableRadius);
      this._background.curveTo(_loc7_,- this._clickableRadius,_loc8_,- _loc8_);
      this._background.curveTo(this._clickableRadius,- _loc7_,this._clickableRadius,0);
      this._background.endFill();
      this._background._visible = true;
      this._rotatableContainer = this._container.createEmptyMovieClip("wheelRotatableContainer" + id + "MC",this._container.getNextHighestDepth());
      this._turnArrow = this._container.createEmptyMovieClip("wheelTurnArrowHolder" + id + "MC",this._container.getNextHighestDepth());
      this._turnArrow.attachMovie("lib.TurnArrow.png","wheelTurnAroow" + id + "MC",this._turnArrow.getNextHighestDepth());
      this._wheelMovieClip = this._rotatableContainer.createEmptyMovieClip("wheelHolder" + id + "MC",this._rotatableContainer.getNextHighestDepth());
      this._wheelMovieClip.attachMovie(_LIBRARY_ID_WHEEL,"wheel" + id + "MC",this._container.getNextHighestDepth());
      this._turnArrow._xscale = this._turnArrow._yscale = 75;
      this._turnArrow._alpha = 100;
      this._turnArrow._x = (- this._turnArrow._width) / 2 - 2;
      this._turnArrow._y = (- this._turnArrow._height) / 2;
      this._wheelMovieClip._x = - this._wheelMovieClip._width / 2;
      this._wheelMovieClip._y = - this._wheelMovieClip._height / 2;
      this._container._x = startingPositionX;
      this._container._y = startingPositionY;
      this._previousAngle = this._currentAngle = Math.atan(this._wheelMovieClip._height / this._wheelMovieClip._width) * 180 / Math.PI;
      this._currentAngularMomentum = 0;
      this._container.onRollOver = _root.useArrow;
      this._container.onPress = Delegate.create(this,this.enableWheel);
      this._container.onRelease = this._container.onDragOut = Delegate.create(this,this.disableWheel);
      this._container.onEnterFrame = Delegate.create(this,this.updateWheel);
      this._wheelMarker = this._rotatableContainer.createEmptyMovieClip("wheelMarker" + id + "MC",this._rotatableContainer.getNextHighestDepth());
      this._wheelMarker.lineStyle(3,16711680,100);
      this._wheelMarker.moveTo(0,0);
      this._wheelMarker.lineTo(0,this._clickableRadius);
      this._wheelMarker._visible = false;
      this._currentAcceleration = 0;
      this._rotationHistory = new Array();
      this._wheelActive = true;
      this._startWheel = false;
      this._isSpeedingUp = false;
      this._turnArrow._alpha = 0;
      this._turnArrow.onEnterFrame = Delegate.create(this,this.pulseTurnArrow);
   }
   function pulseTurnArrow()
   {
      this._turnArrowCounter += _TURN_ARROW_COUNTER_INCREMENT;
      if(this._turnArrowCounter >= 2 * Math.PI)
      {
         this._turnArrowCounter = 0;
      }
      this._turnArrow._alpha = Math.abs(100 * Math.sin(this._turnArrowCounter));
   }
   function enableWheel()
   {
      if(!this._wheelActive)
      {
         return undefined;
      }
      this._startWheel = this._isSpeedingUp = true;
      this._turnArrow._visible = false;
      delete this._turnArrow.onEnterFrame;
      this._startPositionX = this._container._xmouse;
      this._startPositionY = this._container._ymouse;
      this._offsetRotationAngle = this._rotatableContainer._rotation;
      this._previousRotation = 0;
      this._currentAcceleration = 0;
      this._newRotationAmount = 1;
   }
   function get startWheel()
   {
      if(this._startWheel)
      {
         this._startWheel = false;
         return true;
      }
      return false;
   }
   function clearStartWheel()
   {
      this._startWheel = false;
   }
   function disableWheel()
   {
      delete this._container.onMouseMove;
      this._offsetRotationAngle = this._rotatableContainer._rotation;
   }
   function updateWheel()
   {
      var _loc2_;
      if(this._isSpeedingUp)
      {
         this.accelerateRotation();
         this._newRotationAmount += this._newRotationAmount * this._currentAcceleration;
         if(this._newRotationAmount > _MAX_ROTATION_ANGLE)
         {
            this._newRotationAmount = _MAX_ROTATION_ANGLE;
         }
         this._previousRotation = this._newRotationAmount;
         _loc2_ = this._newRotationAmount * this._currentAcceleration + this._offsetRotationAngle;
         if(_global.isNaN(this._newRotationAmount * this._currentAcceleration))
         {
            this._rotationHistory.push(0);
         }
         this._rotationHistory.push(this._newRotationAmount * this._currentAcceleration);
         this._rotatableContainer._rotation = _loc2_;
      }
      else
      {
         this.decelerateRotation();
         this._newRotationAmount = this._previousRotation * this._currentAcceleration;
         this._previousRotation = this._newRotationAmount;
         if(_global.isNaN(this._newRotationAmount))
         {
            this._newRotationAmount = 0;
         }
         this._rotationHistory.push(this._newRotationAmount);
         _loc2_ = this._newRotationAmount + this._offsetRotationAngle;
         this._rotatableContainer._rotation = _loc2_;
      }
      if(this._rotationHistory.length > 1)
      {
         this._rotationHistory.splice(0,1);
      }
      this._offsetRotationAngle = this._rotatableContainer._rotation;
      this._startPositionX = this._stopPositionX;
      this._startPositionY = this._stopPositionY;
   }
   function accelerateRotation()
   {
      if(0 == this._currentAcceleration)
      {
         this._currentAcceleration = 0.3;
         return undefined;
      }
      this._currentAcceleration = 1.01 * this._currentAcceleration;
      if(this._currentAcceleration > 1)
      {
         this._currentAcceleration = 1;
      }
   }
   function decelerateRotation()
   {
      this._currentAcceleration *= 0.992;
   }
   function stopWheel()
   {
      this._isSpeedingUp = false;
   }
   function getDistanceBetween(x1, y1, x2, y2)
   {
      return Math.sqrt(Math.pow(x2 - x1,2) + Math.pow(y2 - y1,2));
   }
   function getDistanceToRadius()
   {
      return Math.sqrt(Math.pow(this._container._xmouse,2) + Math.pow(this._container._ymouse,2));
   }
   function getSpeed()
   {
      if(this._rotationHistory.length == 0)
      {
         return 0;
      }
      var _loc2_ = 0;
      var _loc3_ = 0;
      while(_loc3_ < this._rotationHistory.length)
      {
         _loc2_ += this._rotationHistory[_loc3_];
         _loc3_ = _loc3_ + 1;
      }
      var _loc4_ = _loc2_ / this._rotationHistory.length;
      return _loc4_;
   }
   function getWheelLocation()
   {
      return new flash.geom.Point(this._container._x,this._container._y);
   }
   function getWheelRotation()
   {
      return this._rotatableContainer._rotation;
   }
}
