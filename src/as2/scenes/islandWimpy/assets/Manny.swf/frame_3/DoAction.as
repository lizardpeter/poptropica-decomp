onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
talkHeight = 80;
fastSpin = slowSpin = 0;
dontClimb = true;
