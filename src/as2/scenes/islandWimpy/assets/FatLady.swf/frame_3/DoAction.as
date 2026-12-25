onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
talkHeight = 120;
avatar._xscale *= -1;
avatar._yscale *= -1;
