class OilBottle extends Entity
{
   var H;
   var W;
   var _height;
   var _rotation;
   var _width;
   var _x;
   var _y;
   var basey;
   var drops;
   var hittable;
   var onEnterFrame;
   var radius;
   var spill;
   var timer;
   static var DRIP_WAIT = 31;
   var omega = 0;
   function OilBottle()
   {
      super();
      this.basey = this._y;
      this.hittable = true;
   }
   function init()
   {
      super.init();
      this.W = this._width;
      this.H = this._height;
      this.radius = this.W / 2;
      this.spill = Entity.CurScene.oilSpill;
   }
   function doHit(char)
   {
      var _loc4_ = char._x - this._x;
      if(char.speed < -2 || _loc4_ > this.W)
      {
         return false;
      }
      if(_loc4_ < (- (this.W + char._width)) / 2)
      {
         return false;
      }
      var _loc3_ = char._y - this.basey;
      if(_loc3_ > 2 || _loc3_ < - this._height)
      {
         return false;
      }
      char._x = this._x - this.radius;
      this.omega += 0.3 + char.speed / 12;
      char.speed = 0;
      char.pushRight = true;
      this.onEnterFrame = this.doRotate;
      return false;
   }
   function doRotate()
   {
      this._rotation += this.omega;
      if(this._rotation >= 90)
      {
         delete this.onEnterFrame;
         this.doSpill();
         return undefined;
      }
      var _loc3_ = Entity.RAD_PER_DEG * this._rotation;
      var _loc4_ = Math.cos(_loc3_);
      var _loc2_ = Math.sin(_loc3_);
      if(_loc3_ > 0)
      {
         this.omega += (this.H * _loc2_ / 2 - this.W * _loc4_) / 100;
         this._y = this.basey - this.radius * _loc2_;
      }
      else
      {
         this.omega += (this.W * _loc4_ + this.H * _loc2_ / 2) / 100;
         this._y = this.basey + this.radius * _loc2_;
      }
      this.omega *= 0.94;
      if(Math.abs(this._rotation) <= 1 && Math.abs(this.omega) <= 1)
      {
         this.omega = this._rotation = 0;
         delete this.onEnterFrame;
      }
   }
   function doSpill()
   {
      Entity.Char.avatar.FunBrain_so.data.shrinkSpilledOil = true;
      this.hittable = false;
      this.omega = 0;
      this.timer = 0;
      this.drops = [];
      this._rotation = 90;
      this._y = this.basey - this.radius;
      this.spill._visible = true;
      Entity.CurScene.catDish.doOil();
      this.onEnterFrame = this.doDrip;
   }
   function doDrip()
   {
      if(this.spill._width < 2000)
      {
         this.spill._width += 2;
         if(this.timer++ % DRIP_WAIT == 0)
         {
            this.addDrop();
         }
      }
      else if(this.drops.length == 0)
      {
         delete this.onEnterFrame;
         return undefined;
      }
      var _loc2_;
      var _loc3_ = this.drops.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.drops[_loc3_];
         _loc2_._y += _loc2_.vy;
         _loc2_.vy = 0.94 * (_loc2_.vy + 1.5);
         _loc3_ = _loc3_ - 1;
      }
      _loc2_ = this.drops[0];
      if(_loc2_._y + 4 >= this.spill._y)
      {
         this.drops.shift();
         _loc2_.removeMovieClip();
      }
   }
   function addDrop()
   {
      var _loc3_ = Entity.CurScene.getNextHighestDepth();
      var _loc2_ = Entity.CurScene.attachMovie("OilDrop","drip" + _loc3_,_loc3_);
      _loc2_._x = this._x + this.H - _loc2_._width / 2;
      _loc2_._y = this._y + this.W - 32;
      _loc2_.vy = 0;
      this.drops.push(_loc2_);
   }
}
