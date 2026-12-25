class entity.MapEntity extends entity.Entity
{
   var _visible = false;
   var _clip = null;
   function MapEntity(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super();
      this._container = container;
      this.__set__x(x);
      this.__set__y(y);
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
   function display() /*: 5 */
   {
      var _loc2_ = this._container.getNextHighestDepth();
      this._clip = this._container.attachMovie(this._asset, this._asset + _loc2_, _loc2_, {_x: this.__get__x(), _y: this.__get__y()});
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
      return this._clip._x;
   }
   function get y()
   {
      return this._clip._y;
   }
   function set x(x)
   {
      super.__set__x(x);
      this._clip._x = x;
   }
   function set y(y)
   {
      super.__set__y(y);
      this._clip._y = y;
   }
}
