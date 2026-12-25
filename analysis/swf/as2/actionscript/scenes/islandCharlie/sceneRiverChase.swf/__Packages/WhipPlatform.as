class WhipPlatform extends MovieClip
{
   var clips;
   var dtot;
   var lastx;
   var lasty;
   var onEnterFrame;
   var timer;
   var vy;
   var xmin;
   var ymin;
   static var CurWhip;
   static var MAX_SIZE = 26;
   var curSize = 12;
   function WhipPlatform()
   {
      super();
      this.timer = 200;
      this.clips = [];
   }
   function beginCreate()
   {
      this.lastx = this._xmouse;
      this.lasty = this._ymouse;
      this.dtot = 0;
      this.onEnterFrame = this.create;
   }
   function create()
   {
      if(this.curSize < MAX_SIZE)
      {
         this.curSize += 1;
      }
      var _loc7_ = this._xmouse - this.lastx;
      var _loc6_ = this._ymouse - this.lasty;
      var _loc10_ = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
      var _loc5_;
      this.dtot += _loc10_;
      if(_loc10_ < 1 || this.dtot > 200)
      {
         return undefined;
      }
      var _loc2_;
      var _loc9_ = [];
      var _loc4_ = this.createEmptyMovieClip("s" + this.getNextHighestDepth(),this.getNextHighestDepth());
      _loc4_._x = this.lastx;
      _loc4_._y = this.lasty;
      this.xmin = this.ymin = 0;
      _loc7_ /= _loc10_;
      _loc6_ /= _loc10_;
      var _loc8_ = 0.7 * this.curSize;
      var _loc11_ = Math.ceil(_loc10_ / _loc8_);
      var _loc3_ = 0;
      while(_loc3_ < _loc11_)
      {
         _loc2_ = _loc4_.attachMovie("Cream","crm" + _loc3_,_loc3_);
         _loc2_._width = _loc2_._height = this.curSize - 2 + 4 * Math.random();
         _loc5_ = -2 + 4 * Math.random();
         _loc2_._x = _loc3_ * _loc7_ * _loc8_ - _loc6_ * _loc5_;
         _loc2_._y = _loc3_ * _loc6_ * _loc8_ + _loc7_ * _loc5_;
         if(_loc2_._x - _loc2_._width / 2 < this.xmin)
         {
            this.xmin = _loc2_._x - _loc2_._width / 2;
         }
         if(_loc2_._y - _loc2_._height / 2 < this.ymin)
         {
            this.ymin = _loc2_._y - _loc2_._height / 2;
         }
         _loc9_.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      this.lastx = this._xmouse;
      this.lasty = this._ymouse;
      _loc4_ = this.bitmapClip(_loc4_,_loc9_);
      _loc4_.x0 = this._x + _loc4_._x - this.xmin;
      _loc4_.y0 = this._y + _loc4_._y - this.ymin;
      _loc4_.dx = _loc7_;
      _loc4_.dy = _loc6_;
      _loc4_.d = _loc10_;
      this.clips.push(_loc4_);
   }
   function bitmapClip(sectClip, subs)
   {
      var _loc5_;
      var _loc4_ = new flash.display.BitmapData(Math.ceil(sectClip._width),Math.ceil(sectClip._height),true,0);
      _loc4_.draw(sectClip,new flash.geom.Matrix(1,0,0,1,- this.xmin,- this.ymin));
      var _loc2_ = this.createEmptyMovieClip("bit" + this.getNextHighestDepth(),this.getNextHighestDepth());
      _loc2_.attachBitmap(_loc4_,1,null,true);
      _loc2_._x = sectClip._x + this.xmin;
      _loc2_._y = sectClip._y + this.ymin;
      _loc2_.timer = 6;
      _loc2_.onEnterFrame = this.doGrow;
      sectClip.removeMovieClip();
      return _loc2_;
   }
   function doUpdate()
   {
      if(--this.timer < 0)
      {
         return undefined;
      }
      var _loc2_;
      if(this.timer == 0)
      {
         _loc2_ = this.clips.length - 1;
         while(_loc2_ >= 0)
         {
            this.clips[_loc2_].vy = 0;
            this.clips[_loc2_].onEnterFrame = this.doFall;
            _loc2_ = _loc2_ - 1;
         }
         delete this.doUpdate;
         this.clips.length = 0;
      }
      else if(this.timer < 30 && this.clips.length > 0 && Math.random() < 0.4)
      {
         _loc2_ = Math.floor(Math.random() * this.clips.length);
         this.clips[_loc2_].vy = 0;
         this.clips[_loc2_].onEnterFrame = this.doFall;
         this.clips[_loc2_] = this.clips[this.clips.length - 1];
         this.clips.length -= 1;
      }
   }
   function endCreate()
   {
      if(this.clips == null)
      {
         return undefined;
      }
      delete this.onEnterFrame;
   }
   function testHit(char)
   {
      if(char.vSpeed < -2 || this.hitTest(char.hit) == false)
      {
         if(CurWhip == this)
         {
            this.charOff(char);
         }
         return false;
      }
      var _loc3_;
      var _loc2_ = this.clips.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.clips[_loc2_];
         if(this.hitSect(char,_loc3_) == true)
         {
            CurWhip = this;
            return true;
         }
         _loc2_ = _loc2_ - 1;
      }
      if(CurWhip == this)
      {
         this.charOff(char);
      }
      return false;
   }
   function hitSect(char, sect)
   {
      var _loc3_ = char._x - sect.x0;
      var _loc4_ = char._y - sect.y0;
      var _loc5_ = _loc3_ * sect.dx + _loc4_ * sect.dy;
      if(_loc5_ < (- char._width) / 2)
      {
         return false;
      }
      if(_loc5_ > sect.d + char._width / 2)
      {
         return false;
      }
      var _loc6_ = _loc3_ * sect.dy - _loc4_ * sect.dx;
      if(Math.abs(_loc6_) > 16)
      {
         return false;
      }
      if(Math.abs(sect.dx) < 0.01)
      {
         char.ground = char._y;
      }
      else
      {
         char._y = char.ground = sect.y0 + _loc3_ * sect.dy / sect.dx;
      }
      return true;
   }
   function charOff(char)
   {
      CurWhip = null;
      char.ground = char.baseGround;
   }
   function doDelete()
   {
      this.removeMovieClip();
   }
   function doFall()
   {
      this._y += this.vy;
      this.vy += 1.5;
      if(this._y > 620)
      {
         this.removeMovieClip();
      }
   }
   function doGrow()
   {
      this._xscale = this._yscale += 2;
      if(this.timer-- <= 0)
      {
         delete this.onEnterFrame;
      }
   }
}
