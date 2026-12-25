onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
talkHeight = 90;
avatar._xscale *= -1;
