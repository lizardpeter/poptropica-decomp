function moveBody()
{
   if(Math.random() * 50 < 1)
   {
      t = 0;
   }
   t += 0.5;
   if(t < 3.141592653589793)
   {
      body._yscale = 100 - 5 * Math.sin(t);
      body._rotation = -2 * Math.sin(t);
   }
   else if(t > 6 && body._currentframe == 3)
   {
      t = 0;
   }
   if(t == 1)
   {
      changeBody();
   }
}
function changeBody()
{
   body.gotoAndStop(curFrame);
   if(curFrame == 1)
   {
      curFrame = 2;
   }
   else
   {
      curFrame = 1;
   }
}
t = 0;
curFrame = 1;
onEnterFrame = moveBody;
onRollOver = _root.useArrow;
onRelease = function()
{
   t = 0;
   curFrame = 3;
};
