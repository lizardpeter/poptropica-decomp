class Train extends MovieClip
{
   function Train()
   {
      super();
   }
   function init(platList, lightList) /*: 5 4 3 */
   {
      _root.convertToBitmap(this.vector);
      this.lights = lightList;
      this.plats = platList;
      this.initWheels();
      this.initPlats();
      this.initLights();
      this.vx = 0;
   }
   function doHide()
   {
      var _loc2_ = undefined;
      for(var _loc3_ = this.plats.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.plats[_loc3_];
         _loc2_._visible = false;
         delete _loc2_.id;
      }
      for(_loc3_ = this.lights.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.lights[_loc3_];
         _loc2_._visible = false;
      }
      this._visible = false;
   }
   function initPlats()
   {
      var _loc2_ = undefined;
      for(var _loc3_ = this.plats.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.plats[_loc3_];
         _loc2_.dx = _loc2_._x - this._x;
         _loc2_.dy = _loc2_._y - this._y;
         _loc2_._alpha = 0;
      }
   }
   function initLights()
   {
      var _loc2_ = undefined;
      for(var _loc3_ = this.lights.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.lights[_loc3_];
         _loc2_.dx = _loc2_._x - this._x;
         _loc2_.dy = _loc2_._y - this._y;
      }
   }
   function initWheels()
   {
      var _loc3_ = 0;
      var _loc2_ = this["wheel" + _loc3_];
      if(_loc2_ == null)
      {
         return;
      }
      this.wheels = [];
      do
      {
         this.wheels.push(_loc2_);
         _loc3_++;
         _loc2_ = this["wheel" + _loc3_];
      }
      while(_loc2_ != null);
      this.radius = this.wheels[0]._width / 2;
   }
   function setLoc(nx)
   {
      this._x = nx;
      this.updatePlats();
   }
   function rollTo(xtarget)
   {
      this.tx = xtarget;
      this.onEnterFrame = this.doRoll;
   }
   function doRoll()
   {
      var _loc2_ = this.tx - this._x;
      if(Math.abs(_loc2_) < 1)
      {
         this.vx = 0;
         delete this.onEnterFrame;
         this.moveFunc();
         this._x = this.tx;
      }
      else if(Math.abs(_loc2_) < 100)
      {
         _loc3_ = _loc2_ / 10;
         this.vx += (_loc3_ - this.vx) / 4;
      }
      else if(_loc2_ > 0)
      {
         this.vx += 0.1;
      }
      else
      {
         this.vx -= 0.1;
      }
      this._x += this.vx;
      this.updatePlats();
      this.updateWheels();
   }
   function updatePlats()
   {
      var _loc2_ = undefined;
      for(var _loc3_ = this.plats.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.plats[_loc3_];
         _loc2_._x = this._x + _loc2_.dx;
         _loc2_._y = this._y + _loc2_.dy;
      }
      for(_loc3_ = this.lights.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.lights[_loc3_];
         _loc2_._x = this._x + _loc2_.dx;
         _loc2_._y = this._y + _loc2_.dy;
      }
   }
   function updateWheels()
   {
      var _loc4_ = this.vx / this.radius * 57.29577951308232;
      var _loc3_ = undefined;
      for(var _loc2_ = this.wheels.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = this.wheels[_loc2_];
         _loc3_._rotation += _loc4_;
      }
   }
}
