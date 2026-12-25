class entity.DisplayEntity extends entity.Entity
{
   var _clip = null;
   var _container = null;
   var _hit = null;
   function DisplayEntity()
   {
      super();
   }
   function destroy()
   {
      this._clip.removeMovieClip();
      this._clip = null;
   }
   function display(container) /*: 6 5 */
   {
      if(container == undefined)
      {
         container = this._container;
      }
      var _loc2_ = this._container.getNextHighestDepth();
      this._clip = this._container.attachMovie(this._asset, this._asset + _loc2_, _loc2_, {_x: this.__get__x(), _y: this.__get__y()});
      return this._clip;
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
      if(this._hit == null)
      {
         return this._clip;
      }
      else
      {
         return this._hit;
      }
   }
   function set hit(hit)
   {
      this._hit = hit;
   }
   function get asset()
   {
      return this._asset;
   }
   function set asset(asset)
   {
      this._asset = asset;
   }
   function get container()
   {
      return this._container;
   }
   function set container(container)
   {
      this._container = container;
   }
}
