class Cloud extends MovieClip
{
   var char;
   var control;
   var gy;
   var onEnterFrame;
   var puffs;
   var t;
   var vx;
   var vy;
   static var MAX_PUFFS = 40;
   static var BASE_DEPTH = 10000;
   var id = 1;
   function Cloud()
   {
      super();
   }
   function init()
   {
      this.t = 0;
      this.vx = 0;
      this.vy = 0;
      this.gy = this.char._y;
      this.initPuffs();
      this.control = true;
      this.onEnterFrame = this.doUpdate;
   }
   function addPuff(puff)
   {
      if(this.puffs.length >= MAX_PUFFS)
      {
         return undefined;
      }
      var _loc2_ = this._parent.makePuff(this,"p" + this.id,BASE_DEPTH + this.id + 1,true);
      _loc2_.id = this.id++;
      _loc2_._xscale = puff._xscale;
      _loc2_._yscale = puff._yscale;
      _loc2_._alpha = puff._alpha;
      _loc2_.vx = puff.vx;
      _loc2_.vy = puff.vy;
      _loc2_._x = puff._x - this._x;
      _loc2_._y = puff._y - this._y;
      _loc2_.yi = _loc2_._y;
      this.puffs.push(_loc2_);
   }
   function doUpdate()
   {
      var _loc6_;
      var _loc7_;
      if(this.control == true)
      {
         _loc6_ = this._parent._xmouse - this._x;
         _loc7_ = this._parent._ymouse - (this._y - 40);
         this.vx += _loc6_ / 100;
         this.vy += _loc7_ / 100;
         this.t += 0.1;
         this.char._y = this.gy + 10 * Math.sin(this.t);
         this.vx *= 0.9;
         this.vy *= 0.9;
      }
      this._x += this.vx;
      this._y += this.vy;
      if(_loc6_ < 0)
      {
         this.char._xscale = this.char.charScale;
      }
      else
      {
         this.char._xscale = - this.char.charScale;
      }
      var _loc2_;
      var _loc5_;
      var _loc4_;
      var _loc3_ = this.puffs.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.puffs[_loc3_];
         _loc5_ = _loc2_.vx;
         _loc4_ = _loc2_._x + _loc2_._width / 2;
         _loc2_.vx += - _loc4_ / 16;
         if(Math.abs(_loc4_) < 10 && Math.abs(_loc2_.vx) < 8)
         {
            _loc2_.vx *= 1.2;
         }
         if(_loc2_.vx * _loc5_ < 0)
         {
            if(_loc2_.vx > 0)
            {
               _loc2_.swapDepths(BASE_DEPTH - _loc2_.id);
               _loc2_._alpha = 30;
            }
            else
            {
               _loc2_.swapDepths(BASE_DEPTH + _loc2_.id);
               _loc2_._alpha = 60;
            }
         }
         _loc2_._x += _loc2_.vx;
         _loc3_ = _loc3_ - 1;
      }
   }
   function killPuffs(cnt, fadeFunc)
   {
      if(cnt > this.puffs.length)
      {
         cnt = this.puffs.length;
      }
      var _loc5_;
      var _loc4_;
      var _loc2_ = cnt;
      while(_loc2_ >= 0)
      {
         _loc4_ = Math.floor(cnt * Math.random());
         _loc5_ = this.puffs[_loc4_];
         _loc5_.vy = this.vy;
         _loc5_.onEnterFrame = fadeFunc;
         cnt = cnt - 1;
         this.puffs[_loc4_] = this.puffs[this.puffs.length - 1];
         this.puffs.length -= 1;
         _loc2_ = _loc2_ - 1;
      }
      return this.puffs.length;
   }
   function puffCount()
   {
      return this.puffs.length;
   }
   function initPuffs()
   {
      var _loc6_ = 10;
      this.puffs = new Array(10);
      var _loc2_;
      var _loc4_ = -65;
      var _loc5_ = 150 / _loc6_;
      var _loc3_ = 0;
      while(_loc3_ < _loc6_)
      {
         _loc2_ = this._parent.makePuff(this,"p" + this.id,BASE_DEPTH + this.id + 1,true);
         _loc2_.id = this.id++;
         _loc2_._x = _loc4_ - _loc2_._width / 2;
         _loc4_ += _loc5_;
         _loc2_.vy = _loc2_.vx = 0;
         if(Math.abs(_loc4_) < _loc5_)
         {
            _loc2_.vx = 8;
         }
         _loc2_.yi = _loc2_._y = this.char._y + 20 * Math.random() - _loc2_._height / 2;
         this.puffs[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
   }
}
