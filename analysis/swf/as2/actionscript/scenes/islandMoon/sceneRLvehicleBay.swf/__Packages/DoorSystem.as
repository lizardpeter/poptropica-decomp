class DoorSystem
{
   var curDoor;
   var door1;
   var door2;
   var gState;
   var yMax;
   var yMin;
   static var DOOR1 = 1;
   static var DOOR2 = 2;
   function DoorSystem(d1, d2)
   {
      this.initDoors(d1,d2);
      if(this.door1._y < this.door2._y)
      {
         this.yMin = this.door1._y;
         this.yMax = this.door2._y;
         this.door1.isOpen = true;
         this.door2.isOpen = false;
         this.gState = 1;
      }
      else
      {
         this.yMin = this.door2._y;
         this.yMax = this.door1._y;
         this.door2.isOpen = true;
         this.door1.isOpen = false;
         this.gState = 2;
      }
      this.door1.num = 1;
      this.door2.num = 2;
      this.door1.id = this.door2.id = "hit";
      this.door1.funcName = this.door2.funcName = "wallHit";
      this.initMask();
   }
   function initMask()
   {
      var _loc4_ = this.door2._x - this.door1._x + 2 * this.door1._width;
      var _loc3_ = Math.ceil(this.door1._height);
      var _loc5_ = this.door1._parent;
      var _loc2_ = _loc5_.createEmptyMovieClip("mDoorMask",_loc5_.getNextHighestDepth());
      _loc2_._x = this.door1._x - this.door1._width;
      _loc2_._y = this.yMax - Math.ceil(this.door1._height / 2);
      _loc2_.beginFill(0,100);
      _loc2_.moveTo(0,0);
      _loc2_.lineTo(_loc4_,0);
      _loc2_.lineTo(_loc4_,_loc3_);
      _loc2_.lineTo(0,_loc3_);
      _loc2_.endFill();
      this.door1.setMask(_loc2_);
      this.door2.setMask(_loc2_);
   }
   function initDoors(d1, d2)
   {
      var _loc6_ = d1._parent;
      var _loc4_ = new flash.display.BitmapData(d1._width,d1._height,true,0);
      var _loc8_ = new flash.geom.Matrix(1,0,0,1,d1._width / 2,d1._height / 2);
      _loc4_.draw(d1,_loc8_);
      var _loc2_ = _loc6_.createEmptyMovieClip("d1",_loc6_.getNextHighestDepth());
      var _loc5_ = _loc2_.createEmptyMovieClip("hold",1);
      _loc5_.attachBitmap(_loc4_,1,null,true);
      _loc5_._x = (- _loc4_.width) / 2;
      _loc5_._y = (- _loc4_.height) / 2;
      _loc2_._xscale = -100;
      _loc2_._x = d1._x;
      _loc2_._y = d1._y;
      _loc2_.swapDepths(d1);
      d1.removeMovieClip();
      _loc2_._name = "door1";
      this.door1 = _loc2_;
      _loc2_ = _loc6_.createEmptyMovieClip("d2",_loc6_.getNextHighestDepth());
      _loc5_ = _loc2_.createEmptyMovieClip("hold",1);
      _loc5_.attachBitmap(_loc4_,1,null,true);
      _loc5_._x = (- _loc4_.width) / 2;
      _loc5_._y = (- _loc4_.height) / 2;
      _loc2_._x = d2._x;
      _loc2_._y = d2._y;
      _loc2_.swapDepths(d2);
      d2.removeMovieClip();
      _loc2_._name = "door2";
      this.door2 = _loc2_;
   }
   function doToggle()
   {
      if(this.curDoor.onEnterFrame != null)
      {
         delete this.curDoor.onEnterFrame;
      }
      if(this.gState & DOOR2)
      {
         this.openDoor(this.door1);
      }
      else
      {
         this.openDoor(this.door2);
      }
   }
   function closeDoor(mover)
   {
      this.curDoor = mover;
      this.curDoor.onEnterFrame = mx.utils.Delegate.create(this,this.doClose);
   }
   function openDoor(mover)
   {
      this.gState = mover.num;
      if(mover.isOpen == true)
      {
         return undefined;
      }
      var _loc3_ = mover != this.door1 ? this.door1 : this.door2;
      if(_loc3_.isOpen == true)
      {
         this.curDoor = _loc3_;
         this.curDoor.onEnterFrame = mx.utils.Delegate.create(this,this.doClose);
      }
      else
      {
         this.curDoor = mover;
         this.curDoor.isOpen = true;
         this.curDoor.onEnterFrame = mx.utils.Delegate.create(this,this.doOpen);
      }
   }
   function doOpen()
   {
      this.curDoor._y += (this.yMin - this.curDoor._y) / 8;
      if(Math.abs(this.curDoor._y - this.yMin) > 1)
      {
         return undefined;
      }
      this.curDoor._y = this.yMin;
      delete this.curDoor.onEnterFrame;
      this.curDoor._parent.openDone(this.curDoor);
   }
   function doClose()
   {
      this.curDoor._y += (this.yMax - this.curDoor._y) / 8;
      if(Math.abs(this.yMax - this.curDoor._y) > 1)
      {
         return undefined;
      }
      this.curDoor._y = this.yMax;
      this.curDoor.isOpen = false;
      delete this.curDoor.onEnterFrame;
      var _loc2_ = this.curDoor != this.door2 ? this.door2 : this.door1;
      if(this.gState & _loc2_.num)
      {
         if(_loc2_.isOpen == false)
         {
            this.openDoor(_loc2_);
         }
      }
      else if(_loc2_.isOpen == true)
      {
         this.closeDoor(_loc2_);
      }
   }
}
