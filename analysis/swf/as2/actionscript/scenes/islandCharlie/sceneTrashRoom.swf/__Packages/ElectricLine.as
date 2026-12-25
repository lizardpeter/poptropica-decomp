class ElectricLine extends MovieClip
{
   var onEnterFrame;
   var overlap;
   var pts;
   var spacing;
   var color = 5570558;
   var wide = 120;
   var amp = 14;
   var jump = 8;
   function ElectricLine()
   {
      super();
   }
   function init(w, c, num_pts, maxA)
   {
      if(num_pts == null)
      {
         num_pts = 8;
      }
      if(c != null)
      {
         this.color = c;
      }
      if(w != null)
      {
         this.wide = w;
      }
      if(maxA != null)
      {
         this.amp = maxA;
      }
      this.spacing = this.wide / num_pts;
      this.overlap = 0.25 * this.spacing;
      this.initPts(num_pts);
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc3_ = 0;
      var _loc2_;
      var _loc5_ = this.pts.length - 1;
      var _loc4_ = 1;
      while(_loc4_ < _loc5_)
      {
         _loc2_ = this.pts[_loc4_];
         _loc2_.x += - this.jump + 2 * Math.random() * this.jump;
         if(_loc2_.x < _loc3_ - this.overlap)
         {
            _loc2_.x = _loc3_ - this.overlap;
         }
         else if(_loc2_.x > _loc3_ + this.spacing + this.overlap)
         {
            _loc2_.x = _loc3_ + this.spacing + this.overlap;
         }
         _loc2_.y += - this.jump + 2 * Math.random() * this.jump;
         if(_loc2_.y < - this.amp)
         {
            _loc2_.y = - this.amp;
         }
         else if(_loc2_.y > this.amp)
         {
            _loc2_.y = this.amp;
         }
         _loc3_ += this.spacing;
         _loc4_ = _loc4_ + 1;
      }
      this.doDraw();
   }
   function doDraw()
   {
      var _loc5_ = this.pts.length;
      var _loc4_;
      var _loc2_ = this.pts[0];
      this.clear();
      this.lineStyle(2,this.color);
      this.moveTo(_loc2_.x,_loc2_.y);
      var _loc3_ = 1;
      while(_loc3_ < _loc5_)
      {
         _loc4_ = this.pts[_loc3_];
         this.curveTo(_loc2_.x,_loc2_.y,(_loc2_.x + _loc4_.x) / 2,(_loc2_.y + _loc4_.y) / 2);
         _loc2_ = _loc4_;
         _loc3_ = _loc3_ + 1;
      }
      this.lineTo(_loc4_.x,_loc4_.y);
   }
   function turnOff()
   {
      delete this.onEnterFrame;
      this.clear();
   }
   function turnOn()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function initPts(num_pts)
   {
      var _loc2_;
      var _loc4_ = 0;
      this.pts = [];
      this.pts.push({x:0,y:0});
      var _loc3_ = 0;
      while(_loc3_ < num_pts)
      {
         _loc2_ = {};
         _loc2_.x = _loc4_ - this.overlap + Math.random() * (this.spacing + 2 * this.overlap);
         _loc2_.y = - this.amp + 2 * Math.random() * this.amp;
         this.pts.push(_loc2_);
         _loc4_ += this.spacing;
         _loc3_ = _loc3_ + 1;
      }
      this.pts.push({x:this.wide,y:0});
      this.doDraw();
   }
}
