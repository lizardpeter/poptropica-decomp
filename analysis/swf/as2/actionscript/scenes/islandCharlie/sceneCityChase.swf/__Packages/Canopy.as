class Canopy extends MovieClip
{
   var isHit;
   var snowClump;
   var isFixed = true;
   function Canopy()
   {
      super();
   }
   function init()
   {
      this.makeSnowClump();
   }
   function doReset()
   {
      this.isHit = false;
      if(this.snowClump != null)
      {
         this.snowClump._x = this._x;
      }
      else
      {
         this.makeSnowClump();
      }
   }
   function makeSnowClump()
   {
      var _loc3_ = DepthMgr.Inst.getBackDepth();
      var _loc2_ = this._parent.attachMovie("SnowClump","slump" + _loc3_,_loc3_);
      _loc2_._x = this._x;
      _loc2_._y = this._y + 28;
      this.snowClump = _loc2_;
   }
   function doHit(charCtrl)
   {
      this.isHit = true;
      charCtrl.vy *= 0.5;
      if(this.snowClump != null)
      {
         this.snowClump.doDrop();
         this.snowClump = null;
      }
   }
}
