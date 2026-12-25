class WaterBlast extends MovieClip
{
   static var Y_MAX = 500;
   function WaterBlast()
   {
      super();
   }
   function init()
   {
      this.pts = [];
      this.lastSound = 0;
      this.onEnterFrame = this.run;
   }
   function addPt(p)
   {
      this.pts.unshift(p);
   }
   function testCharHit(p)
   {
      var _loc4_ = WaterBlast.Char._x - (this._x + p.x);
      var _loc3_ = WaterBlast.Char._y - 50 - (this._y + p.y);
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 50)
      {
         WaterBlast.Char.airControl = false;
         WaterBlast.Char.speed -= 740 / (this._x - WaterBlast.Char._x);
         if(getTimer() - this.lastSound > 1000)
         {
            this.lastSound = getTimer();
            _root.showSound("splat", this._x + p.x, this._y + p.y);
         }
      }
   }
   function run()
   {
      if(this.pts.length == 0)
      {
         this.destruct();
         return;
      }
      this.clear();
      this.lineStyle(16, 2289612, 60);
      var _loc3_ = this.pts[0];
      var _loc2_ = undefined;
      this.moveTo(_loc3_.x, _loc3_.y);
      _loc3_.x += _loc3_.vx;
      _loc3_.y += _loc3_.vy;
      _loc3_.vy += 0.25;
      for(var _loc4_ = 1; _loc4_ < this.pts.length; _loc4_++)
      {
         _loc2_ = this.pts[_loc4_];
         this.curveTo(_loc3_.x, _loc3_.y, (_loc3_.x + _loc2_.x) / 2, (_loc3_.y + _loc2_.y) / 2);
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         this.testCharHit(_loc2_);
         _loc2_.vy += 0.25;
         _loc3_ = _loc2_;
      }
      if(_loc3_.y > WaterBlast.Y_MAX)
      {
         this.pts.pop();
      }
   }
   function destruct()
   {
      delete this.pts;
      this.removeMovieClip();
   }
}
