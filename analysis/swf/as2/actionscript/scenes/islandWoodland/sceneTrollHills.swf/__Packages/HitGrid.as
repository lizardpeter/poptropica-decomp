class HitGrid extends MovieClip
{
   var Char;
   var NUM_BOXES;
   var boxes;
   var objects;
   var onEnterFrame;
   var xMax;
   var xMin;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var DEG_PER_RAD = 57.29577951308232;
   var BOX_HEIGHT = 600;
   function HitGrid()
   {
      super();
      this.NUM_BOXES = Math.ceil(this._parent.downLimit / this.BOX_HEIGHT);
      this.boxes = new Array(this.NUM_BOXES);
      var _loc3_ = this.boxes.length - 1;
      while(_loc3_ >= 0)
      {
         this.boxes[_loc3_] = [];
         _loc3_ = _loc3_ - 1;
      }
      this.objects = [];
      this.initHits();
      this.Char = this._parent.char;
      this.xMin = this._parent.leftLimit - 150;
      this.xMax = this._parent.rightLimit + 150;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc3_;
      var _loc4_;
      var _loc5_ = this.objects.length - 1;
      while(_loc5_ >= 0)
      {
         _loc2_ = this.objects[_loc5_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_._x < this.xMin || _loc2_._x > this.xMax)
         {
            this.removeObject(_loc2_);
            _loc2_.removeMovieClip();
         }
         else
         {
            _loc2_._rotation += DEG_PER_RAD * _loc2_.vx / _loc2_.radius;
            _loc2_.fx = _loc2_.fy = 0;
            _loc3_ = Math.floor((_loc2_._y - _loc2_.radius) / this.BOX_HEIGHT);
            _loc4_ = Math.floor((_loc2_._y + _loc2_.radius) / this.BOX_HEIGHT);
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
            }
            else if(_loc4_ >= this.NUM_BOXES)
            {
               _loc4_ = this.NUM_BOXES - 1;
            }
            while(_loc3_ <= _loc4_)
            {
               this.doHits(_loc2_,this.boxes[_loc3_++]);
            }
            if(_loc2_.fy == 0)
            {
               _loc2_.fy = 1.5;
            }
            _loc2_.vx = 0.98 * (_loc2_.vx + _loc2_.fx);
            _loc2_.vy = 0.98 * (_loc2_.vy + _loc2_.fy);
         }
         _loc5_ = _loc5_ - 1;
      }
   }
   function doHits(mc, box)
   {
      var _loc2_ = box.length - 1;
      while(_loc2_ >= 0)
      {
         mc.testHit(box[_loc2_]);
         _loc2_ = _loc2_ - 1;
      }
      if(this.Char.hurting == true || mc.hitChar == true)
      {
         return undefined;
      }
      var _loc5_ = mc._y - (this.Char._y - 50);
      if(_loc5_ >= 80)
      {
         return undefined;
      }
      var _loc6_ = mc._x - this.Char._x;
      if(Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_) < mc.radius)
      {
         this.Char.hurting = true;
         mc.hitChar = true;
         this.Char.hitChar(0.5 * DEG_PER_RAD * mc.omega,-10,0.5 * mc.vx,"ouch");
      }
   }
   function initHits()
   {
      var _loc3_ = this._parent;
      var _loc2_;
      for(var _loc4_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc4_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_.gridHit != true))
         {
            if(_loc2_.funcName == "platformHit")
            {
               this.addPlatHit(_loc2_);
            }
            else if(_loc2_.funcName == "wallHit" || _loc2_.funcName == "wallAngleHit")
            {
               this.addWallHit(_loc2_);
            }
         }
      }
   }
   function addPlatHit(p)
   {
      p.radius = Math.sqrt(p._height * p._height + p._width * p._width) / 2;
      p.cos = Math.cos(RAD_PER_DEG * p._rotation);
      p.sin = Math.sin(RAD_PER_DEG * p._rotation);
      var _loc3_ = Math.floor((p._y - p.radius * p.sin) / this.BOX_HEIGHT);
      var _loc4_ = Math.floor((p._y + p.radius * p.sin) / this.BOX_HEIGHT);
      var _loc5_;
      if(_loc4_ < _loc3_)
      {
         _loc5_ = _loc4_;
         _loc4_ = _loc3_;
         _loc3_ = _loc4_;
      }
      if(_loc3_ < 0)
      {
         _loc3_ = 0;
      }
      if(_loc4_ >= this.NUM_BOXES)
      {
         _loc4_ = this.NUM_BOXES - 1;
      }
      while(_loc3_ <= _loc4_)
      {
         this.boxes[_loc3_++].push(p);
      }
   }
   function addWallHit(w)
   {
      w.radius = Math.sqrt(w._height * w._height + w._width * w._width) / 2;
      w.cos = Math.sin(RAD_PER_DEG * w._rotation);
      w.sin = - Math.cos(RAD_PER_DEG * w._rotation);
      var _loc3_ = Math.floor((w._y - w.radius * w.sin) / this.BOX_HEIGHT);
      var _loc4_ = Math.floor((w._y + w.radius * w.sin) / this.BOX_HEIGHT);
      var _loc5_;
      if(_loc4_ < _loc3_)
      {
         _loc5_ = _loc4_;
         _loc4_ = _loc3_;
         _loc3_ = _loc4_;
      }
      if(_loc3_ < 0)
      {
         _loc3_ = 0;
      }
      if(_loc4_ >= this.NUM_BOXES)
      {
         _loc4_ = this.NUM_BOXES - 1;
      }
      while(_loc3_ <= _loc4_)
      {
         this.boxes[_loc3_++].push(w);
      }
   }
   function enable()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function disable()
   {
      delete this.onEnterFrame;
   }
   function addObject(mc)
   {
      this.objects.push(mc);
   }
   function removeObject(mc)
   {
      var _loc3_ = this.objects.length - 1;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         if(this.objects[_loc2_] == mc)
         {
            this.objects[_loc2_] = this.objects[_loc3_];
            this.objects.length = _loc3_;
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function clearObjects()
   {
      this.objects.length = 0;
   }
}
