class NinjaHit extends MovieClip
{
   static var RAD_PER_DEG = 0.017453292519943295;
   static var DEG_PER_RAD = 57.29577951308232;
   static var HIT_DIST = 30;
   static var SNAP_DIST = 4;
   function NinjaHit()
   {
      super();
      var _loc3_ = this._rotation * NinjaHit.RAD_PER_DEG;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
      this.r = Math.sqrt(this._height * this._height + this._width * this._width) / 2;
      this.hittable = true;
   }
   function saveCharLoop()
   {
      if(NinjaHit.char.onEnterFrame == null)
      {
         return;
      }
      NinjaHit.enterSave = NinjaHit.char.onEnterFrame;
      NinjaHit.char.onEnterFrame = null;
   }
   function resumeCharLoop()
   {
      if(NinjaHit.enterSave == null)
      {
         return;
      }
      NinjaHit.char.onEnterFrame = NinjaHit.enterSave;
      NinjaHit.enterSave = null;
   }
}
