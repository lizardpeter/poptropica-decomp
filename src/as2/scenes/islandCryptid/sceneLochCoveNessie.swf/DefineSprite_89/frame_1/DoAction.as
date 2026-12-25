wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 150)
   {
      wait = 0;
      play();
   }
};
