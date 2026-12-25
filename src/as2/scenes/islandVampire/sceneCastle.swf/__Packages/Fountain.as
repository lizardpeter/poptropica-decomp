class Fountain extends MovieClip
{
   static var BASE_RADIUS = 4;
   var targetPower = 20;
   var power = 20;
   var color = 39423;
   var thickness = 3;
   var trans = 0.5;
   function Fountain()
   {
      super();
      this.leftStream = [];
      this.rightStream = [];
      if(Fountain.DropBitmap == null)
      {
         this.initDropBitmap();
      }
      this.drops = [];
      this.initRoof();
      this.timer = Math.floor(100 * Math.random());
      this.xmin = this.xmax = this.ymin = 0;
      this.filters = [new flash.filters.ColorMatrixFilter([1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, this.trans, 0])];
      if(Fountain.char == null)
      {
         Fountain.char = this._parent.char;
         Fountain.curHit = null;
         Fountain.fountains = [this];
      }
      else
      {
         Fountain.fountains.push(this);
      }
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      var _loc6_ = _loc4_.length;
      if(this.leftStream.length == 0 || this.timer % 3 == 0)
      {
         this.leftStream.push(this.makePoint(-Fountain.BASE_RADIUS, -1.25, -1));
         this.rightStream.push(this.makePoint(Fountain.BASE_RADIUS, 1, 1.25));
      }
      this.timer++;
      var _loc5_ = 0;
      _loc4_ = this.leftStream;
      do
      {
         if(_loc4_[0].vy > 0)
         {
            _loc4_.shift();
         }
         for(_loc3_ = _loc4_.length - 1; _loc3_ >= 0; _loc3_--)
         {
            _loc2_ = _loc4_[_loc3_];
            _loc2_.x += _loc2_.vx;
            _loc2_.y += _loc2_.vy;
            _loc2_.vy += 1.5;
         }
         _loc4_ = this.rightStream;
      }
      while(++_loc5_ < 2);
      if(this.leftStream.length > 0)
      {
         this.doDraw();
      }
      else
      {
         this.xmin += (-Fountain.BASE_RADIUS - this.xmin) / 4;
         this.xmax += (Fountain.BASE_RADIUS - this.xmax) / 4;
         this.ymin += (-Fountain.BASE_RADIUS - this.ymin) / 4;
      }
      this.doDrops();
      this.checkPlayer();
      if(this.targetPower > this.power)
      {
         this.power += 0.25;
      }
      else
      {
         this.power -= 0.25;
      }
   }
   function checkPlayer()
   {
      var _loc3_ = Fountain.char._x - this._x;
      if(Math.abs(_loc3_) > this._width / 2)
      {
         if(Fountain.curHit == this)
         {
            this.walkOff();
         }
         return;
      }
      var _loc2_ = Fountain.char._y - this._y;
      if(_loc2_ > 26 || _loc2_ < -this._height)
      {
         if(Fountain.curHit == this)
         {
            this.walkOff();
         }
         return;
      }
      if(Fountain.curHit != this)
      {
         this.walkOn();
      }
      Fountain.char.currentHit = null;
      Fountain.char.ground = this._parent.baseGround;
      Fountain.char.jumping = true;
      Fountain.char.charState = "jump";
      Fountain.char.vAccel = (0 - this.targetPower * this.targetPower / 3 - _loc2_) / 60 - Fountain.char.vSpeed / 8;
   }
   function walkOn()
   {
      Fountain.char.ground = this._parent.baseGround;
      Fountain.char.jumping = true;
      Fountain.char.charState = "jump";
      if(Fountain.char.charState != "jump")
      {
         Fountain.char.charState = "jump";
         if(Math.abs(Fountain.char.spin) > 0)
         {
            Fountain.char.avatar.gotoAndStop("spinning");
         }
         else
         {
            Fountain.char.avatar.gotoAndPlay("falling");
         }
      }
      Fountain.curHit = this;
      for(var _loc2_ = Fountain.fountains.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(Fountain.fountains[_loc2_] == this)
         {
         }
         else
         {
            Fountain.fountains[_loc2_].increase();
         }
      }
      this.decrease(3);
   }
   function walkOff()
   {
      for(var _loc2_ = Fountain.fountains.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(Fountain.fountains[_loc2_] == this)
         {
         }
         else
         {
            Fountain.fountains[_loc2_].decrease();
         }
      }
      this.increase(3);
      Fountain.char.jumping = true;
      Fountain.char.charState = "jump";
      Fountain.char.falling = true;
      Fountain.char.gotoAndPlay("falling");
      Fountain.char.ground = this._parent.baseGround;
      Fountain.char.vAccel = this._parent.gravity;
      Fountain.curHit = null;
   }
   function doDraw()
   {
      this.clear();
      this.beginFill(this.color);
      var _loc6_ = undefined;
      var _loc2_ = undefined;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      _loc6_ = this.leftStream;
      this.moveTo(-Fountain.BASE_RADIUS, 0);
      _loc5_ = _loc3_ = 0;
      for(_loc4_ = _loc6_.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc2_ = _loc6_[_loc4_];
         if(_loc2_.y > _loc3_)
         {
         }
         else
         {
            this.curveTo(_loc5_, _loc3_, (_loc2_.x + _loc5_) / 2, (_loc2_.y + _loc3_) / 2);
            _loc5_ = _loc2_.x;
            _loc3_ = _loc2_.y;
         }
      }
      this.xmin += (_loc2_.x - this.xmin) / 2;
      this.ymin += (_loc2_.y - this.ymin) / 2;
      _loc6_ = this.rightStream;
      _loc4_ = 0;
      _loc2_ = _loc6_[0];
      this.xmax += (_loc2_.x - this.xmax) / 2;
      _loc5_ = this.xmax;
      _loc3_ = this.ymin;
      this.lineTo(this.xmin, this.ymin);
      this.lineTo(_loc5_, _loc3_);
      for(_loc4_ = 1; _loc4_ < _loc6_.length; _loc4_++)
      {
         _loc2_ = _loc6_[_loc4_];
         if(_loc2_.y < _loc3_)
         {
         }
         else
         {
            this.curveTo(_loc5_, _loc3_, (_loc2_.x + _loc5_) / 2, (_loc2_.y + _loc3_) / 2);
            _loc5_ = _loc2_.x;
            _loc3_ = _loc2_.y;
         }
      }
      this.lineTo(Fountain.BASE_RADIUS, 0);
      this.endFill();
   }
   function increase(amt)
   {
      if(amt == null)
      {
         this.targetPower += 1.5;
      }
      else
      {
         this.targetPower += amt;
      }
      var _loc3_ = undefined;
      for(var _loc2_ = 1; _loc2_ < this.roof.length - 1; _loc2_++)
      {
         _loc3_ = this.roof[_loc2_];
         _loc3_._width = _loc3_._height += 2;
      }
   }
   function decrease(amt)
   {
      if(amt == null)
      {
         this.targetPower -= 1.5;
      }
      else
      {
         this.targetPower -= amt;
      }
      var _loc3_ = undefined;
      for(var _loc2_ = 1; _loc2_ < this.roof.length - 1; _loc2_++)
      {
         _loc3_ = this.roof[_loc2_];
         _loc3_._width = _loc3_._height -= 2;
      }
   }
   function doBlock()
   {
      this.clear();
      this.leftStream.length = this.rightStream.length = 0;
      if(Fountain.curHit == this)
      {
         this.walkOff();
      }
      this.power = this.targetPower = 0;
      this.ymin = -Fountain.BASE_RADIUS;
      this.xmin = -Fountain.BASE_RADIUS;
      this.xmax = Fountain.BASE_RADIUS;
      for(var _loc2_ = Fountain.fountains.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(Fountain.fountains[_loc2_] != this)
         {
            Fountain.fountains[_loc2_].increase(8);
         }
      }
      this.onEnterFrame = this.blockLoop;
   }
   function blockLoop()
   {
      this.timer++;
      this.doDrops();
   }
   function doDrops()
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      if(this.timer % 5 == 0)
      {
         _loc2_ = this.createEmptyMovieClip("drop" + this.getNextHighestDepth(), this.getNextHighestDepth());
         _loc2_.attachBitmap(Fountain.DropBitmap, 1, null, true);
         _loc2_._xscale = _loc2_._yscale = 50 + 14 * Math.random();
         _loc2_._x = (this.xmax + this.xmin) / 2 + (-0.5 + 1 * Math.random()) * (this.xmax - this.xmin);
         _loc2_._y = 0.9 * this.ymin;
         if(_loc2_._x < 0)
         {
            _loc2_.vx = -1 - 0.5 * Math.random();
         }
         else
         {
            _loc2_.vx = 1 + 0.5 * Math.random();
         }
         _loc2_.vy = -Math.sqrt(-0.15 * this.ymin) - 4 * Math.random();
         _loc2_._x -= _loc2_._width / 2;
         this.drops.push(_loc2_);
      }
      for(_loc3_ = this.drops.length - 1; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.drops[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_.vy += 1.5;
         _loc2_._xscale = _loc2_._yscale -= 1;
      }
      if(_loc2_._xscale <= 2 || _loc2_._y > 0)
      {
         _loc2_.removeMovieClip();
         this.drops.shift();
      }
      var _loc4_ = this.roof.length - 1;
      var _loc7_ = (this.xmax - this.xmin) / _loc4_;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      for(_loc3_ = _loc4_; _loc3_ >= 0; _loc3_--)
      {
         _loc2_ = this.roof[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_._x < this.xmin - 1)
         {
            _loc2_._x = this.xmin;
            _loc2_.vx = -_loc2_.vx;
         }
         else if(_loc2_._x + _loc2_._width > this.xmax + 1)
         {
            _loc2_._x = this.xmax - _loc2_._width;
            _loc2_.vx = -_loc2_.vx;
         }
         _loc6_ = _loc2_._x + _loc2_.radius - (this.xmin + _loc3_ * _loc7_);
         _loc5_ = _loc2_._y + _loc2_.radius - this.ymin;
         _loc4_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
         if(_loc4_ > _loc2_.radius)
         {
            _loc2_._x -= _loc6_;
            _loc2_._y -= _loc5_;
            _loc6_ /= _loc4_;
            _loc5_ /= _loc4_;
            _loc2_._x += _loc6_ * _loc2_.radius;
            _loc2_._y += _loc5_ * _loc2_.radius;
            _loc4_ = _loc2_.vx * _loc6_ + _loc2_.vy * _loc5_;
            _loc2_.vx -= 2 * _loc4_ * _loc6_;
            _loc2_.vy -= 2 * _loc4_ * _loc5_;
         }
      }
   }
   function initRoof()
   {
      var _loc2_ = undefined;
      this.roof = new Array(5);
      for(var _loc3_ = 0; _loc3_ < 5; _loc3_++)
      {
         _loc2_ = this.createEmptyMovieClip("drop" + _loc3_, _loc3_);
         _loc2_.attachBitmap(Fountain.DropBitmap, 1, null, true);
         _loc2_.vx = -2 - 1 * Math.random();
         _loc2_.vy = -2 - 1 * Math.random();
         if(Math.random() < 0.5)
         {
            _loc2_.vx *= -1;
         }
         if(Math.random() < 0.5)
         {
            _loc2_.vy *= -1;
         }
         _loc2_.radius = _loc2_._width / 2 - 2;
         _loc2_._x = _loc2_._y = -_loc2_.radius;
         this.roof[_loc3_] = _loc2_;
      }
      _loc2_._xscale = _loc2_._yscale = 80;
      _loc2_.radius *= 0.8;
      _loc2_ = this.roof[0];
      _loc2_._xscale = _loc2_._yscale = 80;
      _loc2_.radius *= 0.8;
   }
   function initDropBitmap()
   {
      var _loc2_ = this.attachMovie("MyDrop", "testDrop", 1);
      var _loc3_ = new flash.geom.Matrix();
      _loc3_.tx = _loc2_._width / 2;
      _loc3_.ty = _loc2_._height / 2;
      Fountain.DropBitmap = new flash.display.BitmapData(_loc2_._width, _loc2_._height, true, 0);
      Fountain.DropBitmap.draw(_loc2_, _loc3_);
      _loc2_.removeMovieClip();
   }
   function makePoint(xstart, vxmin, vxmax) /*: 9 7 4 8 */
   {
      return {x: xstart, y: 0, vx: vxmin + (vxmax - vxmin) * Math.random(), vy: -this.power + 0.5 * Math.sin(this.timer / 20)};
   }
   function enable()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function disable()
   {
      delete this.onEnterFrame;
   }
}
