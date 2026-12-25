stop();
var wait = Math.floor(Math.random() * 15) + 3;
var counter = 0;
var lightOn = false;
this.onEnterFrame = function()
{
   var _loc2_;
   if(counter >= wait)
   {
      counter = 0;
      if(!lightOn)
      {
         _loc2_ = 2;
         if(Math.random() > 0.5)
         {
            _loc2_ = 3;
         }
         this.gotoAndStop(_loc2_);
         lightOn = true;
      }
      else
      {
         this.gotoAndStop(1);
      }
   }
   else
   {
      counter++;
   }
};
