class Hex
{
   var _background;
   var _endAngle;
   var _extraRotations;
   var _hub;
   var _hubType;
   var _isLocked;
   var _isRotating;
   var _isStartingHex;
   var _needsDepthIncrease;
   var _pipe;
   var _pipeCover;
   var _pipeStartRotation;
   var _tintedPipe;
   static var _LIBRARY_ID_HUB_TYPE_BLANK = "lib.hubBlank.png";
   static var _LIBRARY_ID_HUB_TYPE_UP_1 = "lib.hubUp1.png";
   static var _LIBRARY_ID_HUB_TYPE_UP_2 = "lib.hubUp2.png";
   static var _LIBRARY_ID_HUB_TYPE_DOWN_1 = "lib.hubDown1.png";
   static var _LIBRARY_ID_HUB_TYPE_DOWN_2 = "lib.hubDown2.png";
   static var _LIBRARY_ID_HEX_BACKGROUND = "lib.hex.png";
   static var _LIBRARY_ID_PIPE = "lib.pipe.png";
   static var _LIBRARY_ID_TINTED_PIPE = "lib.pipeTinted.png";
   static var HUB_TYPE_BLANK = 0;
   static var HUB_TYPE_UP_1 = 1;
   static var HUB_TYPE_UP_2 = 2;
   static var HUB_TYPE_DOWN_1 = 3;
   static var HUB_TYPE_DOWN_2 = 4;
   static var PIPE_MOVING = 0;
   static var PIPE_RIGHT = 1;
   static var PIPE_BOTTOM_RIGHT = 2;
   static var PIPE_BOTTOM_LEFT = 3;
   static var PIPE_LEFT = 4;
   static var PIPE_TOP_LEFT = 5;
   static var PIPE_TOP_RIGHT = 6;
   static var _PIPE_WIDTH = 22;
   static var _ROTATION_SPEED = 6;
   static var _FLOOD_SPEED = 20;
   function Hex(backgroundContainer, pipeContainer, tintedPipeContainer, pipeCoverCotainer, hubContainer, id, initialHubType)
   {
      this._background = backgroundContainer.createEmptyMovieClip("hexBackground" + id + "MC",backgroundContainer.getNextHighestDepth());
      this._background.attachMovie(_LIBRARY_ID_HEX_BACKGROUND,"hexBackground" + id + "AttachedMC",this._background.getNextHighestDepth());
      this._background._visible = false;
      this._pipe = pipeContainer.createEmptyMovieClip("hexPipe" + id + "MC",pipeContainer.getNextHighestDepth());
      this._pipe.attachMovie(_LIBRARY_ID_PIPE,"hexPipe" + id + "AttachedMC",this._pipe.getNextHighestDepth());
      this._pipe._rotation = 0;
      this._tintedPipe = tintedPipeContainer.createEmptyMovieClip("hexPipeTinted" + id + "MC",tintedPipeContainer.getNextHighestDepth());
      this._tintedPipe.attachMovie(_LIBRARY_ID_TINTED_PIPE,"hexPipeTinted" + id + "AttachedMC",this._tintedPipe.getNextHighestDepth());
      this._pipeCover = pipeCoverCotainer.createEmptyMovieClip("hexPipeCover" + id + "MC",pipeCoverCotainer.getNextHighestDepth());
      this._pipeCover.attachMovie(_LIBRARY_ID_PIPE,"hexPipeCover" + id + "AttachedMC",this._tintedPipe.getNextHighestDepth());
      this._pipeCover._xscale = 0;
      this._tintedPipe.setMask(this._pipeCover);
      this.updatePipeLocation();
      this._hub = hubContainer.createEmptyMovieClip("hexHub" + id + "MC",hubContainer.getNextHighestDepth());
      if(initialHubType != 0)
      {
         initialHubType = this.randomInteger(1,4);
      }
      var _loc9_;
      switch(initialHubType)
      {
         case HUB_TYPE_BLANK:
            this._hubType = HUB_TYPE_BLANK;
            _loc9_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_BLANK);
            break;
         case HUB_TYPE_UP_1:
            this._hubType = HUB_TYPE_UP_1;
            _loc9_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_UP_1);
            break;
         case HUB_TYPE_UP_2:
            this._hubType = HUB_TYPE_UP_2;
            _loc9_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_UP_2);
            break;
         case HUB_TYPE_DOWN_1:
            this._hubType = HUB_TYPE_DOWN_1;
            _loc9_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_DOWN_1);
            break;
         case HUB_TYPE_DOWN_2:
            this._hubType = HUB_TYPE_DOWN_2;
            _loc9_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_DOWN_2);
            break;
         default:
            _loc9_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_UP_1);
      }
      this._hub.attachBitmap(_loc9_,this._hub.getNextHighestDepth());
      this.updateHubLocation();
      var _temp_1 = this._hub;
      var _loc0_;
      this._pipe.onRollOver = _loc0_ = _root.useArrow;
      _temp_1.onRollOver = _loc0_;
      var _temp_2 = this._hub;
      this._pipe.onRelease = _loc0_ = Delegate.create(this,this.initRotation);
      _temp_2.onRelease = _loc0_;
      this._isStartingHex = _loc0_ = false;
      this._needsDepthIncrease = _loc0_;
      this._isLocked = _loc0_;
      this._isRotating = _loc0_;
      this._extraRotations = _loc0_ = 0;
      this._pipeStartRotation = _loc0_;
   }
   function set isStartingHex(newValue)
   {
      this._isStartingHex = newValue;
   }
   function get isStartingHex()
   {
      return this._isStartingHex;
   }
   function get needsDepthIncrease()
   {
      if(this._needsDepthIncrease)
      {
         this._needsDepthIncrease = false;
         return true;
      }
      return false;
   }
   function getPipeDepth()
   {
      return this._pipe.getDepth();
   }
   function swapPipeDepths(otherMC)
   {
      this._pipe.swapDepths(otherMC);
   }
   function lock()
   {
      this._isLocked = true;
   }
   function unlock()
   {
      this._isLocked = false;
   }
   function get isLocked()
   {
      return this._isLocked;
   }
   function get isRotating()
   {
      return this._isRotating;
   }
   function set extraRotations(numberOfExtraRotations)
   {
      this._extraRotations = numberOfExtraRotations;
   }
   function setLocation(newLocationX, newLocationY)
   {
      this._background._x = newLocationX;
      this._background._y = newLocationY;
      this.updatePipeLocation();
      this.updateHubLocation();
   }
   function initRotation()
   {
      if(this._isLocked || this._isRotating)
      {
         return undefined;
      }
      this._endAngle = this._pipe._rotation + (1 + this._extraRotations) * 60;
      if(this._endAngle > 180)
      {
         this._endAngle -= 360;
      }
      this._isRotating = this._needsDepthIncrease = true;
      this._pipe.onEnterFrame = Delegate.create(this,this.rotatePipe);
   }
   function rotatePipe()
   {
      this._pipe._rotation += _ROTATION_SPEED;
      this.updatePipeLocation();
      if(this._pipe._rotation == this._endAngle)
      {
         this._isRotating = false;
         delete this._pipe.onEnterFrame;
      }
   }
   function initFloodPipe()
   {
      this._pipeCover.onEnterFrame = Delegate.create(this,this.floodPipe);
   }
   function floodPipe()
   {
      this._pipeCover._xscale += _FLOOD_SPEED;
      if(this._pipeCover._xscale >= 100)
      {
         delete this._pipeCover.onEnterFrame;
      }
   }
   function getPipePosition()
   {
      switch(this._pipe._rotation)
      {
         case 0:
            return PIPE_RIGHT;
         case 60:
            return PIPE_BOTTOM_RIGHT;
         case 120:
            return PIPE_BOTTOM_LEFT;
         case 180:
            return PIPE_LEFT;
         case -120:
            return PIPE_TOP_LEFT;
         case -60:
            return PIPE_TOP_RIGHT;
         default:
            return PIPE_MOVING;
      }
   }
   function setPipePosition(newPosition)
   {
      switch(newPosition)
      {
         case PIPE_RIGHT:
            this._pipeStartRotation = 0;
            break;
         case PIPE_BOTTOM_RIGHT:
            this._pipeStartRotation = 60;
            break;
         case PIPE_BOTTOM_LEFT:
            this._pipeStartRotation = 120;
            break;
         case PIPE_LEFT:
            this._pipeStartRotation = 180;
            break;
         case PIPE_TOP_LEFT:
            this._pipeStartRotation = -120;
            break;
         case PIPE_TOP_RIGHT:
            this._pipeStartRotation = -60;
      }
      this.updatePipeLocation();
   }
   function updatePipeLocation()
   {
      this._pipe._x = this._background._x + this._background._width / 2 + Math.sin(this._pipe._rotation * Math.PI / 180) * (_PIPE_WIDTH / 2);
      this._pipe._y = this._background._y + this._background._height / 2 - Math.cos(this._pipe._rotation * Math.PI / 180) * (_PIPE_WIDTH / 2);
      this._tintedPipe._rotation = this._pipeCover._rotation = this._pipe._rotation;
      this._tintedPipe._x = this._pipeCover._x = this._pipe._x;
      this._tintedPipe._y = this._pipeCover._y = this._pipe._y;
   }
   function updateHubLocation()
   {
      this._hub._x = this._background._x + this._background._width / 2 - this._hub._width / 2;
      this._hub._y = this._background._y + this._background._height / 2 - this._hub._height / 2;
   }
   function processValue(currentValue)
   {
      switch(this._hubType)
      {
         case HUB_TYPE_UP_1:
            return currentValue + 1;
         case HUB_TYPE_UP_2:
            return currentValue + 2;
         case HUB_TYPE_DOWN_1:
            return currentValue - 1;
         case HUB_TYPE_DOWN_2:
            return currentValue - 2;
         default:
            return currentValue;
      }
   }
   function clearPipe()
   {
      delete this._pipeCover.onEnterFrame;
      this._pipeCover._xscale = 0;
   }
   function resetHex()
   {
      this.clearPipe();
      delete this._pipe.onEnterFrame;
      this._pipe._rotation = this._pipeStartRotation;
      this.updatePipeLocation();
      this._isRotating = this._isLocked = false;
      this._extraRotations = 0;
   }
   function regenHex(newHubType)
   {
      if(this._hubType == HUB_TYPE_BLANK)
      {
         return undefined;
      }
      if(undefined == newHubType)
      {
         newHubType = this.randomInteger(1,4);
      }
      var _loc3_;
      switch(newHubType)
      {
         case HUB_TYPE_BLANK:
            this._hubType = HUB_TYPE_BLANK;
            _loc3_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_BLANK);
            break;
         case HUB_TYPE_UP_1:
            this._hubType = HUB_TYPE_UP_1;
            _loc3_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_UP_1);
            break;
         case HUB_TYPE_UP_2:
            this._hubType = HUB_TYPE_UP_2;
            _loc3_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_UP_2);
            break;
         case HUB_TYPE_DOWN_1:
            this._hubType = HUB_TYPE_DOWN_1;
            _loc3_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_DOWN_1);
            break;
         case HUB_TYPE_DOWN_2:
            this._hubType = HUB_TYPE_DOWN_2;
            _loc3_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_DOWN_2);
            break;
         default:
            _loc3_ = flash.display.BitmapData.loadBitmap(_LIBRARY_ID_HUB_TYPE_UP_1);
      }
      this._hub.attachBitmap(_loc3_,this._hub.getNextHighestDepth());
      this.resetHex();
   }
   function drawCircle(targetMovieClip, radius, bgColor)
   {
      var _loc5_ = radius * (Math.SQRT2 - 1);
      var _loc6_ = radius * Math.SQRT2 / 2;
      targetMovieClip.lineStyle(1,0,100);
      targetMovieClip.moveTo(radius,0);
      targetMovieClip.beginFill(bgColor,100);
      targetMovieClip.curveTo(radius,_loc5_,_loc6_,_loc6_);
      targetMovieClip.curveTo(_loc5_,radius,0,radius);
      targetMovieClip.curveTo(- _loc5_,radius,- _loc6_,_loc6_);
      targetMovieClip.curveTo(- radius,_loc5_,- radius,0);
      targetMovieClip.curveTo(- radius,- _loc5_,- _loc6_,- _loc6_);
      targetMovieClip.curveTo(- _loc5_,- radius,0,- radius);
      targetMovieClip.curveTo(_loc5_,- radius,_loc6_,- _loc6_);
      targetMovieClip.curveTo(radius,- _loc5_,radius,0);
      targetMovieClip.endFill();
      targetMovieClip._x += radius;
      targetMovieClip._y += radius;
   }
   function randomInteger(lowNumber, highNumber)
   {
      return Math.floor(Math.random() * (1 + highNumber - lowNumber)) + lowNumber;
   }
}
