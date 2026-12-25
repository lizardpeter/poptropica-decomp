stop();
this.onEnterFrame = function()
{
   var _loc3_ = new flash.geom.Point(0, 0);
   this.localToGlobal(_loc3_);
   var _loc2_ = new flash.geom.Point(10, 0);
   this.localToGlobal(_loc2_);
   if(_loc3_.x < _loc2_.x)
   {
      gotoAndStop(1);
   }
   else
   {
      gotoAndStop(2);
   }
};
