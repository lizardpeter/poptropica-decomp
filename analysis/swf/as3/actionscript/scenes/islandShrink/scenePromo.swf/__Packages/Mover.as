class Mover
{
   var mAcceleration;
   var mAsset;
   var mGroupID;
   var mID;
   var mVelocity;
   var mFriction = 0.99;
   var GRAVITY = 0.5;
   var mLock = false;
   function Mover(asset)
   {
      this.mAsset = asset;
      this.mVelocity = new flash.geom.Point(0,0);
      this.mAcceleration = new flash.geom.Point(0,0);
      if(this.mAsset.art._totalframes > 1)
      {
         this.mAsset.art.gotoAndStop(utils.Utils.getRandomNumber(1,this.mAsset.art._totalframes + 1,Math.floor));
      }
      if(this.mAsset.art)
      {
         com.poptropica.models.PopModelConst.gameplayMC.convertToBitmap(this.mAsset.art);
      }
   }
   function update()
   {
      if(!this.mLock)
      {
         this.mAsset._x += this.mVelocity.x;
         this.mAsset._y += this.mVelocity.y;
         this.mVelocity.x *= this.mFriction;
         this.mVelocity.y *= this.mFriction;
         this.mVelocity.y += this.GRAVITY;
         if(Math.abs(this.mVelocity.x) < 0.25)
         {
            this.mVelocity.x = 0;
         }
      }
      return this.mLock;
   }
   function accelerate(x, y)
   {
      if(x == undefined)
      {
         this.mVelocity.x += x;
      }
      else
      {
         this.mVelocity.x += this.mAcceleration.x;
      }
      if(y != undefined)
      {
         this.mVelocity.y += y;
      }
      else
      {
         this.mVelocity.y += this.mAcceleration.y;
      }
   }
   function get hit()
   {
      return this.mAsset;
   }
   function set velocity(v)
   {
      if(v.x != undefined)
      {
         this.mVelocity.x = v.x;
      }
      if(v.y != undefined)
      {
         this.mVelocity.y = v.y;
      }
   }
   function get velocity()
   {
      return this.mVelocity.clone();
   }
   function set acceleration(acceleration)
   {
      if(acceleration.x != undefined)
      {
         this.mAcceleration.x = acceleration.x;
      }
      if(acceleration.y != undefined)
      {
         this.mAcceleration.y = acceleration.y;
      }
   }
   function get acceleration()
   {
      return this.mAcceleration.clone();
   }
   function get asset()
   {
      return this.mAsset;
   }
   function get position()
   {
      return new flash.geom.Point(this.mAsset._x,this.mAsset._y);
   }
   function set position(position)
   {
      if(position.x != undefined)
      {
         this.mAsset._x = position.x;
      }
      if(position.y != undefined)
      {
         this.mAsset._y = position.y;
      }
   }
   function set lock(doLock)
   {
      this.mLock = doLock;
   }
   function get lock()
   {
      return this.mLock;
   }
   function set gravity(g)
   {
      this.GRAVITY = g;
   }
   function get gravity()
   {
      return this.GRAVITY;
   }
   function set id(id)
   {
      this.mID = id;
   }
   function get id()
   {
      return this.mID;
   }
   function set groupID(id)
   {
      this.mGroupID = id;
   }
   function get groupID()
   {
      return this.mGroupID;
   }
}
