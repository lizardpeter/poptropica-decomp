class Crane extends MovieClip
{
   var curBeam;
   var curState;
   var curTarget;
   var holdDepth;
   var hook;
   var onEnterFrame;
   var panClip;
   var rope;
   var top;
   var user;
   var vx;
   var vy;
   var ymin;
   var zombie;
   var MOVING = 1;
   var TARGETING = 2;
   var LIFTING = 3;
   var beamDy = -70;
   var pan_dy = 40;
   var xmin = 2620;
   var xmax = 3738;
   var ymax = 1711;
   var vxMax = 12;
   var vyMax = 10;
   function Crane()
   {
      super();
      this.ymin = this.top._y + this.top._height + this.hook._height + 20;
      _root.convertToBitmap(this.top);
      _root.convertToBitmap(this.hook.vector);
      this.curBeam = this.curTarget = null;
      this.vx = this.vy = 0;
      this.curState = this.MOVING;
      this.drawRope();
   }
   function init(u, zom)
   {
      this.user = u;
      this.zombie = zom;
      this.panClip = this._parent.createEmptyMovieClip("cranePan",this._parent.getNextHighestDepth());
      this.panClip._x = this._x;
      this.panClip._y = this._y + this.hook._y + this.pan_dy;
      this.holdDepth = this._parent.getNextHighestDepth();
      this.swapDepths(this.holdDepth + 20);
   }
   function doStart()
   {
      this._parent.panChar = this.panClip;
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      this._parent.panChar = this._parent.char;
      delete this.onEnterFrame;
   }
   function clickBeam(b)
   {
      if(this.curBeam == null)
      {
         if(b.myBeam == null)
         {
            return undefined;
         }
      }
      else if(b.myBeam != null)
      {
         return undefined;
      }
      this.curTarget = b;
      this.curState = this.TARGETING;
   }
   function doUpdate()
   {
      if(this.curState == this.MOVING)
      {
         this.move();
      }
      else if(this.curState == this.TARGETING)
      {
         this.target();
      }
      else if(this.curState == this.LIFTING)
      {
         this.lift();
      }
      this._x += this.vx;
      this.hook._y += this.vy;
      this.panClip._x = this._x;
      this.panClip._y = this._y + this.hook._y + this.pan_dy;
      if(this.curBeam != null)
      {
         this.moveBeam();
      }
      this.drawRope();
   }
   function moveBeam()
   {
      var _loc4_ = this.curBeam.objs;
      this.curBeam._x = this._x;
      this.curBeam._y = this._y + this.hook._y + this.beamDy;
      var _loc2_;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc2_._x = this.curBeam._x + _loc2_.dx;
         _loc2_._y = this.curBeam._y + _loc2_.dy;
         _loc3_ = _loc3_ - 1;
      }
      if(this.zombie.currentHit == this.curBeam)
      {
         this.zombie.maxUp = this.zombie.maxDown = this.zombie._y = this.curBeam._y;
         this.zombie._x += this.vx;
         this.zombie.maxLeft += this.vx;
         this.zombie.maxRight += this.vx;
      }
   }
   function move()
   {
      var _loc3_ = this._parent._xmouse;
      if(_loc3_ < this.xmin)
      {
         _loc3_ = this.xmin;
      }
      else if(_loc3_ > this.xmax)
      {
         _loc3_ = this.xmax;
      }
      var _loc2_ = this._ymouse;
      if(_loc2_ < this.ymin)
      {
         _loc2_ = this.ymin;
      }
      else if(_loc2_ > this.ymax)
      {
         _loc2_ = this.ymax;
      }
      _loc3_ -= this._x;
      _loc2_ -= this.hook._y - 60;
      this.calcVx(_loc3_);
      this.calcVy(_loc2_);
   }
   function target()
   {
      var _loc3_ = this.curTarget._x - (this._x + this.hook._x);
      this.calcVx(_loc3_);
      var _loc2_ = this.curTarget._y - this.beamDy - (this._y + this.hook._y);
      this.calcVy(_loc2_);
      if(Math.abs(_loc3_) <= 1 && Math.abs(_loc2_) <= 1)
      {
         this.hook._y += _loc2_;
         if(this.curBeam != null)
         {
            this.drop();
         }
         else
         {
            this.pickup();
         }
      }
   }
   function drop()
   {
      this.curBeam.swapDepths(this.curBeam.saveDepth);
      var _loc4_ = this.curBeam.objs;
      var _loc2_;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc4_.swapDepths(_loc4_.saveDepth);
         _loc2_._x = this.curBeam._x + _loc2_.dx;
         _loc2_._y = this.curBeam._y + _loc2_.dy;
         _loc3_ = _loc3_ - 1;
      }
      this.curTarget.myBeam = this.curBeam;
      this.curBeam._x = this.curTarget._x;
      this.curBeam._y = this.curTarget._y;
      this.curTarget = this.curBeam = null;
      this.vx = this.vy = 0;
      this.curState = this.LIFTING;
      this.user.beamDropped();
   }
   function pickup()
   {
      this.curBeam = this.curTarget.myBeam;
      this.curTarget.myBeam = null;
      this.vx = this.vy = 0;
      this.curState = this.LIFTING;
      this.user.beamPicked();
   }
   function lift()
   {
      var _loc5_ = this.target._y - 150 - (this._y + this.hook._y);
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(Math.abs(_loc5_) <= 2)
      {
         this.hook._y += _loc5_;
         this.curState = this.MOVING;
         if(this.curBeam != null)
         {
            this.curBeam.saveDepth = this.curBeam.getDepth();
            this.curBeam.swapDepths(this.holdDepth);
            _loc4_ = this.curBeam.objs;
            _loc2_ = _loc4_.length - 1;
            while(_loc2_ >= 0)
            {
               _loc3_ = _loc4_[_loc2_];
               _loc3_.saveDepth = _loc3_.getDepth();
               _loc3_.swapDepths(this.holdDepth + _loc2_ + 1);
               _loc2_ = _loc2_ - 1;
            }
         }
      }
      else
      {
         this.calcVy();
      }
   }
   function calcVy(dy)
   {
      var _loc2_;
      if(Math.abs(dy) < 2 * this.vyMax)
      {
         _loc2_ = dy / 4;
      }
      else if(dy < 0)
      {
         _loc2_ = - this.vyMax;
      }
      else
      {
         _loc2_ = this.vyMax;
      }
      this.vy += (_loc2_ - this.vy) / 4;
   }
   function hasBeam()
   {
      return this.curBeam != null;
   }
   function calcVx(dx)
   {
      var _loc2_;
      if(Math.abs(dx) < 2 * this.vxMax)
      {
         _loc2_ = dx / 4;
      }
      else if(dx < 0)
      {
         _loc2_ = - this.vxMax;
      }
      else
      {
         _loc2_ = this.vxMax;
      }
      this.vx += (_loc2_ - this.vx) / 4;
   }
   function drawRope()
   {
      var _loc2_ = this.hook._y - this.hook._height + 6 - this.rope._y;
      this.rope.clear();
      this.rope.lineStyle(5,2631968,100);
      this.rope.moveTo(0,0);
      this.rope.lineTo(0,_loc2_);
      this.rope.lineStyle(4,5066557,100);
      this.rope.moveTo(0,0);
      this.rope.lineTo(0,_loc2_);
   }
   function setUser(u)
   {
      this.user = u;
   }
}
