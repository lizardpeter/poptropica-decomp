car.vx = 12;
car.vy = 0;
car._xscale *= -1;
car.tr = 0;
rake.t = 0;
rake.mag = 3;
rake.bx = rake._x;
car.onEnterFrame = function()
{
   this._x += this.vx;
   this._y += this.vy;
   this.wheel1._rotation = this.wheel2._rotation += - this.vx;
   this._rotation += (this.tr - this._rotation) / 6;
   if(this._x > rake._x + rake._width - 10)
   {
      this.vy = 0;
      this.vx *= 0.95;
      this.tr = 0;
      if(this.vx < 0.1)
      {
         delete this.onEnterFrame;
         _root.char.loadScene("SilvaOfficeShrunk02",1448,418);
      }
   }
   else if(this._x > rake._x)
   {
      this.vx *= 0.95;
      this.vy = - this.vx;
      this.tr = -40;
      rake.t += 1;
      if(rake.mag > 0)
      {
         rake.mag -= 0.2;
      }
      rake._x = rake.bx + rake.mag * Math.sin(rake.t);
   }
};
