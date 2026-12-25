class Cart extends MovieClip
{
   var char;
   var force;
   var vx;
   var vy;
   var wRadius;
   var wheel0;
   var wheel1;
   var RAD_PER_DEG = 0.017453292519943295;
   var DEG_PER_RAD = 57.29577951308232;
   function Cart()
   {
      super();
      this.force = {fx:0,fy:0,dx:0,dy:0};
      this.vx = this.vy = 0;
      this.wRadius = this.wheel0._width / 2;
   }
   function doUpdate()
   {
      var _loc2_ = this.DEG_PER_RAD * Math.sqrt(this.vx * this.vx + this.vy * this.vy) / this.wRadius;
      this.wheel0._rotation += _loc2_;
      this.wheel1._rotation += _loc2_;
   }
   function resetForces()
   {
      this.force.fx = 0;
      this.force.fy = 1.5;
      this.force.dx = 0;
      this.force.dy = 0;
   }
   function throwChar()
   {
      var cvx = this.vx / 2;
      var cvy = this.vy - 14;
      this.char.onEnterFrame = function()
      {
         this._rotation += 3;
         this._x += cvx - this._parent.vx;
         this._y += cvy - this._parent.vy;
         cvy += 1.5;
      };
   }
}
