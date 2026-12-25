class code.classes.Meter
{
   var mc;
   function Meter(_mc)
   {
      this.mc = _mc;
   }
   function update(value)
   {
      var _loc2_;
      _loc2_ = 440 * value / 100 + this.mc.needle._width;
      caurina.transitions.Tweener.addTween(this.mc.needle,{_x:_loc2_,time:0.5,transition:"easeOutSine"});
   }
}
