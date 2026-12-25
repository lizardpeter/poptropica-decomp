class WaterBlast extends MovieClip
{
   var lastSound;
   var onEnterFrame;
   var pts;
   static var Char;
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
      var _loc4_ = Char._x - (this._x + p.x);
      var _loc3_ = Char._y - 50 - (this._y + p.y);
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 50)
      {
         Char.airControl = false;
         Char.speed -= 740 / (this._x - Char._x);
         if(getTimer() - this.lastSound > 1000)
         {
            this.lastSound = getTimer();
            _root.showSound("splat",this._x + p.x,this._y + p.y);
         }
      }
   }
   function run()
   {
      if(this.pts.length == 0)
      {
         this.destruct();
         return undefined;
      }
      this.clear();
      this.lineStyle(16,2289612,60);
      var _loc3_ = this.pts[0];
      var _loc2_;
      this.moveTo(_loc3_.x,_loc3_.y);
      _loc3_.x += _loc3_.vx;
      _loc3_.y += _loc3_.vy;
      _loc3_.vy += 0.25;
      var _loc4_ = 1;
      while(_loc4_ < this.pts.length)
      {
         _loc2_ = this.pts[_loc4_];
         this.curveTo(_loc3_.x,_loc3_.y,(_loc3_.x + _loc2_.x) / 2,(_loc3_.y + _loc2_.y) / 2);
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         this.testCharHit(_loc2_);
         _loc2_.vy += 0.25;
         _loc3_ = _loc2_;
         _loc4_ = _loc4_ + 1;
      }
      if(_loc3_.y > Y_MAX)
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
