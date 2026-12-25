class entity.MapEntity extends entity.Entity
{
   var _asset;
   var _container;
   var _height;
   var _hit;
   var _mapId;
   var _width;
   var _x;
   var _y;
   var _visible = false;
   var _clip = null;
   function MapEntity(container, x, y, asset)
   {
      super(x,y);
      this._container = container;
      this._asset = asset;
   }
   function destroy()
   {
      this.hide();
   }
   function hide()
   {
      this._clip.removeMovieClip();
      this._clip = null;
      this._visible = false;
   }
   function display()
   {
      var _loc2_ = this._container.getNextHighestDepth();
      this._clip = this._container.attachMovie(this._asset,this._asset + _loc2_,_loc2_,{_x:this.x,_y:this.y});
      this._visible = true;
      return this._clip;
   }
   function inRangeOfPosition(x, y, xRange, yRange)
   {
      return true;
   }
   function get mapId()
   {
      return this._mapId;
   }
   function set mapId(mapId)
   {
      this._mapId = mapId;
   }
   function get visible()
   {
      return this._visible;
   }
   function get clip()
   {
      return this._clip;
   }
   function set clip(clip)
   {
      this._clip = clip;
   }
   function get hit()
   {
      return this._hit;
   }
   function set hit(hit)
   {
      this._hit = hit;
   }
   function get width()
   {
      return this._width;
   }
   function set width(width)
   {
      this._width = width;
   }
   function get height()
   {
      return this._height;
   }
   function set height(height)
   {
      this._height = height;
   }
   function get x()
   {
      if(this._clip)
      {
         this._x = this._clip._x;
      }
      return this._x;
   }
   function get y()
   {
      if(this._clip)
      {
         this._y = this._clip._y;
      }
      return this._y;
   }
   function set x(x)
   {
      this._x = x;
      if(this._clip)
      {
         this._clip._x = x;
      }
   }
   function set y(y)
   {
      this._y = y;
      if(this._clip)
      {
         this._clip._y = y;
      }
   }
}
