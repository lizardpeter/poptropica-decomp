function resetTime()
{
   _root.trc("resetting time");
   var _loc3_ = _parent["v" + _parent.videoNum + "_time"];
   min = Math.floor(_loc3_ / 60000);
   sec = Math.floor(_loc3_ / 1000);
   if(min < 10)
   {
      minTXT = "0" + min;
   }
   else
   {
      minTXT = min;
   }
   if(sec < 10)
   {
      secTXT = "0" + sec;
   }
   else
   {
      secTXT = sec;
   }
   _root.trc("reset time: " + minTXT + ":" + secTXT);
   vidTime.text = minTXT + ":" + secTXT;
}
var min;
var seconds;
resetTime();
