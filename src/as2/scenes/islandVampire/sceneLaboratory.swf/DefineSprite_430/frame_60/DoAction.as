function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
var counter = 0;
var countTarget = randRange(1, 120);
this.onEnterFrame = function()
{
   counter++;
   if(counter > countTarget)
   {
      gotoAndPlay(1);
      delete this.onEnterFrame;
   }
};
