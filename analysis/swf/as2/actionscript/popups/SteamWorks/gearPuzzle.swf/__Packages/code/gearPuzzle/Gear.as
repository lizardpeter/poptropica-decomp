class code.gearPuzzle.Gear extends MovieClip
{
   var axle;
   var clip;
   var clockWise;
   var driver;
   var driverClip;
   var driverRadius;
   var followers;
   var gearClip;
   var grab;
   var grabClip;
   var grabRadius;
   var hit;
   var hitClip;
   var onPress;
   var onRelease;
   var onRollOut;
   var onRollOver;
   var origPoint;
   var touchingGears;
   var isDriver = false;
   var movable = true;
   function Gear()
   {
      super();
      this.clip = this.gearClip;
      this.hit = this.hitClip;
      this.grab = this.grabClip;
      this.driverClip = this.driverClip;
      this.grabRadius = this.grab._width / 2;
      this.driverRadius = this.driverClip._width / 2;
      this.onPress = function()
      {
         this.Press();
      };
      this.onRelease = function()
      {
         this.Release();
      };
      this.onRollOver = function()
      {
         this.RollOver();
      };
      this.onRollOut = function()
      {
         this.RollOut();
      };
      this.origPoint = new flash.geom.Point(this._x,this._y);
      this.followers = new Array();
      this.touchingGears = new Array();
   }
   function RollOut()
   {
      if(this.movable && !this._parent.won)
      {
         _root.pointer.gotoAndStop("arrow");
      }
   }
   function RollOver()
   {
      if(this.movable && !this._parent.won)
      {
         _root.useArrow();
      }
   }
   function Press()
   {
      if(this.movable)
      {
         this.startDrag(true);
         this.swapDepths(this._parent.getNextHighestDepth());
         this._parent.takeClick.swapDepths(this);
         this.clip._alpha = 60;
      }
   }
   function checkAxle()
   {
      var _loc5_ = false;
      for(var _loc6_ in this._parent)
      {
         if(this._parent[_loc6_].axle == true)
         {
            if(this._parent[_loc6_].hitTest(this.hit))
            {
               _loc5_ = true;
               this.axle = this._parent[_loc6_];
            }
         }
      }
      var _loc3_;
      var _loc2_;
      var _loc4_;
      for(_loc6_ in this._parent)
      {
         if(this._parent[_loc6_].driverClip && this._parent[_loc6_] != this)
         {
            _loc3_ = this._parent[_loc6_]._x - this._x;
            _loc2_ = this._parent[_loc6_]._y - this._y;
            _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
            if(_loc4_ <= this._parent[_loc6_].grabRadius + this.grabRadius)
            {
               _loc5_ = false;
            }
         }
      }
      if(_loc5_ == false)
      {
         this.axle = null;
      }
      return _loc5_;
   }
   function Release()
   {
      if(this.movable)
      {
         this.stopDrag();
         this.clip._alpha = 100;
         if(this.checkAxle())
         {
            this._x = this.axle._x;
            this._y = this.axle._y;
            this._parent.updateGears(this,true);
         }
         else
         {
            this._x = this.origPoint.x;
            this._y = this.origPoint.y;
            this._parent.updateGears(this,false);
         }
         this.checkProximity();
         this._parent.checkGears();
      }
   }
   function checkProximity()
   {
      this.touchingGears = new Array();
      this.followers = new Array();
      this.driver = null;
      var _loc3_;
      var _loc2_;
      var _loc4_;
      for(var _loc5_ in this._parent)
      {
         if(this._parent[_loc5_].driverClip && this._parent[_loc5_] != this)
         {
            _loc3_ = this._parent[_loc5_]._x - this._x;
            _loc2_ = this._parent[_loc5_]._y - this._y;
            _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
            if(_loc4_ <= this._parent[_loc5_].driverRadius + this.driverRadius)
            {
               this.touchingGears.push(this._parent[_loc5_]);
            }
         }
      }
      if(this.touchingGears.length == 0)
      {
         this.driver = null;
         this.isDriver = false;
      }
   }
   function setDriver(gear)
   {
      this.checkProximity();
      this.driver = gear;
      var _loc2_ = 0;
      while(_loc2_ < this.touchingGears.length)
      {
         if(this.touchingGears[_loc2_] != this.driver)
         {
            this.isDriver = true;
            this.followers.push(this.touchingGears[_loc2_]);
            this.touchingGears[_loc2_].setDriver(this);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setRotation(rot)
   {
      if(!this.clockWise)
      {
         rot = - rot;
      }
      this._rotation = rot;
      var _loc2_;
      if(this.isDriver)
      {
         _loc2_ = 0;
         while(_loc2_ < this.followers.length)
         {
            this.followers[_loc2_].setRotation(rot);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
}
