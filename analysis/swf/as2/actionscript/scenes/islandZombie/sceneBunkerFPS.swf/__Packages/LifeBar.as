class LifeBar extends MovieClip
{
   var bar;
   var ct;
   var onEnterFrame;
   var stub;
   var tPct;
   var vector;
   var startColor = 15589171;
   var endColor = 12386528;
   function LifeBar()
   {
      super();
      this.ct = new flash.geom.ColorTransform(0,0,0,1,this.startColor >> 16,0xFF & this.startColor >> 8,0xFF & this.startColor,0);
      this.bar.transform.colorTransform = this.ct;
      this.stub.transform.colorTransform = this.ct;
      this.bar._xscale = this.tPct = 0;
      _root.convertToBitmap(this.vector);
   }
   function setPct(newPct)
   {
      this.tPct = this.bar._xscale = newPct;
      var _loc2_ = this.tPct / 100;
      var _loc3_ = 1 - _loc2_;
      this.ct.redOffset = Math.floor(_loc3_ * (this.startColor >> 16) + _loc2_ * (this.endColor >> 16));
      this.ct.greenOffset = Math.floor(_loc3_ * ((0xFF00 & this.startColor) >> 8) + _loc2_ * ((0xFF00 & this.endColor) >> 8));
      this.ct.blueOffset = Math.floor(_loc3_ * (this.startColor & 0xFF) + _loc2_ * (this.endColor & 0xFF));
      this.bar.transform.colorTransform = this.ct;
      this.stub.transform.colorTransform = this.ct;
   }
   function update(newPct)
   {
      this.tPct = newPct;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(Math.abs(this.bar._xscale - this.tPct) <= 1)
      {
         this.bar._xscale = this.tPct;
         delete this.onEnterFrame;
      }
      else
      {
         this.bar._xscale += 2;
      }
      var _loc2_ = this.bar._xscale / 100;
      var _loc3_ = 1 - _loc2_;
      this.ct.redOffset = Math.floor(_loc3_ * (this.startColor >> 16) + _loc2_ * (this.endColor >> 16));
      this.ct.greenOffset = Math.floor(_loc3_ * ((0xFF00 & this.startColor) >> 8) + _loc2_ * ((0xFF00 & this.endColor) >> 8));
      this.ct.blueOffset = Math.floor(_loc3_ * (this.startColor & 0xFF) + _loc2_ * (this.endColor & 0xFF));
      this.bar.transform.colorTransform = this.ct;
      this.stub.transform.colorTransform = this.ct;
   }
}
