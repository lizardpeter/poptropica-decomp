this.onEnterFrame = function()
{
   var _loc2_;
   if(Math.random() > 0.5)
   {
      _loc2_ = this.attachMovie("TorchFlame","dust" + this.getNextHighestDepth(),this.getNextHighestDepth());
      _loc2_._x = Math.random() * 10 - 5;
      _loc2_._y = Math.random() * 10 - 5;
      _loc2_._xscale = _loc2_._yscale = Math.random() * 50 + 50;
   }
};
