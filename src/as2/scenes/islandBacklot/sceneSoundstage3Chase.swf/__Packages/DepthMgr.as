class DepthMgr
{
   var BTN_DEPTH = 20500;
   var TRAIN_DEPTH = 19400;
   var MID_DEPTH = 20000;
   var objDepth = 10000;
   function DepthMgr(mc)
   {
      this.scene = mc;
   }
   function getObjDepth()
   {
      var _loc2_ = this.objDepth;
      while(this.scene.getInstanceAtDepth(--_loc2_) != null)
      {
      }
      return _loc2_;
   }
   function nextHighestDepth(d)
   {
      while(this.scene.getInstanceAtDepth(++d) != null)
      {
      }
      return d;
   }
}
