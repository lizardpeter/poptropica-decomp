function moveLeg()
{
   this.t += 0.5;
   this._rotation = this.br + this.dir * 10 * Math.sin(this.t);
}
function moveArm()
{
   this.t += this.v;
   this._rotation = this.br + this.dir * (10 * Math.sin(this.t) - 10);
   this.claw._rotation = this.dir * 2 * this._rotation;
   if(Math.cos(this.t) > 0)
   {
      this.v = 0.05;
   }
   else
   {
      this.v = 0.5;
   }
}
t = 0;
onEnterFrame = function()
{
   t += 0.2;
   this._xscale = this._yscale = 100 + 1 * Math.sin(t);
};
i = 1;
while(i <= 6)
{
   leg = this["leg" + i];
   leg.br = leg._rotation;
   leg.t = 3 - i;
   leg.dir = 1;
   if(i > 3)
   {
      leg.dir = -1;
      leg.t += 3;
   }
   leg.onEnterFrame = moveLeg;
   i++;
}
i = 1;
while(i <= 2)
{
   arm = this["arm" + i];
   arm.br = arm._rotation;
   arm.t = 0;
   arm.v = 0.05;
   arm.dir = 1;
   if(i > 1)
   {
      arm.dir = -1;
   }
   arm.onEnterFrame = moveArm;
   i++;
}
