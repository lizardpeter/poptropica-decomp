by = _Y;
jaw.bx = jaw._x;
jaw.by = jaw._y;
t = Math.random() * 6;
onEnterFrame = function()
{
   t += 0.05;
   _Y = by + 2 * Math.sin(t);
   jaw._x = jaw.bx - 8 * Math.cos(t * 2);
   jaw._y = jaw.by - 8 * Math.sin(t * 2);
   if(jaw._y < jaw.by)
   {
      jaw._y = jaw.by;
   }
   if(Math.random() * 60 < 1)
   {
      eyelid1.play();
      eyelid2.play();
   }
};
