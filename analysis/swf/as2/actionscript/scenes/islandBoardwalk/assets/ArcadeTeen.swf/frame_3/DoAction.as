onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
talkHeight = 170;
avatar._xscale *= -1;
