class FollowerMine extends Mine
{
   var mFollow;
   var mTarget;
   var ACCELERATION = 0.1;
   var MAX_VELOCITY = 3;
   var mFollowActive = false;
   function FollowerMine(container, clip)
   {
      super(container,clip);
      trace("FollowerMine :: new FollowerMine : " + arguments);
      mx.events.EventDispatcher.initialize(this);
      this.mFollow = new MouseFollow(container,clip);
      this.mFollow.buildVelocity(true);
      this.mFollow.setDeadZone(0);
      this.mFollow.setAcceleration(this.ACCELERATION);
      this.mFollow.setMaxVelocity(this.MAX_VELOCITY);
      this.SPIN_ACCELERATION = 1;
   }
   function reset()
   {
      super.reset();
      this.mFollowActive = false;
   }
   function destroy()
   {
      super.destroy();
      this.mFollowActive = false;
   }
   function toString()
   {
      return "followerMine";
   }
   function setTarget(clip)
   {
      this.mFollow.setTarget(clip);
      this.mTarget = clip;
   }
   function update(cameraOffset)
   {
      super.update(cameraOffset);
      if(this.mTarget != null && this.mInPosition && this.mFollowActive)
      {
         this.mFollow.update();
      }
   }
   function checkProximity(clip)
   {
      var _loc3_ = super.checkProximity(clip);
      if(_loc3_ < 250)
      {
         this.mFollowActive = true;
      }
      return _loc3_;
   }
}
