class ProgressBar
{
   var _asset;
   var _container;
   var _hideTimer;
   var _total;
   var _x;
   var _y;
   var _clip = null;
   var _autoHide = false;
   var HIDE_TIME = 5000;
   var _active = true;
   function ProgressBar(container, asset, autoHide)
   {
      this._container = container;
      this._asset = asset;
      this._autoHide = autoHide;
   }
   function destroy()
   {
      this._active = false;
      caurina.transitions.Tweener.removeTweens(this._clip);
      this._clip.removeMovieClip();
      _global.clearTimeout(this._hideTimer);
   }
   function show()
   {
      if(this._active)
      {
         if(this._clip != null)
         {
            caurina.transitions.Tweener.removeTweens(this._clip);
            caurina.transitions.Tweener.addTween(this._clip,{_alpha:100,time:0.5});
            if(this._autoHide)
            {
               _global.clearTimeout(this._hideTimer);
               this._hideTimer = _global.setTimeout(Delegate.create(this,this.hide),this.HIDE_TIME);
            }
         }
         else
         {
            this.display();
         }
      }
   }
   function hide()
   {
      if(this._clip != null)
      {
         caurina.transitions.Tweener.removeTweens(this._clip);
         caurina.transitions.Tweener.addTween(this._clip,{_alpha:0,time:0.5});
      }
   }
   function display()
   {
      var _loc4_ = new MovieClipLoader();
      var _loc2_ = new Object();
      var _loc3_ = this._container.getNextHighestDepth();
      _loc4_.addListener(_loc2_);
      _loc2_.onLoadInit = Delegate.create(this,this.setup);
      _loc2_.onLoadError = Delegate.create(this,this.loadError);
      this._clip = this._container.createEmptyMovieClip("ProgressBar" + _loc3_,_loc3_);
      trace("ProgressBar display :: " + this._clip);
      _loc4_.loadClip(this._asset,this._clip);
   }
   function setup(clip)
   {
      trace("ProgressBar loaded :: " + clip);
      this.x = this._x;
      this.y = this._y;
      this._clip.total._xscale = this._total * 100;
      this._clip._alpha = 0;
      caurina.transitions.Tweener.addTween(this._clip,{_alpha:100,time:0.5});
   }
   function loadError(clip, error)
   {
      trace("ProgressBar load error :: " + error);
   }
   function set total(total)
   {
      if(total >= 0)
      {
         this._total = total;
         if(this._clip != null)
         {
            caurina.transitions.Tweener.addTween(this._clip.total,{_xscale:this._total * 100,time:0.2});
         }
         this.show();
      }
   }
   function set x(x)
   {
      this._x = x;
      if(this._clip != null)
      {
         this._clip._x = x - this._clip._width * 0.5;
      }
   }
   function set y(y)
   {
      this._y = y;
      if(this._clip != null)
      {
         this._clip._y = y - this._clip._height * 0.5;
      }
   }
   function set active(active)
   {
      this._active = active;
   }
}
