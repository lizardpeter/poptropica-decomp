class entity.MapEntity extends entity.DisplayEntity
{
   var _height;
   var _mapId;
   var _type;
   var _width;
   var _visible = false;
   var _active = true;
   function MapEntity(container, x, y, asset)
   {
      super();
      super.container = container;
      super.x = x;
      super.y = y;
      super.asset = asset;
   }
   function destroy()
   {
      super.destroy();
      this.hide();
   }
   function hide()
   {
      this._clip.removeMovieClip();
      this._clip = null;
      this._visible = false;
   }
   function display(container)
   {
      this._visible = true;
      return super.display(container);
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
   function get active()
   {
      return this._active;
   }
   function set active(active)
   {
      this._active = active;
   }
   function get type()
   {
      return this._type;
   }
   function set type(type)
   {
      this._type = type;
   }
}
