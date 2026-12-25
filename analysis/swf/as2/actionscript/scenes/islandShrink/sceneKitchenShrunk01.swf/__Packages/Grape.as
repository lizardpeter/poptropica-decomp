class Grape extends Mover
{
   var _rotation;
   var _width;
   var _x;
   var _y;
   var curHit;
   var hitResult;
   var hittable;
   var isHeld;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var radius;
   var vx;
   var vy;
   function Grape()
   {
      super();
      this.radius = this._width / 2;
      this.hittable = false;
   }
   function init()
   {
      super.init();
      this.vx = this.vy = 0;
      this.hitResult = {};
      this.isHeld = false;
      this.onRollOver = _root.useArrow;
      this.onRelease = this.doClick;
   }
   function enableClick()
   {
      this.onRollOver = _root.useArrow;
      this.onRelease = this.doClick;
   }
   function disableClick()
   {
      delete this.onRollOver;
      delete this.onRelease;
   }
   function doDisable()
   {
      this.removeFromGrid();
      this.hittable = false;
   }
   function doClick()
   {
      if(this.isHeld == true)
      {
         this.doDrop();
      }
      else
      {
         Entity.Char.clickClipTarget(this);
         this.hittable = true;
      }
   }
   function doDrop()
   {
      if(this.isHeld == false)
      {
         return undefined;
      }
      Entity.Char.avatar.FunBrain_so.data.shrinkHasGrape = this.isHeld = false;
      this.placeInGrid();
      Entity.EndCarry();
      this.onEnterFrame = this.doRoll;
   }
   function doCarry()
   {
      this.removeFromGrid();
      this.hittable = false;
      Entity.Char.avatar.FunBrain_so.data.shrinkHasGrape = this.isHeld = true;
      Entity.StartCarry(this);
      this.onEnterFrame = this.doFollow;
   }
   function doArrive()
   {
      if(Entity.StartCarry(this) == false)
      {
         return undefined;
      }
      this.hittable = false;
      Entity.Char.targetClip = null;
      Entity.Char.trackingClip = false;
      Entity.Char.avatar.FunBrain_so.data.shrinkHasGrape = this.isHeld = true;
      this.removeFromGrid();
      Entity.Char.action("place");
      this.onEnterFrame = this.doFollow;
   }
   function doHit(char)
   {
      var _loc3_ = char._x - this._x;
      var _loc2_ = char._y - this.radius - this._y;
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ > this.radius * this.radius)
      {
         return false;
      }
      if(Entity.Char.targetClip == this)
      {
         this.doArrive();
         return false;
      }
      this.hittable = false;
      return false;
   }
   function doFollow()
   {
      this._x = Entity.Char._x - 30 * Entity.Char.dir;
      this._y = Entity.Char._y - Entity.Char._height / 2;
   }
   function doRoll()
   {
      this._x += this.vx;
      this._y += this.vy;
      var _loc4_ = Entity.Grid.getObjectsX(this._x);
      var _loc3_;
      var _loc6_ = false;
      this.curHit = null;
      var _loc2_ = _loc4_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.radiusHit(this,this.radius,this.hitResult) == true)
         {
            this._x += this.hitResult.dx;
            this._y += this.hitResult.dy;
            this.vx = 0.5 * (this.vx + 1.2 * this.hitResult.fx);
            this.vy = 0.5 * (this.vy + 1.2 * this.hitResult.fy);
            this.curHit = _loc3_;
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      this.updateCells();
      if(this.curHit == null)
      {
         if(this._y + this.radius > Entity.CurScene.baseGround)
         {
            this.vy *= -0.3;
            this._y = Entity.CurScene.baseGround - this.radius;
         }
         else
         {
            this.vy += 1.5;
            this.vy *= 0.96;
            this.vx *= 0.96;
            _loc6_ = true;
         }
      }
      this._rotation += Entity.DEG_PER_RAD * this.vx / this.radius;
      var _loc5_;
      if(!_loc6_ && this.vx * this.vx + this.vy * this.vy < 4)
      {
         if(this._y > 1100)
         {
            _loc5_ = this._x;
            if(_loc5_ - 40 < Entity.CurScene.leftLimit)
            {
               _loc5_ = Entity.CurScene.leftLimit + 40;
            }
            else if(_loc5_ + 40 > Entity.CurScene.rightLimit)
            {
               _loc5_ = Entity.CurScene.rightLimit - 40;
            }
            Entity.Char.avatar.FunBrain_so.data.shrinkGrapeX = _loc5_;
            Entity.Char.avatar.FunBrain_so.data.shrinkGrapeY = this._y;
         }
         this.vx = this.vy = 0;
         delete this.onEnterFrame;
      }
   }
   function getMinX()
   {
      return this._x - this.radius;
   }
   function getMaxX()
   {
      return this._x + this.radius;
   }
}
