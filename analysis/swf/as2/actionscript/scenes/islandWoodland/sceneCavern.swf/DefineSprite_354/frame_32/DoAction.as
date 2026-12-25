chewTimes++;
if(chewTimes >= 15)
{
   chewTimes = 0;
   gotoAndStop("chomp");
   play();
}
else
{
   gotoAndStop("chew");
   play();
}
