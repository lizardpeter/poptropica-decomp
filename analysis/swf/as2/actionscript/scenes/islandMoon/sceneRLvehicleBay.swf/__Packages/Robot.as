class Robot extends MovieClip
{
   var arm0;
   var arm1;
   var arm2;
   var arm3;
   var curArm;
   var gAngle;
   var gx;
   var moving;
   var onEnterFrame;
   var onPress;
   var onRollOver;
   var parts;
   var targetFunction;
   var vx;
   var wheel0;
   var wheel1;
   var DEG_PER_RAD = 57.29577951308232;
   var RAD_PER_DEG = 0.017453292519943295;
   var xmin = 216;
   var xmax = 1100;
   var vmax = 12;
   function Robot()
   {
      super();
      this.moving = false;
      this.vx = 0;
      this.initArm();
   }
   function init(active, pressFunc)
   {
      this.onPress = pressFunc;
      this.onRollOver = _root.useArrow;
      if(active == true)
      {
         this.activate();
      }
      else
      {
         this.targetFunction = this.findRobot;
      }
   }
   function activate()
   {
      _root.takeClick._visible = false;
      this.targetFunction = this.sayTricked;
      delete this._parent.char.sayFunction;
      this.vx = this.vmax;
      this.gx = this._x + 600;
      this.onEnterFrame = this.doUpdate;
   }
   function sayTricked()
   {
      _root.manualSay(this._parent.char,"I\'ve been tricked! Salerno\nattached the locator device\nto this robot.");
   }
   function findRobot()
   {
      _root.takeClick._visible = true;
      this._parent.char.sayFunction = mx.utils.Delegate.create(this,this.activate);
      _root.manualSay(this._parent.char,"I\'ve got you now!");
   }
   function doUpdate()
   {
      if(this.curArm != null)
      {
         if(Math.abs(this.gAngle - this.curArm._rotation) <= 2)
         {
            this.curArm._rotation = this.gAngle;
            this.curArm = null;
         }
         else if(this.gAngle > this.curArm._rotation)
         {
            this.curArm._rotation += 2;
         }
         else
         {
            this.curArm._rotation -= 2;
         }
         this.updateArm();
      }
      else if(Math.random() < 0.4)
      {
         this.curArm = this.parts[Math.floor(this.parts.length * Math.random())];
         this.gAngle = this.curArm.minAngle + Math.random() * (this.curArm.maxAngle - this.curArm.minAngle);
      }
      var _loc2_;
      var _loc3_;
      if(this.moving == true)
      {
         _loc2_ = this.gx - this._x;
         if(Math.abs(_loc2_) < Math.abs(this.vx))
         {
            this.vx = 0;
            this.moving = false;
            return undefined;
         }
         if(Math.abs(_loc2_) < 100)
         {
            _loc3_ = this.vmax / 100 * _loc2_;
            if(_loc3_ > this.vx)
            {
               this.vx++;
            }
            else
            {
               _loc3_ = _loc3_ - 1;
            }
         }
         else
         {
            if(_loc2_ > 0)
            {
               this.vx++;
            }
            else
            {
               this.vx--;
            }
            if(Math.abs(this.vx) > this.vmax)
            {
               this.vx = this.vmax * this.vx / Math.abs(this.vx);
            }
         }
         this._x += this.vx;
         this.wheel0._rotation += this.vx / (this.wheel0._width / 2);
         this.wheel1._rotation += this.vx / (this.wheel1._width / 2);
      }
      else if(Math.random() < 0.05)
      {
         this.moving = true;
         this.gx = this.xmin + Math.random() * (this.xmax - this.xmin);
      }
   }
   function updateArm()
   {
      var _loc2_ = this.parts[0];
      var _loc6_ = _loc2_._x;
      var _loc5_ = _loc2_._y;
      var _loc4_ = this.RAD_PER_DEG * _loc2_._rotation;
      var _loc3_ = 1;
      while(_loc3_ < this.parts.length)
      {
         _loc2_ = this.parts[_loc3_];
         _loc2_._x = _loc6_ + _loc2_.dist * Math.sin(_loc4_);
         _loc2_._y = _loc5_ - _loc2_.dist * Math.cos(_loc4_);
         _loc6_ = _loc2_._x;
         _loc5_ = _loc2_._y;
         _loc4_ = this.RAD_PER_DEG * _loc2_._rotation;
         _loc3_ = _loc3_ + 1;
      }
   }
   function initArm()
   {
      this.parts = [];
      var _loc3_ = 0;
      var _loc2_ = this["arm" + _loc3_];
      var _loc5_;
      var _loc4_;
      var _loc7_;
      var _loc6_;
      while(_loc2_ != null)
      {
         this.parts.push(_loc2_);
         if(_loc3_ > 0)
         {
            _loc5_ = _loc2_._x - _loc7_;
            _loc4_ = _loc2_._y - _loc6_;
            _loc2_.dist = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         }
         _loc7_ = _loc2_._x;
         _loc6_ = _loc2_._y;
         _loc2_ = this["arm" + (_loc3_ = _loc3_ + 1)];
      }
      this.arm0.maxAngle = 0;
      this.arm0.minAngle = -80;
      this.arm1.maxAngle = 80;
      this.arm1.minAngle = -60;
      this.arm2.maxAngle = 30;
      this.arm2.minAngle = -30;
      this.arm3.maxAngle = 30;
      this.arm3.minAngle = 30;
      _loc3_ = this.parts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.parts[_loc3_];
         _loc2_._rotation = _loc2_.minAngle + Math.random() * (_loc2_.maxAngle - _loc2_.minAngle);
         _loc3_ = _loc3_ - 1;
      }
      this.updateArm();
   }
}
