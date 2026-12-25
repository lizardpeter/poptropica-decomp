stop();
pressed = false;
overlay._visible = false;
onPress = function()
{
   if(_parent.canPress)
   {
      play();
   }
};
onRollOver = function()
{
   if(_parent.canPress)
   {
      overlay._visible = true;
   }
};
onRollOut = function()
{
   overlay._visible = false;
};
ivory_tooth.gotoAndStop;
