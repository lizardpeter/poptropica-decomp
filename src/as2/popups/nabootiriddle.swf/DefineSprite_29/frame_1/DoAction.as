function pickUp()
{
   wing.t = 0;
   wing.onEnterFrame = function()
   {
      this.t += 1;
      this._yscale = 100 * Math.cos(this.t);
   };
}
function putDown()
{
   delete wing.onEnterFrame;
   wing._yscale = 100;
}
num = 2;
leftX = 38;
leftY = 236;
