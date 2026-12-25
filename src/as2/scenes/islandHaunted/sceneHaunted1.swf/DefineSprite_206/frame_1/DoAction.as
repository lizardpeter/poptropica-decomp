speed = 0.2;
onEnterFrame = function()
{
   if(Math.random() < 0.1)
   {
      speed = Math.random() * 0.4 + 0.2;
   }
};
