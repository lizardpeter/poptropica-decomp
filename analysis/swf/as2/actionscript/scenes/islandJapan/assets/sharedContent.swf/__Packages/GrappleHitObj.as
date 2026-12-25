class GrappleHitObj extends NinjaHitObj
{
   var hitClip;
   var resumeCharLoop;
   var saveCharLoop;
   var setPressFunc;
   var updateFunc;
   static var hook;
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
      var _loc2_;
      if(hook == null)
      {
         _loc2_ = NinjaHitObj.scene.sharedContent.getNextHighestDepth();
         hook = NinjaHitObj.scene.sharedContent.attachMovie("GrappleHook","ninjaGrapple",_loc2_);
      }
      else if(hook.curHit != null)
      {
         hook.curHit.releasePlayer();
         this.hitClip.onEnterFrame = this.hitClip.ninjaUpdate;
         return undefined;
      }
      this.setPressFunc(this.releasePlayer);
      hook.doThrow(NinjaHitObj.char,this);
   }
   function waitFire()
   {
      if(hook.curHit != null)
      {
         return undefined;
      }
      delete this.hitClip.onEnterFrame;
      this.setPressFunc(this.releasePlayer);
      hook.doThrow(NinjaHitObj.char,this);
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
      hook.retractHook();
      NinjaHitObj.bgPress.apply(NinjaHitObj.scene.bg);
      this.resumeCharLoop();
   }
}
