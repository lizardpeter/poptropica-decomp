class entity.DisplayEntity extends entity.Entity
{
   var _asset;
   var _loader;
   var _loaderListener;
   var _x;
   var _y;
   var _clip = null;
   var _container = null;
   var _hit = null;
   var _loaded = true;
   function DisplayEntity()
   {
      super();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this._clip.removeMovieClip();
      this._clip = null;
   }
   function display(container)
   {
      if(container == undefined)
      {
         container = this._container;
      }
      var _loc2_ = this._container.getNextHighestDepth();
      this._clip = this._container.attachMovie(this._asset,"entity" + _loc2_,_loc2_,{_x:this.x,_y:this.y});
      return this._clip;
   }
   function load(container)
   {
      this._loaded = false;
      if(container == undefined)
      {
         container = this._container;
      }
      var _loc2_ = container.getNextHighestDepth();
      this._clip = container.createEmptyMovieClip("entity" + _loc2_,_loc2_);
      this._clip._x = this.x;
      this._clip._y = this.y;
      this._loader = new MovieClipLoader();
      this._loaderListener = new Object();
      this._loaderListener.onLoadInit = Delegate.create(this,this.loadComplete);
      this._loaderListener.onLoadError = Delegate.create(this,this.loadError);
      this._loader.addListener(this._loaderListener);
      this._loader.loadClip(this._asset,this._clip);
      return this._clip;
   }
   function loadComplete(clip)
   {
   }
   function loadError(clip, error)
   {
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
         this._clip._x = this._x;
      }
   }
   function set y(y)
   {
      this._y = y;
      if(this._clip)
      {
         this._clip._y = this._y;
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
      return this._hit;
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
