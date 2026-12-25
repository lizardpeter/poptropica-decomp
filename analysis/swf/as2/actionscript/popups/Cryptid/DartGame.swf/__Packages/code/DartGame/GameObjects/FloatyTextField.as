class code.DartGame.GameObjects.FloatyTextField
{
   var _currentFloatProgress;
   var _floatDistance;
   var _floatDistanceInterval;
   var _floatProgressInterval;
   var _floatSpeed;
   var _floatyTextFieldClip;
   var _floatyTextFieldContainer;
   var _frameRate;
   var _isFloating;
   static var _LIBRARY_ID_FLOATY_TEXT_FIELD = "FloatyTextField";
   function FloatyTextField(container, id, frameRate, floatDistance, floatSpeed)
   {
      this._floatyTextFieldContainer = container.createEmptyMovieClip("floatyTextFieldContainer_INSTANCE_" + id,container.getNextHighestDepth());
      this._floatyTextFieldContainer._visible = false;
      this._floatyTextFieldClip = this._floatyTextFieldContainer.attachMovie(_LIBRARY_ID_FLOATY_TEXT_FIELD,"floatyTextField_INSTANCE_" + id,this._floatyTextFieldContainer.getNextHighestDepth());
      this._frameRate = frameRate;
      this._floatDistance = floatDistance;
      this._floatSpeed = floatSpeed;
      this._isFloating = false;
   }
   function beginFloat(startLocation, value)
   {
      if(this._isFloating)
      {
         return undefined;
      }
      this._floatyTextFieldClip.valueTF.text = value.toString();
      this._floatyTextFieldContainer._x = startLocation.x;
      this._floatyTextFieldContainer._y = startLocation.y;
      this._floatyTextFieldContainer._alpha = 100;
      this._floatProgressInterval = 1.5707963267948966 / (this._floatSpeed * this._frameRate);
      this._floatDistanceInterval = this._floatDistance / (this._floatSpeed * this._frameRate);
      this._currentFloatProgress = 0;
      this._floatyTextFieldContainer._visible = true;
      this._isFloating = true;
      this._floatyTextFieldContainer.onEnterFrame = mx.utils.Delegate.create(this,this.animateFloat);
   }
   function animateFloat()
   {
      this._currentFloatProgress += this._floatProgressInterval;
      if(this._currentFloatProgress >= 1.5707963267948966)
      {
         this.stopFloat();
      }
      else
      {
         this._floatyTextFieldContainer._alpha = 100 * Math.cos(this._currentFloatProgress);
         this._floatyTextFieldContainer._y -= this._floatDistanceInterval;
      }
   }
   function stopFloat()
   {
      delete this._floatyTextFieldContainer.onEnterFrame;
      this._isFloating = false;
      this._floatyTextFieldContainer._visible = false;
   }
   function hide()
   {
      if(this._isFloating)
      {
         this.stopFloat();
      }
      else
      {
         this._floatyTextFieldContainer._visible = false;
      }
   }
}
