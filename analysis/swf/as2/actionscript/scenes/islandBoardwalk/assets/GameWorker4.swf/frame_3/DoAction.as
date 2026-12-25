onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
talkHeight = 160;
avatar._xscale *= -1;
