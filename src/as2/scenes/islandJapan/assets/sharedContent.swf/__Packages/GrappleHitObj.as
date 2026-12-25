class GrappleHitObj extends NinjaHitObj
{
   function GrappleHitObj(hit)
   {
      super(hit);
      var me = this;
      hit.onRelease = function()
      {
         me.doClick();
      };
      hit.onRollOver = _root.useArrow;
      this.updateFunc = this.waitFire;
   }
   function doClick()
   {
      if(GrappleHitObj.hook == null)
      {
         _loc2_ = NinjaHitObj.scene.sharedContent.getNextHighestDepth();
         GrappleHitObj.hook = NinjaHitObj.scene.sharedContent.attachMovie("GrappleHook", "ninjaGrapple", _loc2_);
      }
      else if(GrappleHitObj.hook.curHit != null)
      {
         GrappleHitObj.hook.curHit.releasePlayer();
         this.hitClip.onEnterFrame = this.hitClip.ninjaUpdate;
         return;
      }
      this.setPressFunc(this.releasePlayer);
      GrappleHitObj.hook.doThrow(NinjaHitObj.char, this);
   }
   function waitFire()
   {
      if(GrappleHitObj.hook.curHit != null)
      {
         return;
      }
      delete this.hitClip.onEnterFrame;
      this.setPressFunc(this.releasePlayer);
      GrappleHitObj.hook.doThrow(NinjaHitObj.char, this);
   }
   function startHook()
   {
      if(NinjaHitObj.curObj != null)
      {
         NinjaHitObj.curObj.releasePlayer();
         this.setPressFunc(this.releasePlayer);
      }
      NinjaHitObj.curObj = this;
      this.saveCharLoop();
   }
   function releasePlayer()
   {
      NinjaHitObj.curObj = null;
      GrappleHitObj.hook.retractHook();
      NinjaHitObj.bgPress.apply(NinjaHitObj.scene.bg);
      this.resumeCharLoop();
   }
}
