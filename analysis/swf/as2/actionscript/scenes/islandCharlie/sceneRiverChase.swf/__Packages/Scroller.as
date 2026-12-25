class Scroller extends MovieClip
{
   var backClips;
   var bgWidth;
   var dispatchEvent;
   var onEnterFrame;
   var panMgr;
   function Scroller()
   {
      super();
      mx.events.EventDispatcher.initialize(this);
   }
   function init(panner)
   {
      this.initBg();
      this.panMgr = panner;
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc2_ = this.backClips[0];
      if(_loc2_._x + _loc2_._width + 60 < - this.panMgr.panLimit)
      {
         this.scrollBg();
      }
   }
   function scrollBg()
   {
      var _loc2_ = MovieClip(this.backClips.shift());
      _loc2_._x += this.bgWidth;
      this.backClips.push(_loc2_);
      this.dispatchEvent({target:this,type:"bgScrolled",clip:_loc2_});
   }
   function getBack(i)
   {
      return this.backClips[i];
   }
   function getX(i)
   {
      return this.backClips[i]._x;
   }
   function addBg(mc, addNext)
   {
      var _loc5_ = new flash.display.BitmapData(mc._width,mc._height,false,0);
      _loc5_.draw(mc);
      var _loc3_ = this.createEmptyMovieClip(mc._name,this.getNextHighestDepth());
      _loc3_.attachBitmap(_loc5_,1,null,true);
      _loc3_._y = 0;
      var _loc6_;
      var _loc2_;
      if(addNext != true || this.backClips.length < 2)
      {
         _loc3_._x = this.backClips[0]._x + this.bgWidth;
         this.backClips.push(_loc3_);
      }
      else
      {
         _loc6_ = this.backClips[1];
         _loc3_._x = _loc6_._x;
         this.backClips[1] = _loc3_;
         this.backClips.push(_loc6_);
         _loc2_ = 2;
         while(_loc2_ < this.backClips.length)
         {
            this.backClips[_loc2_]._x = _loc3_._x + _loc3_._width;
            _loc3_ = this.backClips[_loc2_];
            _loc2_ = _loc2_ + 1;
         }
      }
      this.bgWidth += _loc5_.width;
      mc.swapDepths(mc._parent.getNextHighestDepth());
      mc.removeMovieClip();
   }
   function getMaxX()
   {
      return this.backClips[0]._x + this.bgWidth;
   }
   function initBg()
   {
      this.bgWidth = 0;
      this.backClips = [{_x:0}];
      var _loc4_ = 0;
      var _loc2_;
      for(var _loc5_ in this)
      {
         _loc2_ = this[_loc5_];
         if(typeof _loc2_ == "movieclip")
         {
            if(_loc2_._x < _loc4_)
            {
               _loc4_ = _loc2_._x;
            }
            this.addBg(_loc2_);
         }
      }
      this.backClips.shift();
      var _loc3_ = this.backClips.length;
      while(_loc3_ >= 0)
      {
         this.backClips[_loc3_]._x += _loc4_;
         _loc3_ = _loc3_ - 1;
      }
   }
}
