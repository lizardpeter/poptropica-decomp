class ui.FloatingLabel
{
   var _asset;
   var _container;
   var _label;
   var _clip = null;
   var _fadeOut = true;
   var _loaded = false;
   var _x = 0;
   var _y = 0;
   function FloatingLabel(container, asset)
   {
      this._container = container;
      this._asset = asset;
   }
   function set label(label)
   {
      this._label = label;
      var _loc3_;
      var _loc2_;
      var _loc5_;
      var _loc4_;
      if(this._loaded)
      {
         this._clip.clip.label.text = label;
         _loc3_ = this._clip.clip.label.textWidth + 20;
         _loc2_ = this._clip.clip.label.textHeight + 20;
         _loc5_ = 0.5 * (_loc3_ - this._clip.clip.label.textWidth) + 10;
         _loc4_ = 0.35 * (_loc2_ - this._clip.clip.label.textHeight);
         if(this._clip._alpha > 20)
         {
            this._clip.clip.label._alpha = 0;
            caurina.transitions.Tweener.addTween(this._clip.clip.bg,{_width:_loc3_,_height:_loc2_,time:0.15,transition:"linear"});
            caurina.transitions.Tweener.addTween(this._clip.clip.label,{_x:_loc5_,_y:_loc4_,_alpha:100,time:0.3,transition:"linear"});
         }
         else
         {
            this._clip.clip.bg._width = _loc3_;
            this._clip.clip.bg._height = _loc2_;
            this._clip.clip.label._x = _loc5_;
            this._clip.clip.label._y = _loc4_;
         }
      }
   }
   function remove()
   {
      this._clip.removeMovieClip();
   }
   function update(x, y)
   {
      this._x = x;
      this._y = y;
      var _loc2_;
      var _loc3_;
      if(this._clip != null && this._loaded)
      {
         if(this._fadeOut && this._clip._alpha > 0)
         {
            this._clip._alpha -= 20;
         }
         else if(!this._fadeOut && this._clip._alpha < 100)
         {
            this._clip._alpha += 20;
         }
         _loc2_ = x - this._clip._x;
         _loc3_ = y - this._clip._y;
         this._clip._x += _loc2_ / 4.5;
         this._clip._y += _loc3_ / 4.5;
      }
   }
   function show(label)
   {
      if(label)
      {
         this.label = label;
      }
      if(this._clip == null)
      {
         this.create();
      }
      this._fadeOut = false;
   }
   function hide()
   {
      if(this._clip == null)
      {
         this.create();
      }
      this._fadeOut = true;
   }
   function create()
   {
      this._clip = this._container.createEmptyMovieClip("floatingLabel",this._container.getNextHighestDepth());
      var _loc2_ = new Object();
      _loc2_.onLoadInit = Delegate.create(this,this.labelLoaded);
      _loc2_.onLoadError = Delegate.create(this,this.labelLoadError);
      var _loc3_ = new MovieClipLoader();
      _loc3_.addListener(_loc2_);
      _loc3_.loadClip(this._asset,this._clip);
      return this._clip;
   }
   function labelLoaded(clip)
   {
      this._clip._x = this._x;
      this._clip._y = this._y;
      this._clip.clip.label.text = this._label;
      this._clip.clip.label.autoSize = "left";
      this._clip.clip.bg._width = this._clip.clip.label.textWidth + 20;
      this._clip.clip.bg._height = this._clip.clip.label.textHeight + 20;
      this._clip.clip.label._x = 0.5 * (this._clip.clip.bg._width - this._clip.clip.label.textWidth);
      this._clip.clip.label._y = 0.5 * (this._clip.clip.bg._height - this._clip.clip.label.textHeight);
      this._clip.clip._x -= this._clip.clip.bg._width * 0.5;
      this._clip.clip._y -= this._clip.clip.bg._height * 1.15;
      this._clip._alpha = 0;
      this._loaded = true;
   }
   function labelLoadError(clip)
   {
   }
}
