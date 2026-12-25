class Gauge
{
   var _background;
   var _container;
   var _currentValue;
   var _isIncreasing;
   var _isMoving;
   var _maximumValue;
   var _minimumValue;
   var _needle;
   var _needleHub;
   var _needleValue;
   var _targetLine;
   var _targetLineCounter;
   var _targetValue;
   static var _MINIMUM_ANGLE = 37;
   static var _MAXIMUM_ANGLE = 287;
   static var _TARGET_LINE_COUNTER_INCREMENT = 2 * Math.PI / 100;
   function Gauge(parentContainer, id, newMinimumValue, newMaximumValue)
   {
      this._minimumValue = newMinimumValue;
      this._maximumValue = newMaximumValue;
      this._currentValue = this._minimumValue;
      this._targetValue = this._maximumValue;
      this._isMoving = false;
      this._container = parentContainer.createEmptyMovieClip("gauge" + id + "MC",parentContainer.getNextHighestDepth());
      this._background = this._container.createEmptyMovieClip("gaugeBackground" + id + "MC",this._container.getNextHighestDepth());
      this._background.attachMovie("lib.gaugeBackground.png","gaugeBackgroundImage" + id + "MC",this._background.getNextHighestDepth());
      this._targetLine = this._container.createEmptyMovieClip("gaugeTargetLine" + id + "MC",this._container.getNextHighestDepth());
      this._targetLine._visible = false;
      this._targetLine._x = this._background._width / 2;
      this._targetLine._y = this._background._height / 2;
      this._needle = this._container.createEmptyMovieClip("gaugeNeedleTip" + id + "MC",this._container.getNextHighestDepth());
      this._needle.attachMovie("lib.gaugeNeedle.png","gaugeNeedleTipImage" + id + "MC",this._needle.getNextHighestDepth());
      this._needle._rotation = 0;
      this.updateNeedleLocation();
      this._needleHub = this._container.createEmptyMovieClip("gaugeNeedleHub" + id + "MC",this._container.getNextHighestDepth());
      this._needleHub.attachMovie("lib.gaugeNeedleHub.png","gaugeNeedleHub" + id + "MC",this._needleHub.getNextHighestDepth());
      this._needleHub._x = this._container._width / 2 - this._needleHub._width / 2;
      this._needleHub._y = this._container._height / 2 - this._needleHub._height / 2;
      this.setNeedle(this._currentValue);
      this._targetLine._alpha = 0;
      this._isIncreasing = true;
      this._targetLine.onEnterFrame = Delegate.create(this,this.pulseTargetLine);
   }
   function pulseTargetLine()
   {
      if(!this._targetLine._visible)
      {
         return undefined;
      }
      this._targetLineCounter += _TARGET_LINE_COUNTER_INCREMENT;
      if(this._targetLineCounter >= 2 * Math.PI)
      {
         this._targetLineCounter = 0;
      }
      this._targetLine._alpha = Math.abs(100 * Math.sin(this._targetLineCounter));
   }
   function showTargetLine()
   {
      this._targetLine._visible = true;
   }
   function hideTargetLine()
   {
      this._targetLine._visible = false;
   }
   function get isMoving()
   {
      return this._isMoving;
   }
   function set currentValue(newValue)
   {
      this._needleValue = this._currentValue;
      this._currentValue = newValue;
      if(this._currentValue >= this._needleValue)
      {
         this._isIncreasing = true;
      }
      else
      {
         this._isIncreasing = false;
      }
      if(this._currentValue < this._minimumValue)
      {
         this._currentValue = this._minimumValue;
      }
      else if(this._currentValue > this._maximumValue)
      {
         this._currentValue = this._maximumValue;
      }
      this._isMoving = true;
      this._needle.onEnterFrame = Delegate.create(this,this.updateNeedle);
   }
   function set targetValue(newValue)
   {
      this._targetValue = newValue;
      this.setLine(this._targetValue);
   }
   function resetGauge()
   {
      this._isMoving = false;
      delete this._needle.onEnterFrame;
      this._currentValue = this._minimumValue;
      this.setNeedle(this._currentValue);
   }
   function setLocation(newLocationX, newLocationY)
   {
      this._container._x = newLocationX;
      this._container._y = newLocationY;
   }
   function updateNeedle()
   {
      this.setNeedle(this._needleValue);
      if(this._isIncreasing)
      {
         if(this._needleValue >= this._currentValue)
         {
            this._isMoving = false;
            delete this._needle.onEnterFrame;
         }
         else
         {
            this._needleValue += 0.5;
         }
      }
      else if(this._needleValue <= this._currentValue)
      {
         this._isMoving = false;
         delete this._needle.onEnterFrame;
      }
      else
      {
         this._needleValue -= 0.5;
      }
   }
   function setNeedle(gaugeValue)
   {
      var _loc3_ = gaugeValue / (this._maximumValue - this._minimumValue) * _MAXIMUM_ANGLE + _MINIMUM_ANGLE;
      _loc3_ += 90;
      this._needle._rotation = _loc3_;
      this.updateNeedleLocation();
   }
   function updateNeedleLocation()
   {
      this._needle._x = this._background._width / 2 + Math.sin(this._needle._rotation * Math.PI / 180) * (8 / 2);
      this._needle._y = this._background._height / 2 - Math.cos(this._needle._rotation * Math.PI / 180) * (8 / 2);
   }
   function setLine(gaugeValue)
   {
      var _loc3_ = gaugeValue / (this._maximumValue - this._minimumValue) * _MAXIMUM_ANGLE + _MINIMUM_ANGLE;
      _loc3_ += 90;
      _loc3_ *= Math.PI / 180;
      this._targetLine.clear();
      this._targetLine.lineStyle(5,3381708,50,false,"normal","none");
      this._targetLine.moveTo(0,0);
      this._targetLine.lineTo(42 * Math.cos(_loc3_),42 * Math.sin(_loc3_));
   }
}
