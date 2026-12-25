chewTimes++;
if(chewTimes >= 15)
{
   chewTimes = 0;
   gotoAndPlay("chomp");
}
else
{
   gotoAndPlay("chew");
}
