onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
