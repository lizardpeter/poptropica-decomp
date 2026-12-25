class Rect
{
   var x0;
   var x1;
   var x2;
   var x3;
   var y0;
   var y1;
   var y2;
   var y3;
   function Rect(sx0, sy0, sx1, sy1, sx2, sy2, sx3, sy3)
   {
      this.x0 = sx0;
      this.y0 = sy0;
      this.x1 = sx1;
      this.y1 = sy1;
      this.x2 = sx2;
      this.y2 = sy2;
      this.x3 = sx3;
      this.y3 = sy3;
   }
   function overlap(r)
   {
      var _loc6_ = this.x1 - this.x0;
      var _loc5_ = this.y1 - this.y0;
      var _loc3_;
      var _loc4_ = r.axisDist(this.x0,this.y0,this.x1,this.y1);
      if(_loc4_ == 0)
      {
         return null;
      }
      if(_loc4_ > 0)
      {
         _loc6_ = - _loc6_;
         _loc5_ = - _loc5_;
         _loc3_ = _loc4_;
      }
      else
      {
         _loc3_ = - _loc4_;
      }
      _loc4_ = r.axisDist(this.x1,this.y1,this.x2,this.y2);
      if(_loc4_ == 0)
      {
         return null;
      }
      if(Math.abs(_loc4_) < _loc3_)
      {
         if(_loc4_ > 0)
         {
            _loc3_ = _loc4_;
            _loc6_ = this.x1 - this.x2;
            _loc5_ = this.y1 - this.y2;
         }
         else
         {
            _loc3_ = - _loc4_;
            _loc6_ = this.x2 - this.x1;
            _loc5_ = this.y2 - this.y1;
         }
      }
      _loc4_ = this.axisDist(r.x0,r.y0,r.x1,r.y1);
      if(_loc4_ == 0)
      {
         return null;
      }
      if(Math.abs(_loc4_) < _loc3_)
      {
         if(_loc4_ < 0)
         {
            _loc3_ = - _loc4_;
            _loc6_ = r.x0 - r.x1;
            _loc5_ = r.y0 - r.y1;
         }
         else
         {
            _loc3_ = _loc4_;
            _loc6_ = r.x1 - r.x0;
            _loc5_ = r.y1 - r.y0;
         }
      }
      _loc4_ = this.axisDist(r.x1,r.y1,r.x2,r.y2);
      if(_loc4_ == 0)
      {
         return null;
      }
      if(Math.abs(_loc4_) < _loc3_)
      {
         if(_loc4_ < 0)
         {
            _loc3_ = - _loc4_;
            _loc6_ = r.x1 - r.x2;
            _loc5_ = r.y1 - r.y2;
         }
         else
         {
            _loc3_ = _loc4_;
            _loc6_ = r.x2 - r.x1;
            _loc5_ = r.y2 - r.y1;
         }
      }
      _loc4_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
      return {s:_loc3_,nx:_loc6_ / _loc4_,ny:_loc5_ / _loc4_};
   }
   function intersects(r)
   {
      if(r.separates(this.x0,this.y0,this.x1,this.y1) || r.separates(this.x1,this.y1,this.x2,this.y2) || this.separates(r.x0,r.y0,r.x1,r.y1) || this.separates(r.x1,r.y1,r.x2,r.y2))
      {
         return false;
      }
      return true;
   }
   function translate(tx, ty)
   {
      this.x0 += tx;
      this.x1 += tx;
      this.x2 += tx;
      this.x3 += tx;
      this.y0 += ty;
      this.y1 += ty;
      this.y2 += ty;
      this.y3 += ty;
   }
   function moveX(tx)
   {
      this.x0 += tx;
      this.x1 += tx;
      this.x2 += tx;
      this.x3 += tx;
   }
   function moveY(ty)
   {
      this.y0 += ty;
      this.y1 += ty;
      this.y2 += ty;
      this.y3 += ty;
   }
   function axisDist(px, py, qx, qy)
   {
      var _loc7_ = qx - px;
      var _loc6_ = qy - py;
      var _loc5_ = _loc7_ * _loc7_ + _loc6_ * _loc6_;
      var _loc2_;
      var _loc4_;
      var _loc3_;
      _loc4_ = _loc3_ = (this.x0 - px) * _loc7_ + (this.y0 - py) * _loc6_;
      _loc2_ = (this.x1 - px) * _loc7_ + (this.y1 - py) * _loc6_;
      if(_loc2_ < _loc4_)
      {
         _loc4_ = _loc2_;
      }
      else if(_loc2_ > _loc3_)
      {
         _loc3_ = _loc2_;
      }
      _loc2_ = (this.x2 - px) * _loc7_ + (this.y2 - py) * _loc6_;
      if(_loc2_ < _loc4_)
      {
         _loc4_ = _loc2_;
      }
      else if(_loc2_ > _loc3_)
      {
         _loc3_ = _loc2_;
      }
      _loc2_ = (this.x3 - px) * _loc7_ + (this.y3 - py) * _loc6_;
      if(_loc2_ < _loc4_)
      {
         _loc4_ = _loc2_;
      }
      else if(_loc2_ > _loc3_)
      {
         _loc3_ = _loc2_;
      }
      if(_loc3_ < 0 || _loc4_ > _loc5_)
      {
         return 0;
      }
      if(_loc4_ <= 0)
      {
         if(_loc3_ <= _loc5_)
         {
            return (- _loc3_) / Math.sqrt(_loc5_);
         }
         return (- _loc3_) / Math.sqrt(_loc5_);
      }
      if(_loc3_ > _loc5_)
      {
         return (_loc5_ - _loc4_) / Math.sqrt(_loc5_);
      }
      return (- _loc3_) / Math.sqrt(_loc5_);
   }
   function separates(px, py, qx, qy)
   {
      var _loc3_ = qx - px;
      var _loc2_ = qy - py;
      var _loc6_ = _loc3_ * _loc3_ + _loc2_ * _loc2_;
      var _loc7_ = (this.x0 - px) * _loc3_ + (this.y0 - py) * _loc2_;
      if(_loc7_ < 0)
      {
         if((this.x1 - px) * _loc3_ + (this.y1 - py) * _loc2_ > 0)
         {
            return false;
         }
         if((this.x2 - px) * _loc3_ + (this.y2 - py) * _loc2_ > 0)
         {
            return false;
         }
         if((this.x3 - px) * _loc3_ + (this.y3 - py) * _loc2_ > 0)
         {
            return false;
         }
      }
      else
      {
         if(_loc7_ <= _loc6_)
         {
            return false;
         }
         if((this.x1 - px) * _loc3_ + (this.y1 - py) * _loc2_ < _loc6_)
         {
            return false;
         }
         if((this.x2 - px) * _loc3_ + (this.y2 - py) * _loc2_ < _loc6_)
         {
            return false;
         }
         if((this.x3 - px) * _loc3_ + (this.y3 - py) * _loc2_ < _loc6_)
         {
            return false;
         }
      }
      return true;
   }
}
