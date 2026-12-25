class Scroller extends MovieClip
{
   function Scroller()
   {
      super();
      mx.events.EventDispatcher.initialize(this);
   }
   function init(sc, vectorClip, w, h) /*: 6 3 2 5 4 */
   {
      this.clips = [];
      this.initClips(vectorClip, w, h);
      this.initObjects(sc);
   }
   function getObjects()
   {
      var _loc3_ = this.clips[0].objects;
      for(var _loc2_ = 1; _loc2_ < this.clips.length; _loc2_++)
      {
         _loc3_ = _loc3_.concat(this.clips[_loc2_].objects);
      }
      return _loc3_;
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc3_ = this.clips[0];
      if(_loc3_._x + _loc3_._width < -_root.camera._x)
      {
         this.moveFront();
      }
      else if(_loc3_._x > -_root.camera._x)
      {
         this.moveBack();
      }
   }
   function getClip(i)
   {
      return this.clips[i];
   }
   function moveBack()
   {
      var _loc5_ = <MovieClip>(this.clips.pop());
      this.clips.unshift(_loc5_);
      _loc5_._x -= this.clips.length * _loc5_._width;
      var _loc4_ = _loc5_.objects;
      var _loc3_ = undefined;
      for(var _loc2_ = _loc4_.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = <MovieClip>(_loc4_[_loc2_]);
         _loc3_._x = _loc5_._x + _loc3_.px;
         _loc3_.doReset();
      }
   }
   function moveFront() /*: 9 */
   {
      var _loc5_ = <MovieClip>(this.clips.shift());
      this.clips.push(_loc5_);
      _loc5_._x += this.clips.length * _loc5_._width;
      var _loc4_ = _loc5_.objects;
      var _loc3_ = undefined;
      for(var _loc2_ = _loc4_.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = <MovieClip>(_loc4_[_loc2_]);
         _loc3_._x = _loc5_._x + _loc3_.px;
         _loc3_.doReset();
      }
      this.dispatchEvent({target: this, type: "bgScrolled", clip: _loc5_});
   }
   function initClips(vectorClip, w, h) /*: 9 6 8 7 */
   {
      var _loc5_ = new flash.display.BitmapData(w, h, false, 0);
      _loc5_.draw(vectorClip);
      vectorClip._visible = false;
      var _loc3_ = undefined;
      var _loc4_ = 0;
      this.clips = [];
      for(var _loc2_ = 0; _loc2_ < 2; _loc2_++)
      {
         _loc3_ = this.createEmptyMovieClip("scroll" + _loc2_, _loc2_ + 1);
         _loc3_.attachBitmap(_loc5_, 1, null, true);
         _loc3_._x = _loc4_;
         _loc4_ += _loc3_._width;
         this.clips.push(_loc3_);
      }
   }
   function initObjects(scene)
   {
      var _loc6_ = this.clips[0];
      var _loc8_ = DepthMgr.Inst;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc7_ = [];
      for(var _loc10_ in scene)
      {
         _loc2_ = scene[_loc10_];
         if(typeof _loc2_ != "movieclip" || _loc2_.id != "hit" && _loc2_.isFixed != true)
         {
            continue;
         }
         _loc2_.px = _loc2_._x - _loc6_._x;
         _loc2_.init();
         _loc7_.push(_loc2_);
      }
      _loc6_.objects = _loc7_;
      for(var _loc5_ = 1; _loc5_ < this.clips.length; _loc5_++)
      {
         _loc6_ = this.clips[_loc5_];
         _loc6_.objects = [];
         for(_loc4_ = _loc7_.length - 1; _loc4_ >= 0; _loc4_--)
         {
            _loc2_ = _loc7_[_loc4_];
            if(_loc2_.id == "hit")
            {
               _loc3_ = _loc2_.duplicateMovieClip(_loc2_._name + _loc5_, _loc8_.getBackDepth(), _loc2_);
               _loc3_._alpha = 0;
               _loc2_._alpha = 0;
            }
            else
            {
               _loc3_ = _loc2_.duplicateMovieClip(_loc2_._name + _loc5_, _loc8_.getBackDepth());
            }
            _loc6_.objects.push(_loc3_);
            _loc3_._x = _loc6_._x + _loc2_.px;
            _loc3_._y = _loc2_._y;
            _loc3_.init();
         }
      }
   }
}
