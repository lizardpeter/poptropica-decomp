class DepthMgr
{
   var ForeDepth = 100000;
   var MidDepth = 10000;
   var BackDepth = 100;
   function DepthMgr(sc)
   {
      DepthMgr.Inst = this;
      this.scene = sc;
   }
   function getYDepth(y)
   {
      for(var _loc2_ = this.MidDepth + Math.floor(y); this.scene.getInstanceAtDepth(_loc2_) != null; _loc2_++)
      {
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
      while(this.scene.getInstanceAtDepth(--_loc3_) != null)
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
