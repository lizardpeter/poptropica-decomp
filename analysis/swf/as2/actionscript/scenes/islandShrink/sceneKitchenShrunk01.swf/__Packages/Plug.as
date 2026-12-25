class Plug extends Mover
{
   var _height;
   var _width;
   var _x;
   var _y;
   var chord;
   var hittable;
   var isHeld;
   var isPlugged;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var vx;
   var vy;
   function Plug()
   {
      super();
   }
   function init()
   {
      super.init();
      this.vx = this.vy = 0;
      this.isHeld = this.isPlugged = this.hittable = false;
      this.chord = Entity.CurScene.chord;
      this.chord.setEndPt(this._x,this._y - this._height / 2);
      this.onRelease = this.doClick;
      this.onRollOver = _root.useArrow;
   }
   function doClick()
   {
      if(this.isHeld == false)
      {
         this.hittable = true;
         Entity.Char.clickClipTarget(this);
      }
      else
      {
         this.doDrop();
      }
   }
   function doDrop()
   {
      this.placeInGrid();
      this.isHeld = false;
      this.vx = this.vy = 0;
      this.onEnterFrame = this.doUpdate;
      Entity.EndCarry();
   }
   function doArrive()
   {
      if(Entity.StartCarry(this) == false)
      {
         return undefined;
      }
      Entity.Char.targetClip = null;
      Entity.Char.trackingClip = false;
      this.isHeld = true;
      this.hittable = false;
      this.removeFromGrid();
      Entity.Char.action("place");
      this.onEnterFrame = this.doFollow;
   }
   function doFollow()
   {
      this._x = Entity.Char._x - Entity.Char.dir * this._width / 2;
      this._y = Entity.Char._y - 40;
      this.chord.setEndPt(this._x,this._y - this._height / 2);
      var _loc2_ = this._x - this.chord._x;
      var _loc3_ = this._y - this.chord._y;
      if(_loc2_ < 0 || Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_) > 400)
      {
         this.doDrop();
         return undefined;
      }
   }
   function doHit(char)
   {
      if(char.targetClip != this)
      {
         this.hittable = false;
         return false;
      }
      var _loc4_ = char._x - this._x;
      if(Math.abs(_loc4_) > this._width / 2)
      {
         return false;
      }
      var _loc2_ = char._y - this._y;
      if(_loc2_ > 10 || _loc2_ < - this._height)
      {
         return false;
      }
      this.doArrive();
      return false;
   }
   function doUpdate()
   {
      this._x += this.vx;
      this.vx += (this.chord._x + 60 - this._x) / 80;
      this._y += this.vy;
      if(this._y >= Entity.CurScene.toasterPlatform._y)
      {
         this.vy = 0;
         this._y = Entity.CurScene.toasterPlatform._y;
         if(this._x > this.chord._x + 60)
         {
            this.vx = 0;
            delete this.onEnterFrame;
         }
      }
      else
      {
         this.vy += 1.5;
      }
      this.updateCells();
      this.chord.setEndPt(this._x,this._y - this._height / 2);
   }
   function doPlug()
   {
      this.hittable = false;
      this.isHeld = false;
      this.isPlugged = true;
      Entity.Char.action("throw");
      this.chord.setEndPt(this._x,this._y - this._height / 2);
      delete this.onRollOver;
      delete this.onRelease;
      delete this.onEnterFrame;
      Entity.EndCarry();
   }
   function getMinX()
   {
      return this._x - this._width / 2;
   }
   function getMaxX()
   {
      return this._x + this._width / 2;
   }
}
