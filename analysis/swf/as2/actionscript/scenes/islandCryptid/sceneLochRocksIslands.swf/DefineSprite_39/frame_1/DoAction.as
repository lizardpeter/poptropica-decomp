function moveTire()
{
   this._rotation -= 1;
   this.t += -0.05;
   this._y = this.by + 6 * Math.sin(this.t) + 3;
}
i = 1;
while(i <= 3)
{
   tire = this["tire" + i];
   tire.t = i;
   tire.by = tire._y;
   tire.onEnterFrame = moveTire;
   i++;
}
