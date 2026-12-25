class DepthMgr
{
   var scene;
   static var Inst;
   var ForeDepth = 100000;
   var MidDepth = 10000;
   var BackDepth = 100;
   function DepthMgr(sc)
   {
      Inst = this;
      this.scene = sc;
   }
   function getYDepth(y)
   {
      var _loc2_ = this.MidDepth + Math.floor(y);
      while(this.scene.getInstanceAtDepth(_loc2_) != null)
      {
         _loc2_ = _loc2_ + 1;
      }
      return _loc2_;
   }
   function getBackDepth()
   {
      if(this.scene.getInstanceAtDepth(this.BackDepth) != null)
      {
         _root.trc("overwriting: " + this.scene.getInstanceAtDepth(this.BackDepth));
      }
      return this.BackDepth++;
   }
   function getHighDepth()
   {
      var _loc3_ = this.ForeDepth;
      while(this.scene.getInstanceAtDepth(_loc3_ = _loc3_ - 1) != null)
      {
      }
      if(this.scene.getInstanceAtDepth(_loc3_) != null)
      {
         _root.trc("overwriting: " + this.scene.getInstanceAtDepth(this.ForeDepth));
      }
      return _loc3_;
   }
   function getForeDepth()
   {
      if(this.scene.getInstanceAtDepth(this.ForeDepth) != null)
      {
         _root.trc("overwriting: " + this.scene.getInstanceAtDepth(this.ForeDepth));
      }
      return this.ForeDepth++;
   }
}
