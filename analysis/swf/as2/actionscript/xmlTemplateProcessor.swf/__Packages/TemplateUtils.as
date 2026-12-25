class TemplateUtils
{
   var mFloatingLabel;
   var mFloatingLabelText;
   var mLabelLoader;
   var mScope;
   var mFadeOutFloatingLabel = true;
   var LABEL_ASSET_PATH = "creatorClips//sharedAssets//popupLabel.swf";
   function TemplateUtils(scope)
   {
      this.mScope = scope;
   }
   function createFloatingLabel(label, asset, container)
   {
      if(container == undefined)
      {
         container = this.mScope;
      }
      this.mFloatingLabelText = label;
      this.mFloatingLabel = container.createEmptyMovieClip("floatingLabel",container.getNextHighestDepth());
      var _loc2_ = new Object();
      _loc2_.onLoadInit = Delegate.create(this,this.labelLoaded);
      _loc2_.onLoadError = Delegate.create(this,this.labelLoadError);
      this.mLabelLoader = new MovieClipLoader();
      this.mLabelLoader.addListener(_loc2_);
      this.mLabelLoader.loadClip(this.LABEL_ASSET_PATH,this.mFloatingLabel);
      return this.mFloatingLabel;
   }
   function setFloatingLabel(label)
   {
      this.mFloatingLabel.clip.label.text = label;
      var _loc3_ = this.mFloatingLabel.clip.label.textWidth + 20;
      var _loc2_ = this.mFloatingLabel.clip.label.textHeight + 20;
      var _loc5_ = 0.5 * (_loc3_ - this.mFloatingLabel.clip.label.textWidth);
      var _loc4_ = 0.35 * (_loc2_ - this.mFloatingLabel.clip.label.textHeight);
      if(this.mFloatingLabel._alpha > 20)
      {
         this.mFloatingLabel.clip.label._alpha = 0;
         caurina.transitions.Tweener.addTween(this.mFloatingLabel.clip.bg,{_width:_loc3_,_height:_loc2_,time:0.15,transition:"linear"});
         caurina.transitions.Tweener.addTween(this.mFloatingLabel.clip.label,{_x:_loc5_,_y:_loc4_,_alpha:100,time:0.3,transition:"linear"});
      }
      else
      {
         this.mFloatingLabel.clip.label._x = _loc5_;
         this.mFloatingLabel.clip.label._y = _loc4_;
         this.mFloatingLabel.clip.bg._width = _loc3_;
         this.mFloatingLabel.clip.bg._height = _loc2_;
      }
   }
   function removeFloatingLabel()
   {
      this.mFloatingLabel.removeMovieClip();
   }
   function updateFloatingLabel(x, y)
   {
      if(this.mFadeOutFloatingLabel && this.mFloatingLabel._alpha > 0)
      {
         this.mFloatingLabel._alpha -= 20;
      }
      else if(!this.mFadeOutFloatingLabel && this.mFloatingLabel._alpha < 100)
      {
         this.mFloatingLabel._alpha += 20;
      }
      var _loc2_ = x - this.mFloatingLabel._x;
      var _loc3_ = y - this.mFloatingLabel._y;
      this.mFloatingLabel._x += _loc2_ / 4.5;
      this.mFloatingLabel._y += _loc3_ / 4.5;
   }
   function fadeInFloatingLabel()
   {
      this.mFadeOutFloatingLabel = false;
   }
   function fadeOutFloatingLabel()
   {
      this.mFadeOutFloatingLabel = true;
   }
   function labelLoaded(clip)
   {
      this.mFloatingLabel.clip.label.text = this.mFloatingLabelText;
      this.mFloatingLabel.clip.label.autoSize = "left";
      this.mFloatingLabel.clip.bg._width = this.mFloatingLabel.clip.label.textWidth + 20;
      this.mFloatingLabel.clip.bg._height = this.mFloatingLabel.clip.label.textHeight + 20;
      this.mFloatingLabel.clip.label._x = 0.5 * (this.mFloatingLabel.clip.bg._width - this.mFloatingLabel.clip.label.textWidth);
      this.mFloatingLabel.clip.label._y = 0.5 * (this.mFloatingLabel.clip.bg._height - this.mFloatingLabel.clip.label.textHeight);
      this.mFloatingLabel.clip._x -= this.mFloatingLabel.clip.bg._width * 0.5;
      this.mFloatingLabel.clip._y -= this.mFloatingLabel.clip.bg._height * 1.15;
      this.mFloatingLabel._alpha = 0;
   }
   function labelLoadError(clip)
   {
      trace("TemplateUtils :: labelLoadError");
   }
}
