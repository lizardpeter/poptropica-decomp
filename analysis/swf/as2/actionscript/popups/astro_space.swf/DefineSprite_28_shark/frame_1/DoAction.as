function sectionMovement()
{
   this.t -= speed;
   this._y = this.startY + 10 * Math.sin(this.t);
   this._rotation = 10 * Math.cos(this.t);
}
this._xscale = -100;
speed = 0.2;
i = 1;
while(i <= 6)
{
   s = this["s" + i];
   s.t = i / 1.5;
   s.startY = s._y;
   s.onEnterFrame = sectionMovement;
   i++;
}
