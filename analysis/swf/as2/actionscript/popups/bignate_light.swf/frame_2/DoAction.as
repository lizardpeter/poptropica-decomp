onEnterFrame = function()
{
   light._alpha = highlight._alpha += 2;
   if(light._alpha >= 100)
   {
      delete onEnterFrame;
      seagull.play();
   }
};
