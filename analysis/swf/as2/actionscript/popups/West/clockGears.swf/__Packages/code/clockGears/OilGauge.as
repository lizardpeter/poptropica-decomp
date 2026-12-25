class code.clockGears.OilGauge extends MovieClip
{
   var amount;
   var clip;
   var meterWidth;
   var view;
   function OilGauge(_view, amountParam)
   {
      super();
      this.view = _view;
      this.amount = amountParam;
      this.clip = this.view.attachMovie("gaugeClip","gaugeClip",this.view.getNextHighestDepth(),{_x:0,_y:0});
      this.meterWidth = this.clip.meter._width;
   }
   function drainOil(increment)
   {
      var _loc2_ = this.meterWidth / this.amount + 0.5;
      _loc2_ *= increment;
      var _loc3_ = this.clip.meter._width - _loc2_;
      caurina.transitions.Tweener.addTween(this.clip.meter,{_width:_loc3_,time:0.3});
   }
}
