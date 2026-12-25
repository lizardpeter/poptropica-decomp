this.onEnterFrame = function()
{
   if(_parent.clickcnt >= 3)
   {
      delete this.onEnterFrame;
      play();
   }
};
if(_parent.clickcnt < 3)
{
   gotoAndStop("toiletLoop");
   play();
}
