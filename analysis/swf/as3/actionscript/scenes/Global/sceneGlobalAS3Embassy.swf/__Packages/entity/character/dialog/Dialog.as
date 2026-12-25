class entity.character.dialog.Dialog
{
   var _asset;
   var _clip;
   var _container;
   var _height;
   var _id;
   var _speakerID;
   var _text;
   var _width;
   var _x;
   var _y;
   var dispatchEvent;
   var _flipped = false;
   var _scale = 100;
   function Dialog(container, text, x, y, flipped, scale)
   {
      this._container = container;
      this._text = text;
      this._x = x;
      this._y = y;
      this._flipped = flipped;
      if(scale != undefined)
      {
         this._scale = scale;
      }
      this._asset = "externalAssets/say.swf";
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this._clip.removeMovieClip();
      this._container = this._clip = null;
   }
   function load()
   {
      var _loc4_ = new MovieClipLoader();
      var _loc2_ = new Object();
      var _loc3_ = this._container.getNextHighestDepth();
      this._clip = this._container.createEmptyMovieClip("dialog" + _loc3_,_loc3_);
      _loc2_.onLoadInit = Delegate.create(this,this.loaded);
      _loc4_.addListener(_loc2_);
      _loc4_.loadClip(this._asset,this._clip);
   }
   function setup()
   {
      var _loc2_ = 10;
      var _loc3_ = 130;
      this._clip._xscale = this._clip._yscale = this._scale;
      this._clip.label.text = this.text;
      this._clip.label.autoSize = "center";
      this._clip.back._x = this._clip.label._x + this._clip.label._width / 2;
      this._clip.back._y = this._clip.label._y + this._clip.label._height / 2;
      this._clip.back._width = this._clip.label._width + _loc2_ * 2;
      this._clip.back._height = this._clip.label._height + _loc2_ * 2;
      this._clip.line._y = this._clip.back._height + _loc2_;
      this._clip.line._x = this._clip.back._x - this._clip.back._width * 0.15;
      this._clip.line.lineScale = 100;
      if(this._flipped)
      {
         this._clip.line.lineScale = this._clip.line._xscale = -100;
         this._clip.line._x = this._clip.back._x + this._clip.back._width * 0.2;
         this._clip._x = this._x - _loc3_ * 0.5 - 30;
      }
      else
      {
         this._clip._x = this._x - _loc3_ * 0.5 - 30;
      }
      this._clip._y = this._y - this._clip.back._height - _loc2_;
      this._width = this._clip._width;
      this._height = this._clip._height;
      this.show();
   }
   function show()
   {
      com.greensock.TweenLite.to(this._clip.back,0.15,{ease:com.greensock.easing.Linear.easeNone,_xscale:this._clip.back._xscale,_yscale:this._clip.back._yscale,_alpha:100,onComplete:Delegate.create(this,this.ready)});
      com.greensock.TweenLite.to(this._clip.line,0.15,{ease:com.greensock.easing.Linear.easeNone,_xscale:this._clip.line.lineScale,_yscale:100,_alpha:100});
      com.greensock.TweenLite.to(this._clip.label,0.05,{ease:com.greensock.easing.Linear.easeNone,delay:0.1,_alpha:100});
      this._clip.back._alpha = 0;
      this._clip.back._xscale = this._clip.back._yscale = 0;
      this._clip.line._alpha = 0;
      this._clip.line._xscale = this._clip.line._yscale = 0;
      this._clip.label._alpha = 0;
   }
   function hide()
   {
      com.greensock.TweenLite.to(this._clip.back,0.15,{ease:com.greensock.easing.Linear.easeNone,_xscale:0,_yscale:0,_alpha:0,onComplete:Delegate.create(this,this.hidden)});
      com.greensock.TweenLite.to(this._clip.line,0.15,{ease:com.greensock.easing.Linear.easeNone,_xscale:0,_yscale:0,_alpha:0});
      com.greensock.TweenLite.to(this._clip.label,0.1,{ease:com.greensock.easing.Linear.easeNone,_alpha:0});
   }
   function loaded()
   {
      this.dispatchEvent({type:"Loaded",id:this._id});
      this.setup();
   }
   function ready()
   {
      this.dispatchEvent({type:"Ready",id:this._id});
   }
   function hidden()
   {
      this.dispatchEvent({type:"Hidden",id:this._id});
      this._clip.removeMovieClip();
   }
   function get asset()
   {
      return this._asset;
   }
   function set asset(asset)
   {
      this._asset = asset;
   }
   function get text()
   {
      return this._text;
   }
   function set text(text)
   {
      this._text = text;
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
   function get speakerID()
   {
      return this._speakerID;
   }
   function set speakerID(speakerID)
   {
      this._speakerID = speakerID;
   }
   function get x()
   {
      return this._x;
   }
   function set x(x)
   {
      this._x = x;
      this._clip._x = x;
   }
   function get y()
   {
      return this._y;
   }
   function set y(y)
   {
      this._y = y;
      this._clip._y = y;
   }
   function get clip()
   {
      return this._clip;
   }
   function set clip(clip)
   {
      this._clip = clip;
   }
   function get container()
   {
      return this._container;
   }
   function set scale(scale)
   {
      this._scale = scale;
   }
   function set flipped(flipped)
   {
      this._flipped = flipped;
   }
   function get scale()
   {
      return this._scale;
   }
   function get flipped()
   {
      return this._flipped;
   }
}
