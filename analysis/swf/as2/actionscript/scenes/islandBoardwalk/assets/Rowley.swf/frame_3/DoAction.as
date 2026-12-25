onEnterFrame = function()
{
   playerMovement();
   if(!npc || following || checkHits)
   {
      hitTests();
   }
};
talkHeight = 150;
if(_root.avatar.checkItem(459))
{
   avatar.charm._visible = false;
}
