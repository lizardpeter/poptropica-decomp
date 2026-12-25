class GhostDetector
{
   var _asset;
   var _container;
   var _hideTimer;
   var _total;
   var _x;
   var _y;
   var _clip = null;
   var _blinkerOn = false;
   var HIDE_TIME = 5000;
   var RANGE = 90;
   function GhostDetector(container, asset)
   {
      this._container = container;
      this._asset = asset;
   }
   function show()
   {
      _global.clearTimeout(this._hideTimer);
      if(this._clip != null)
      {
         caurina.transitions.Tweener.removeTweens(this._clip);
         caurina.transitions.Tweener.addTween(this._clip,{_alpha:100,time:0.5});
      }
      else
      {
         this.display();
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
   function activate(activate)
   {
      this._blinkerOn = activate;
      if(this._blinkerOn)
      {
         this._clip.blinker.gotoAndStop("on");
      }
      else
      {
         this._clip.blinker.gotoAndStop("off");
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
      _loc4_.loadClip(this._asset,this._clip);
   }
   function setup(clip)
   {
      this.x = this._x;
      this.y = this._y;
      this._clip.total._xscale = this._total * 100;
      this._clip._alpha = 0;
      caurina.transitions.Tweener.addTween(this._clip,{_alpha:100,time:0.5});
      if(this._blinkerOn)
      {
         this._clip.blinker.gotoAndStop("on");
      }
      this.wiggle();
   }
   function loadError(clip, error)
   {
      trace("ProgressBar load error :: " + error);
   }
   function wiggle()
   {
      var _loc2_;
      var _loc3_;
      if(this._clip.needle.art && this._blinkerOn)
      {
         _loc2_ = utils.Utils.getRandomNumber(-10,10);
         if(this._clip.needle.art._rotation != 0)
         {
            _loc2_ = 0;
         }
         _loc3_ = utils.Utils.getRandomNumber(0.1,0.4);
         caurina.transitions.Tweener.addTween(this._clip.needle.art,{transition:"linear",_rotation:_loc2_,time:_loc3_,onComplete:Delegate.create(this,this.wiggle)});
      }
   }
   function set total(total)
   {
      var _loc2_;
      if(total >= 0)
      {
         this._total = total;
         _loc2_ = this.RANGE * this._total - this.RANGE / 2;
         if(this._clip != null)
         {
            caurina.transitions.Tweener.addTween(this._clip.needle,{_rotation:_loc2_,time:0.2});
         }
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
}
