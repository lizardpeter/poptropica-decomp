btnCelebrate.onPress = function()
{
   switch(Math.ceil(Math.random() * 2))
   {
      case 1:
         _parent._parent.emote("celebrate");
         break;
      case 2:
         _parent._parent.emote("laugh");
         break;
   }
};
btnAngry.onPress = function()
{
   switch(Math.ceil(Math.random() * 2))
   {
      case 1:
         _parent._parent.emote("angry");
         break;
      case 2:
         _parent._parent.emote("stomp");
         break;
   }
};
btnLaugh.onPress = function()
{
   switch(Math.ceil(Math.random() * 2))
   {
      case 1:
         _parent._parent.emote("score");
         break;
      case 2:
         _parent._parent.emote("proud");
         break;
   }
};
btnCry.onPress = function()
{
   switch(Math.ceil(Math.random() * 2))
   {
      case 1:
         _parent._parent.emote("grief");
         break;
      case 2:
         _parent._parent.emote("cry");
         break;
   }
};
btnWave.onPress = function()
{
   _parent._parent.emote("wave");
};
