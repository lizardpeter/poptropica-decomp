class DripSource extends MovieClip
{
   var curDepth;
   var curDrop;
   var drops;
   var onEnterFrame;
   var t;
   static var DRIP_SYMBOL = "Drop";
   static var MAX_SCALE = 100;
   var speed = 2;
   function DripSource()
   {
      super();
      this.drops = [];
      this.curDepth = 0;
      this.t = 100 * Math.random();
      this.newDrop();
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.t += this.speed;
      this.curDrop._xscale = this.curDrop._yscale = this.t / 100 * MAX_SCALE;
      this.curDrop._y += 0.2;
      if(this.t >= 100)
      {
         this.t = 0;
         this.drops.push(this.curDrop);
         this.newDrop();
      }
      var _loc2_;
      var _loc3_ = this.drops.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.drops[_loc3_];
         _loc2_.vy += 1;
         _loc2_.vy *= 0.96;
         _loc2_._y += _loc2_.vy;
         _loc3_ = _loc3_ - 1;
      }
      if(this._parent._y + this._y + _loc2_._y > 640)
      {
         _loc2_.removeMovieClip();
         this.drops.shift();
      }
   }
   function newDrop()
   {
      var _loc2_ = this.attachMovie(DRIP_SYMBOL,"d" + this.curDepth,this.curDepth++);
      _loc2_.vy = 0;
      _loc2_._x = 0;
      _loc2_._y = -4;
      _loc2_._xscale = _loc2_._yscale = 4;
      this.curDrop = _loc2_;
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
}
