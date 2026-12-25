class HitGrid extends MovieClip
{
   var boulders;
   var char;
   var onEnterFrame;
   var platforms;
   var DEG_PER_RAD = 57.29577951308232;
   var RAD_PER_DEG = 0.017453292519943295;
   var xmin = 200;
   var xmax = 2435;
   var gravity = 1.5;
   var damp = 0.98;
   function HitGrid()
   {
      super();
   }
   function init()
   {
      this.char = Boulder.char = _root.camera.scene.char;
      Boulder.grid = this;
      this.boulders = [];
      this.initPlats();
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc5_;
      var _loc4_ = this.boulders.length - 1;
      var _loc3_;
      while(_loc4_ >= 0)
      {
         _loc2_ = this.boulders[_loc4_];
         this.testChar(_loc2_);
         _loc2_.falling = true;
         _loc3_ = this.platforms.length - 1;
         while(_loc3_ >= 0)
         {
            this.testHit(_loc2_,this.platforms[_loc3_]);
            _loc3_ = _loc3_ - 1;
         }
         if(_loc2_.falling == true)
         {
            _loc2_.vy = this.damp * (_loc2_.vy + this.gravity);
         }
         else
         {
            _loc2_.vy *= this.damp;
            if(Math.abs(_loc2_.vy) < 2)
            {
               _loc2_.vy = 0;
            }
         }
         _loc2_.vx *= this.damp;
         _loc2_._rotation += this.DEG_PER_RAD * (_loc2_.vx / _loc2_.radius);
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_._x > this.xmax)
         {
            _loc2_._x = this.xmax;
            _loc2_.vx *= -0.5;
         }
         else if(_loc2_._x < this.xmin)
         {
            _loc2_._x = this.xmin;
            _loc2_.vx *= -0.5;
         }
         _loc4_ = _loc4_ - 1;
      }
   }
   function testHit(b, p)
   {
      var _loc7_ = b._x - p._x;
      var _loc6_ = b._y - p._y;
      var _loc8_ = _loc7_ * p.cos + _loc6_ * p.sin;
      if(Math.abs(_loc8_) > p.radius)
      {
         return null;
      }
      var _loc4_ = _loc7_ * p.sin - _loc6_ * p.cos;
      if(Math.abs(_loc4_) > b.radius)
      {
         return null;
      }
      var _loc5_ = b.vx * p.sin - b.vy * p.cos;
      b.falling = false;
      if(p.gridFunc != null)
      {
         p.gridFunc(b);
      }
      b.vx *= this.damp;
      b.vy *= this.damp;
      if(Math.abs(b.vx) < 0.15)
      {
         b.vx = 0;
      }
      if(_loc5_ * _loc4_ >= 0)
      {
         return null;
      }
      if(_loc4_ >= 0)
      {
         b._x -= (_loc4_ - b.radius + 1) * p.sin;
         b._y += (_loc4_ - b.radius + 1) * p.cos;
      }
      else
      {
         b._x -= (_loc4_ + b.radius - 1) * p.sin;
         b._y += (_loc4_ + b.radius - 1) * p.cos;
      }
      if(Math.abs(_loc5_) > 2)
      {
         b.vx -= 1.1 * _loc5_ * p.sin;
         b.vy += 1.1 * _loc5_ * p.cos;
      }
      else
      {
         b.vx -= 1 * _loc5_ * p.sin;
         b.vy += 1 * _loc5_ * p.cos;
      }
   }
   function testChar(b)
   {
      var _loc3_ = this.char._x - b._x;
      if(Math.abs(_loc3_) > b.radius + 8)
      {
         return undefined;
      }
      var _loc4_ = this.char._y - b.radius - b._y;
      if(Math.abs(_loc4_) > b.radius)
      {
         return undefined;
      }
      if(_loc3_ > 0)
      {
         if(this.char.speed > b.vx)
         {
            return undefined;
         }
         this.char.pushLeft = true;
         this.char._x = b._x + (b.radius + 8);
         b.vx -= 0.2;
      }
      else
      {
         if(this.char.speed < b.vx)
         {
            return undefined;
         }
         this.char.pushRight = true;
         this.char._x = b._x - (b.radius + 8);
         b.vx += 0.2;
      }
   }
   function initPlats()
   {
      this.platforms = [];
      var _loc4_ = this._parent;
      var _loc2_;
      var _loc3_;
      for(var _loc5_ in _loc4_)
      {
         _loc2_ = _loc4_[_loc5_];
         if(typeof _loc2_ == "movieclip")
         {
            if(_loc2_.useGrid == true || _loc2_.funcName == "platformHit")
            {
               _loc3_ = _loc2_._rotation * this.RAD_PER_DEG;
            }
            else
            {
               if(_loc2_.funcName != "wallHit")
               {
                  continue;
               }
               _loc3_ = (_loc2_._rotation - 90) * this.RAD_PER_DEG;
            }
            _loc2_.radius = Math.sqrt(_loc2_._width * _loc2_._width + _loc2_._height * _loc2_._height) / 2;
            _loc2_.cos = Math.cos(_loc3_);
            _loc2_.sin = Math.sin(_loc3_);
            this.platforms.push(_loc2_);
         }
      }
   }
   function addBoulder(b)
   {
      this.boulders.push(b);
      if(this.boulders.length > 0)
      {
         this.onEnterFrame = this.doUpdate;
      }
   }
   function removeBoulder(b)
   {
      var _loc3_ = this.boulders.length - 1;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         if(this.boulders[_loc2_] == b)
         {
            this.boulders[_loc2_] = this.boulders[_loc3_];
            this.boulders.length = _loc3_;
            if(_loc3_ == 0)
            {
               delete this.onEnterFrame;
            }
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
}
