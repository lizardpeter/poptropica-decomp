class WheelShadow
{
   var _container;
   var _shadow;
   static var _WHEEL_OFFSET_X = -7.5;
   static var _WHEEL_OFFSET_Y = 7.5;
   function WheelShadow(parentContainer, id)
   {
      this._container = parentContainer.createEmptyMovieClip("wheelShadowContainer" + id + "MC",parentContainer.getNextHighestDepth());
      this._shadow = this._container.createEmptyMovieClip("wheelShadow" + id + "MC",this._container.getNextHighestDepth());
      this._shadow.attachMovie("lib.wheelShadow.png","wheelShadowImage" + id + "MC",this._shadow.getNextHighestDepth());
      this._shadow._x = - this._shadow._width / 2;
      this._shadow._y = - this._shadow._height / 2;
   }
   function updateWheelLocation(newLocation)
   {
      this._container._x = newLocation.x + _WHEEL_OFFSET_X;
      this._container._y = newLocation.y + _WHEEL_OFFSET_Y;
   }
   function updateWheelRotation(newRotation)
   {
      this._container._rotation = newRotation;
   }
}
