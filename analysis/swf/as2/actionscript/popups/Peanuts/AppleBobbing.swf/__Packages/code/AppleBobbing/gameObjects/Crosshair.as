class code.AppleBobbing.gameObjects.Crosshair
{
   var _ax1;
   var _ax2;
   var _ay1;
   var _ay2;
   var _basePoint;
   var _container;
   var _crosshair;
   var _damp;
   var _vx;
   var _vy;
   static var _LIBRARY_ID_CROSSHAIR = "Crosshair";
   static var _CROSSHAIR_SPEED = 4;
   static var _CROSSHAIR_VARIABILITY = 50;
   function Crosshair(parentContainer, crosshairID)
   {
      this._vx = 0;
      this._vy = 0;
      this._ax1 = 0;
      this._ay1 = 0;
      this._ax2 = 0;
      this._ay2 = 0;
      this._damp = 0.8;
      this._container = parentContainer.createEmptyMovieClip("crosshairContainerMC_" + crosshairID,parentContainer.getNextHighestDepth());
      this._crosshair = this._container.createEmptyMovieClip("crosshairHolderMC_" + crosshairID,this._container.getNextHighestDepth());
      this._crosshair.attachMovie(_LIBRARY_ID_CROSSHAIR,"crosshairMC_" + crosshairID,this._crosshair.getNextHighestDepth());
      this._basePoint = new flash.geom.Point(0,0);
      this._container._x = this._basePoint.x;
      this._container._y = this._basePoint.y;
      this._container.onEnterFrame = mx.utils.Delegate.create(this,this.move);
   }
   function getLocation()
   {
      return new flash.geom.Point(this._crosshair._x,this._crosshair._y);
   }
   function updateBasePosition(newPosition)
   {
      this._basePoint = newPosition;
   }
   function show()
   {
      this._container._visible = true;
   }
   function hide()
   {
      this._container._visible = false;
   }
   function isVisible()
   {
      return this._container._visible;
   }
   function move()
   {
      this._ax1 = (this._basePoint.x - this._crosshair._x) / 20;
      this._ay1 = (this._basePoint.y - this._crosshair._y) / 20;
      if(Math.random() < 0.1)
      {
         this._ax2 = Math.random() * 2 - 1;
         this._ay2 = Math.random() * 2 - 1;
      }
      this._vx += this._ax1 + this._ax2;
      this._vy += this._ay1 + this._ay2;
      this._vx *= this._damp;
      this._vy *= this._damp;
      this._crosshair._x += this._vx;
      this._crosshair._y += this._vy;
   }
}
