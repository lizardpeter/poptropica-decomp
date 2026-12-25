class DepthMgr
{
   var scene;
   var ForeDepth = 12000;
   var MidDepth = 9000;
   var BackDepth = 100;
   function DepthMgr(sc)
   {
      this.scene = sc;
   }
   function getMidDepth()
   {
      return this.MidDepth++;
   }
   function getBackDepth()
   {
      return this.BackDepth++;
   }
   function getHighDepth()
   {
      var _loc2_ = this.ForeDepth;
      while(this.scene.getInstanceAtDepth(_loc2_ = _loc2_ - 1) != null)
      {
      }
      return _loc2_;
   }
   function getForeDepth()
   {
      var _loc2_ = this.ForeDepth;
      while(this.scene.getInstanceAtDepth(_loc2_ = _loc2_ + 1) != null)
      {
      }
      this.ForeDepth = _loc2_;
      return _loc2_;
   }
}
