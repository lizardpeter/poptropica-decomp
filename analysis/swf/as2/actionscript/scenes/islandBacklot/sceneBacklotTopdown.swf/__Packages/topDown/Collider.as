class topDown.Collider
{
   var rebound = 1.94;
   var friction = 0.2;
   function Collider()
   {
   }
   function collidePhysics(p1, p2, info)
   {
      var _loc11_ = (- this.rebound) * ((p1.vx - p2.vx) * info.nx + (p1.vy - p2.vy) * info.ny) / (p1.mass + p2.mass);
      var _loc8_ = _loc11_ * info.nx;
      var _loc7_ = _loc11_ * info.ny;
      p1.vx += _loc8_ * p2.mass;
      p1.vy += _loc7_ * p2.mass;
      p2.vx += (- _loc8_) * p1.mass;
      p2.vy += (- _loc7_) * p1.mass;
      var _loc6_;
      var _loc5_;
      var _loc10_;
      var _loc9_;
      var _loc12_;
      if(p1.geom instanceof topDown.euclid.Rect)
      {
         p1.omega += p2.mass * ((info.x - p1.x) * _loc7_ - (info.y - p1.y) * _loc8_) / p1.I;
      }
      else
      {
         _loc6_ = - info.ny;
         _loc5_ = - info.nx;
         _loc10_ = info.x - p1.x;
         _loc9_ = info.y - p1.y;
         _loc12_ = _loc6_ * (p1.vx + (- _loc9_) * p1.omega) + _loc5_ * (p1.vy + _loc10_ * p1.omega);
         if(_loc12_ > 0)
         {
            _loc6_ = - _loc6_;
            _loc5_ = - _loc5_;
         }
         p1.omega += Math.abs(_loc11_ * p2.mass) * this.friction * (_loc10_ * _loc5_ - _loc9_ * _loc6_) / p1.I;
      }
      if(p2.geom instanceof topDown.euclid.Rect)
      {
         p2.omega -= p1.mass * ((info.x - p2.x) * _loc7_ - (info.y - p2.y) * _loc8_) / (p2.I * 10);
      }
      else
      {
         _loc10_ = info.x - p2.x;
         _loc9_ = info.y - p2.y;
         _loc12_ = _loc6_ * (p2.vx + (- _loc9_) * p2.omega) + _loc5_ * (p2.vy + _loc10_ * p2.omega);
         if(_loc12_ > 0)
         {
            _loc6_ = - _loc6_;
            _loc5_ = - _loc5_;
         }
         p2.omega += Math.abs(_loc11_ * p1.mass) * this.friction * (_loc10_ * _loc5_ - _loc9_ * _loc6_) / p2.I;
      }
      _loc8_ = info.s * info.nx / 2;
      _loc7_ = info.s * info.ny / 2;
      p1.translate(- _loc8_,- _loc7_);
      p2.translate(_loc8_,_loc7_);
   }
   function collideWall(p, wall, info)
   {
      var _loc6_ = (- this.rebound) * (p.vx * info.nx + p.vy * info.ny);
      var _loc10_ = _loc6_ * info.nx;
      var _loc9_ = _loc6_ * info.ny;
      p.vx += _loc10_;
      p.vy += _loc9_;
      var _loc5_;
      var _loc4_;
      var _loc8_;
      var _loc7_;
      var _loc11_;
      if(p.geom instanceof topDown.euclid.Rect)
      {
         p.omega += ((info.x - p.x) * _loc9_ - (info.y - p.y) * _loc10_) / p.I;
      }
      else
      {
         _loc5_ = - info.ny;
         _loc4_ = - info.nx;
         _loc8_ = info.x - p.x;
         _loc7_ = info.y - p.y;
         _loc11_ = _loc5_ * (p.vx + (- _loc7_) * p.omega) + _loc4_ * (p.vy + _loc8_ * p.omega);
         if(_loc11_ > 0)
         {
            _loc5_ = - _loc5_;
            _loc4_ = - _loc4_;
         }
         p.omega += Math.abs(_loc6_) * this.friction * (_loc8_ * _loc4_ - _loc7_ * _loc5_) / p.I;
      }
      p.translate((- info.s) * info.nx,(- info.s) * info.ny);
   }
}
