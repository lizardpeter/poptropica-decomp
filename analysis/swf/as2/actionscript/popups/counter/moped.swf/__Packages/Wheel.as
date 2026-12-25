class Wheel extends MovieClip
{
   var basey;
   var vy;
   var wheelBlur;
   function Wheel()
   {
      super();
      this.basey = this._y;
      this.vy = 0;
   }
   function turn(omega)
   {
      this._rotation += omega;
      this.wheelBlur._alpha = Math.abs(omega);
      var _loc2_ = this.basey - this._y;
      this.vy = 0.7 * (this.vy + 0.5 * _loc2_);
      this._y += this.vy;
   }
}
