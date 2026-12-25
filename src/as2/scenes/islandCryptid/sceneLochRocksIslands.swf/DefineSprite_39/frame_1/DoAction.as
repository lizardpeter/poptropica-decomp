function moveTire()
{
   this._rotation -= 1;
   this.t += -0.05;
   this._y = this.by + 6 * Math.sin(this.t) + 3;
}
for(i = 1; i <= 3; i++)
{
   tire = this["tire" + i];
   tire.t = i;
   tire.by = tire._y;
   tire.onEnterFrame = moveTire;
}
