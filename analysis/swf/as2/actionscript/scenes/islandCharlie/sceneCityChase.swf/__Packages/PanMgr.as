class PanMgr
{
   var panLimit;
   function PanMgr()
   {
      this.panLimit = _root.camera._x;
   }
   function getPanLimit()
   {
      return this.panLimit;
   }
   function doStop()
   {
      this.panLimit = 1;
   }
   function doUpdate()
   {
      if(this.panLimit > 0)
      {
         return undefined;
      }
      if(_root.camera._x > this.panLimit)
      {
         _root.camera._x = this.panLimit;
      }
      else if(_root.camera._x + 60 < this.panLimit)
      {
         this.panLimit = _root.camera._x;
      }
   }
}
