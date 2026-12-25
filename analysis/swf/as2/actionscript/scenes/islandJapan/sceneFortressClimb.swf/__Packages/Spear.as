class Spear extends MovieClip
{
   var halfh;
   var isLeft;
   var maxX;
   var minX;
   var myPlatform;
   var onEnterFrame;
   var size;
   var t;
   var vx;
   static var SNAP_DIST = 4;
   static var EXTEND_PCT = 0.7;
   var slowSpeed = 8;
   var fastSpeed = 40;
   var waitTime = 20;
   var hittable = true;
   function Spear()
   {
      super();
      this.size = this._width;
      this.t = 0;
      this.vx = 0;
      this.halfh = this._height / 2;
      this.myPlatform = this._parent[this._name + "Hit"];
      this.myPlatform._width = this.size;
      if(Math.abs(this._rotation) > 90)
      {
         this.isLeft = true;
         this.minX = this._x - EXTEND_PCT * this.size;
         this.maxX = this._x;
         this.myPlatform._x = this._x - this.size / 2;
      }
      else
      {
         this.isLeft = false;
         this.minX = this._x;
         this.maxX = this._x + EXTEND_PCT * this.size;
         this.myPlatform._x = this._x + this.size / 2;
      }
   }
   function init(startx, retracting)
   {
      if(startx != null)
      {
         this._x = this.minX + Math.random() * (this.maxX - this.minX);
      }
      else
      {
         this._x += startx;
      }
      if(retracting == true)
      {
         this.onEnterFrame = this.retract;
      }
      else
      {
         this.onEnterFrame = this.extend;
      }
   }
   function doHit(char)
   {
      if(char.hurting == true)
      {
         return false;
      }
      var _loc3_ = char._x - this._x;
      if(this.isLeft == false)
      {
         if(_loc3_ > this.size || _loc3_ < 0)
         {
            return false;
         }
      }
      else if(- _loc3_ > this.size || _loc3_ > 0)
      {
         return false;
      }
      var _loc4_ = char._y - this._y;
      if(_loc4_ < 30)
      {
         return false;
      }
      if(_loc4_ > 100 + this.halfh)
      {
         return false;
      }
      if(this.isLeft == false)
      {
         if(_loc3_ > this.size - char._width / 2)
         {
            char.hitChar(-6,-2,10,"pow");
            return true;
         }
      }
      else if(- _loc3_ > this.size - char._width / 2)
      {
         char.hitChar(-6,-2,-10,"pow");
         return true;
      }
      if(char.vSpeed < 0)
      {
         char.vSpeed = 0;
      }
      char._y += _loc4_ / 8;
      return true;
   }
   function retract()
   {
      if(this.isLeft == false)
      {
         this._x -= this.slowSpeed;
         if(this._x < this.minX)
         {
            this._x = this.minX;
            this.onEnterFrame = this.doWait;
         }
         this.myPlatform._x = this._x + this.size / 2;
      }
      else
      {
         this._x += this.slowSpeed;
         if(this._x > this.maxX)
         {
            this._x = this.maxX;
            this.onEnterFrame = this.doWait;
         }
         this.myPlatform._x = this._x - this.size / 2;
      }
   }
   function doWait()
   {
      if(++this.t > this.waitTime)
      {
         this.t = 0;
         this.vx = 0;
         this.onEnterFrame = this.extend;
      }
   }
   function extend()
   {
      this.vx += (this.fastSpeed - this.vx) / 8;
      if(this.isLeft == false)
      {
         this._x += this.vx;
         if(this._x > this.maxX)
         {
            this._x = this.maxX;
            this.onEnterFrame = this.retract;
         }
         this.myPlatform._x = this._x + this.size / 2;
      }
      else
      {
         this._x -= this.vx;
         if(this._x < this.minX)
         {
            this._x = this.minX;
            this.onEnterFrame = this.retract;
         }
         this.myPlatform._x = this._x - this.size / 2;
      }
   }
}
