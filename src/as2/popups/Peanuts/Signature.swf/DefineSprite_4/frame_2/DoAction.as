t = 0;
speed = 1;
onEnterFrame = function()
{
   t += speed;
   _rotation = 5 * Math.sin(t);
   if(Math.random() < 0.5)
   {
      speed = Math.random() * 0.5 + 0.7;
   }
};
