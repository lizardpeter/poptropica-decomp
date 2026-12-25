class topDown.clips.CartClip extends MovieClip
{
   var backTread;
   var entity;
   var frame;
   var framex;
   var roof;
   var roofx;
   var spr_forward;
   var spr_side;
   var tread_dx;
   var wheel0;
   var wheel1;
   var DEG_PER_RAD = 57.29577951308232;
   var tForward = 0;
   function CartClip()
   {
      super();
      this.tread_dx = this.wheel0.tread1._x - this.wheel0.tread0._x;
      this.backTread = this.wheel0.tread0;
      this.roofx = this.roof._x;
      this.framex = this.frame._x;
      this.spr_forward = 0;
      this.spr_side = 0;
   }
   function animate(dvx, dvy, turning)
   {
      this.spr_forward = 0.9 * (this.spr_forward + (dvx * this.entity.cos + dvy * this.entity.sin));
      this.tForward += 0.3;
      var _loc2_ = Math.sin(this.tForward);
      this.roof._x = this.roofx + this.spr_forward * _loc2_;
      this.frame._x = this.framex + this.spr_forward / 2 * _loc2_;
      _loc2_ = Math.sin(2 * turning / 3.141592653589793);
      this.roof._y += (18 * _loc2_ - this.roof._y) / 4;
      this.frame._y = 6 * _loc2_;
      this.wheel0._rotation += 0.8 * (this.DEG_PER_RAD * turning - this.wheel0._rotation);
      if(Math.abs(this.wheel0._rotation) > 38)
      {
         this.wheel0._rotation = this.wheel0._rotation <= 0 ? -38 : 38;
      }
      this.wheel1._rotation = this.wheel0._rotation;
      this.updateWheels();
   }
   function updateWheels()
   {
      var _loc6_ = (this.entity.vx * this.entity.cos + this.entity.vy * this.entity.sin) / 10;
      var _loc4_ = this.wheel0.tread0;
      var _loc5_ = this.wheel0.tread1;
      _loc4_._x += _loc6_;
      _loc5_._x += _loc6_;
      if(_loc6_ < 0)
      {
         if(this.backTread._x < (- _loc4_._width) / 2)
         {
            if(this.backTread == _loc4_)
            {
               _loc4_._x = _loc5_._x + this.tread_dx;
               this.backTread = _loc5_;
            }
            else
            {
               _loc5_._x = _loc4_._x + this.tread_dx;
               this.backTread = _loc4_;
            }
         }
      }
      else if(this.backTread._x > 0)
      {
         if(this.backTread == _loc4_)
         {
            _loc5_._x = _loc4_._x - this.tread_dx;
            this.backTread = _loc5_;
         }
         else
         {
            _loc4_._x = _loc5_._x - this.tread_dx;
            this.backTread = _loc4_;
         }
      }
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < 4)
      {
         _loc3_ = this["wheel" + _loc2_];
         _loc3_.tread0._x = _loc4_._x;
         _loc3_.tread1._x = _loc5_._x;
         _loc2_ = _loc2_ + 1;
      }
   }
   function createEntity()
   {
      var _loc2_ = new GolfCart(this);
      return _loc2_;
   }
}
