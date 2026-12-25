class CartControl extends Cart
{
   var _parent;
   var _rotation;
   var _x;
   var _y;
   var char;
   var force;
   var myPlat;
   var objects;
   var onCart;
   var onEnterCart;
   var onEnterFrame;
   var platDist;
   var vx;
   var vy;
   var wRadius;
   var wheel0;
   var wheel1;
   var x;
   var y;
   var friction = 0.98;
   function CartControl()
   {
      super();
   }
   function init(c, plat)
   {
      this.char = c;
      if(this.char.currentHit == plat)
      {
         this.onCart = true;
      }
      else
      {
         this.onCart = false;
      }
      this.myPlat = plat;
      this.myPlat._visible = false;
      this.platDist = plat._y - this._y;
      this.objects = [];
      var _loc3_ = this._parent;
      var _loc2_;
      for(var _loc4_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc4_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_.hittable != true))
         {
            this.objects.push(_loc2_);
         }
      }
      this.x = this._x;
      this.y = this._y;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.resetForces();
      var _loc2_;
      var _loc3_ = this.objects.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.objects[_loc3_];
         if(_loc2_.hittable == true && _loc2_.testHit(this,20) == true)
         {
            this._rotation += (_loc2_._rotation - this._rotation) / 8;
            if(_loc2_.onCartHit != null)
            {
               _loc2_.onCartHit();
            }
         }
         _loc3_ = _loc3_ - 1;
      }
      this.vx += 0.8 * this.force.fx;
      this.vy += 0.8 * this.force.fy;
      this.vy += 1.5;
      this.vx *= this.friction;
      this.vy *= this.friction;
      this.x = this._x += this.vx;
      this.y = this._y += this.vy;
      var _loc5_ = this.RAD_PER_DEG * this._rotation;
      var _loc6_ = Math.sin(_loc5_);
      var _loc7_ = Math.cos(_loc5_);
      var _loc4_ = this.DEG_PER_RAD * Math.sqrt(this.vx * this.vx + this.vy * this.vy) / this.wRadius;
      this.wheel0._rotation += _loc4_;
      this.wheel1._rotation += _loc4_;
      this.myPlat._rotation = this._rotation;
      this.myPlat._x = this._x + this.platDist * (- _loc6_);
      this.myPlat._y = this._y + this.platDist * _loc7_;
      if(this.char.currentHit == this.myPlat && this.char.mouseFollow == false)
      {
         this.char.speed = this.vx;
         this.char.vSpeed = 0;
         this.char._x = this.myPlat._x;
         this.char._y = this.myPlat._y - 2;
         if(this.char.onCart == false)
         {
            this.onEnterCart();
            this.char.onCart = true;
         }
      }
      else
      {
         this.char.onCart = false;
      }
   }
}
