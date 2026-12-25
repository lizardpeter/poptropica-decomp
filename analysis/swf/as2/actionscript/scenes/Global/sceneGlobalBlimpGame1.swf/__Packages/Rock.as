class Rock
{
   var mClip;
   var mContainer;
   var mFalling;
   var mID;
   var mVelocity;
   var MAX_VELOCITY = 20;
   var FRICTION = 0.99;
   var GRAVITY = 1;
   function Rock(container, clip)
   {
      trace("Rock :: new Rock : " + arguments);
      this.mContainer = container;
      this.mClip = clip;
      this.mVelocity = new flash.geom.Point(0,0);
      this.mFalling = false;
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this.mClip.removeMovieClip();
      this.mContainer = null;
      this.mClip = null;
   }
   function toString()
   {
      return "rock";
   }
   function update(targetPosition)
   {
      if(this.mFalling)
      {
         this.mClip._x += this.mVelocity.x;
         this.mClip._y += this.mVelocity.y;
         if(this.mVelocity.y < this.MAX_VELOCITY)
         {
            this.mVelocity.y += this.GRAVITY;
         }
         this.mVelocity.x *= this.FRICTION;
         this.mVelocity.y *= this.FRICTION;
      }
      else
      {
         this.mClip._x = targetPosition.x;
         this.mClip._y = targetPosition.y;
      }
   }
   function reset()
   {
      this.mVelocity = new flash.geom.Point(0,0);
      this.mFalling = false;
   }
   function getClip()
   {
      return this.mClip;
   }
   function isDropping()
   {
      return this.mFalling;
   }
   function drop(velocity)
   {
      if(!this.mFalling)
      {
         this.mVelocity.x = velocity.x * 2;
         this.mVelocity.y = velocity.y * 2;
         this.mFalling = true;
      }
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function get position()
   {
      return new flash.geom.Point(this.mContainer._x + this.mClip._x,this.mContainer._y + this.mClip._y);
   }
   function checkHits(clip)
   {
      return clip.hitTest(this.mClip);
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
      clip = null;
   }
}
