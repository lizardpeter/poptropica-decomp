class Swing extends Entity
{
   var _width;
   var _x;
   var feet;
   var gotoAndStop;
   var head;
   var kid;
   var onEnterFrame;
   var rope;
   var seat;
   var shadClip;
   var swapClip;
   var swapDepths;
   var t;
   var theta;
   function Swing()
   {
      super();
   }
   function setKid(n)
   {
      this.gotoAndStop(n + 1);
      this.t = -0.4 * n;
   }
   function init()
   {
      this.theta = 0;
      this.rope.wide = this.rope._width / 2;
      this.head = this.kid.head;
      this.feet = this.kid.feet;
      this.seat = this.kid.seat;
      this.feet.y0 = this.feet._y;
      this.head.y0 = this.head._y;
      this.theta = 1.2566370614359172 * Math.sin(this.t);
      if(this.theta >= 0)
      {
         this.swapDepths(this.swapClip);
      }
      this.shadClip._x = this._x;
      this.shadClip.y0 = this.shadClip._y;
      this.onEnterFrame = this.run;
   }
   function run()
   {
      this.t += 0.07;
      var _loc5_ = this.theta;
      this.theta = 1.2566370614359172 * Math.sin(this.t);
      if(this.theta * _loc5_ < 0)
      {
         this.swapDepths(this.swapClip);
      }
      var _loc2_ = Math.sin(this.theta);
      var _loc3_ = Math.cos(this.theta);
      this.kid._y = 280 + 40 * _loc3_;
      this.kid._xscale = this.kid._yscale = 100 + 14 * _loc2_;
      this.head._yscale = 95 + 5 * _loc3_;
      this.head._y = this.head.y0 + (6 + 4 * _loc2_);
      this.feet._y = this.feet.y0 - this.kid._yscale / 100 * 8 * _loc2_;
      this.feet._xscale = this.feet._yscale = 100 + 2 * _loc2_;
      this.seat._yscale = 100 + 20 * Math.abs(_loc2_);
      var _loc4_ = this.kid._y - this.rope._y;
      this.rope.clear();
      this.rope.lineStyle(2,5132374);
      this.rope.moveTo(- this.rope.wide,0);
      this.rope.lineTo((- this.kid._xscale / 100) * this.rope.wide,_loc4_);
      this.rope.moveTo(this.rope.wide,0);
      this.rope.lineTo(this.kid._xscale / 100 * this.rope.wide,_loc4_);
      this.shadClip._y = this.shadClip.y0 + 18 * _loc2_;
      this.shadClip._xscale = this.shadClip._yscale = 100 + 20 * _loc2_;
   }
   function doHit(p)
   {
      if(Math.abs(this.theta) > 0.10471975511965977)
      {
         return null;
      }
      var _loc2_ = p._x - this._x;
      if(_loc2_ > (p.radius + this._width / 2) * 0.4)
      {
         return null;
      }
      if(Math.abs(_loc2_) < 1)
      {
         _loc2_ = 1;
      }
      return {fx:10 / _loc2_,fy:0,broken:true};
   }
}
