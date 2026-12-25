function TransmitP()
{
   var _loc2_ = (scrub._y - TOP_MAX) / (BOT_MAX - TOP_MAX);
   _parent.MoveContent(_loc2_);
}
var TOP_MAX = 29;
var BOT_MAX = 167;
var T_HEIGHT = BOT_MAX - TOP_MAX;
var T_SEG = T_HEIGHT / 8;
scrub.onPress = function()
{
   startDrag(this, 0, 0, TOP_MAX, 0, BOT_MAX);
   this.onEnterFrame = TransmitP;
};
scrub.onRelease = function()
{
   this.stopDrag();
   delete this.onEnterFrame;
};
scrub.onReleaseOutside = function()
{
   this.stopDrag();
   delete this.onEnterFrame;
};
upArrow.onRelease = function()
{
   if(scrub._y > TOP_MAX)
   {
      if(scrub._y - TOP_MAX >= T_SEG)
      {
         scrub._y -= T_SEG;
         TransmitP();
      }
      else
      {
         scrub._y = TOP_MAX;
         TransmitP();
      }
   }
};
downArrow.onRelease = function()
{
   if(scrub._y < BOT_MAX)
   {
      if(BOT_MAX - scrub._y >= T_SEG)
      {
         scrub._y += T_SEG;
         TransmitP();
      }
      else
      {
         scrub._y = BOT_MAX;
         TransmitP();
      }
   }
};
