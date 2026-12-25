function pickUp()
{
   tail.t = 0;
   tail.onEnterFrame = function()
   {
      this.t += 0.2;
      this._rotation = 10 * Math.sin(this.t) + 10;
   };
}
function putDown()
{
   delete tail.onEnterFrame;
   tail._rotation = 0;
}
num = 3;
leftX = 68;
leftY = 240;
