class DepthMgr
{
   var ForeDepth = 64000;
   var MidDepth = 20000;
   var BackDepth = 100;
   function DepthMgr(sc)
   {
      this.scene = sc;
   }
   function getMidDepth()
   {
      var _loc2_ = this.MidDepth;
      while(this.scene.getInstanceAtDepth(++_loc2_) != null)
      {
      }
      this.MidDepth = _loc2_;
      return _loc2_;
   }
   function getBackDepth()
   {
      var _loc2_ = this.BackDepth;
      while(this.scene.getInstanceAtDepth(++_loc2_) != null)
      {
      }
      this.BackDepth = _loc2_;
      return _loc2_;
   }
   function getHighDepth()
   {
      var _loc2_ = this.ForeDepth;
      while(this.scene.getInstanceAtDepth(--_loc2_) != null)
      {
      }
      return _loc2_;
   }
   function getLowDepth()
   {
      var _loc2_ = this.MidDepth;
      while(this.scene.getInstanceAtDepth(--_loc2_) != null)
      {
      }
      return _loc2_;
   }
   function getForeDepth()
   {
      var _loc2_ = this.ForeDepth;
      while(this.scene.getInstanceAtDepth(++_loc2_) != null)
      {
      }
      this.ForeDepth = _loc2_;
      return _loc2_;
   }
   function nextHighest(d)
   {
      while(this.scene.getInstanceAtDepth(d) != null)
      {
         d++;
      }
      return d;
   }
   function nextLowest(d)
   {
      while(this.scene.getInstanceAtDepth(d) != null)
      {
         d--;
      }
      return d;
   }
}
