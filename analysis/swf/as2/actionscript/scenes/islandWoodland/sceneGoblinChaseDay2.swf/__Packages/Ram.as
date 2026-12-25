class Ram extends MovieClip
{
   var backFalling;
   var backWheel;
   var broken;
   var char;
   var cos;
   var forces;
   var frontFalling;
   var frontWheel;
   var hits;
   var horse;
   var omega;
   var onEnterFrame;
   var parts;
   var platform;
   var sin;
   var vectorArt;
   var vx;
   var vy;
   var wide;
   var RAD_PER_DEG = 0.017453292519943295;
   var DEG_PER_RAD = 57.29577951308232;
   var moment = 13333333.333333334;
   function Ram()
   {
      super();
      this.wide = 0.4 * this.vectorArt._width;
      var _loc4_ = new flash.display.BitmapData(this.vectorArt._width,this.vectorArt._height,true,0);
      _loc4_.draw(this.vectorArt);
      var _loc3_ = this.createEmptyMovieClip("bitClip",1);
      _loc3_.attachBitmap(_loc4_,1,null,true);
      _loc3_._x = this.vectorArt._x;
      _loc3_._y = this.vectorArt._y;
      _loc3_.swapDepths(this.vectorArt);
      this.vectorArt.removeMovieClip();
      this.cos = 1;
      this.sin = 0;
      this.vx = this.vy = this.omega = 0;
      this.forces = {fx:0,fy:0};
      this.broken = false;
   }
   function init(wBack, wFront, plat)
   {
      this.backWheel = wBack;
      wBack.relDot = wBack._x - this._x;
      wBack.relCross = wBack._y - this._y;
      this.frontWheel = wFront;
      wFront.relDot = wFront._x - this._x;
      wFront.relCross = wFront._y - this._y;
      this.platform = plat;
      plat.relDot = plat._x - this._x;
      plat.relCross = plat._y - this._y;
      plat.rel_theta = plat._rotation - this._rotation;
      this.char = this._parent.char;
      this.horse = this._parent.horse;
      this.parts = [plat,wBack,wFront];
      this.initHits();
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.broken == false && this._x > this.horse._x - this.horse.wide - this.wide)
      {
         this.broken = true;
         this._parent.hitHorse();
         this.updateParts();
         return undefined;
      }
      this.testChar();
      this.frontFalling = this.backFalling = true;
      var _loc2_ = this.hits.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.backWheel.checkHit(this.hits[_loc2_],this.forces) == true)
         {
            this.backFalling = false;
            this.omega += this.wide * ((- this.cos) * this.forces.fy + this.sin * this.forces.fx) / this.moment;
            this.vx += this.forces.fx;
            this.vy += this.forces.fy;
            this.forces.fx = this.forces.fy = 0;
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      _loc2_ = this.hits.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.frontWheel.checkHit(this.hits[_loc2_],this.forces) == true)
         {
            this.frontFalling = false;
            this.omega += this.wide * (this.cos * this.forces.fy - this.sin * this.forces.fx) / this.moment;
            this.vx += this.forces.fx;
            this.vy += this.forces.fy;
            this.forces.fx = this.forces.fy = 0;
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      if(this._x < 302)
      {
         this._x = 302;
         if(this.vx < 0)
         {
            this.vx = -0.8 * this.vx;
         }
      }
      this._x += this.vx;
      this._y += this.vy;
      this.backWheel.vx = this.frontWheel.vx = this.vx;
      this.backWheel.vy = this.frontWheel.vy = this.vy;
      if(this.backFalling && this.frontFalling)
      {
         this.vy += 1.5;
      }
      else
      {
         this.vy += 1.5 * this.sin * this.sin;
         this.vx += 1.5 * this.sin * this.cos;
         if(this.backFalling)
         {
            this.omega -= 0.02;
         }
         else if(this.frontFalling)
         {
            this.omega += 0.02;
         }
         else if(Math.abs(this.omega) < 0.02)
         {
            this.omega = 0;
         }
      }
      this.vx *= 0.94;
      this.vy *= 0.94;
      this.omega *= 0.7;
      if(Math.abs(this.vy) < 1)
      {
         this.vy = 0;
      }
      if(Math.abs(this.vx) < 1)
      {
         this.vx = 0;
      }
      this.backWheel.doUpdate();
      this.frontWheel.doUpdate();
      this._rotation += this.DEG_PER_RAD * this.omega;
      var _loc3_ = this.RAD_PER_DEG * this._rotation;
      this.cos = Math.cos(_loc3_);
      this.sin = Math.sin(_loc3_);
      this.updateParts();
   }
   function testChar()
   {
      var _loc2_ = this.char._x - this._x;
      if(Math.abs(_loc2_) > this.wide || Math.abs(_loc2_) < 0.5 * this.wide)
      {
         return false;
      }
      var _loc3_ = this.char._y - this._y;
      if(Math.abs(_loc3_) > 60)
      {
         return false;
      }
      if(_loc2_ > 0)
      {
         this.char._x = this._x + this.wide;
         this.char.pushLeft = true;
      }
      else
      {
         this.char._x = this._x - this.wide;
         this.char.pushRight = true;
      }
      if(this._parent.sharedContent.strengthEquipped != true)
      {
         this.char.speed = 0;
         return undefined;
      }
      this.char.speed *= 0.8;
      this.vx += 0.5 * (this.char.speed - this.vx);
      return true;
   }
   function updateParts()
   {
      var _loc2_;
      var _loc3_ = this.parts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.parts[_loc3_];
         _loc2_._x = this._x + _loc2_.relDot * this.cos - _loc2_.relCross * this.sin;
         _loc2_._y = this._y + _loc2_.relDot * this.sin + _loc2_.relCross * this.cos;
         _loc3_ = _loc3_ - 1;
      }
      this.platform.speed = this.vx;
      this.platform._rotation = this._rotation + this.platform.rel_theta;
   }
   function initHits()
   {
      this.hits = [];
      var _loc4_ = this._parent;
      var _loc2_;
      var _loc7_;
      var _loc6_;
      var _loc3_;
      for(var _loc5_ in _loc4_)
      {
         _loc2_ = _loc4_[_loc5_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_.funcName != "platformHit" || _loc2_ == this.platform))
         {
            _loc3_ = this.RAD_PER_DEG * _loc2_._rotation;
            _loc2_.cos = Math.cos(_loc3_);
            _loc2_.sin = Math.sin(_loc3_);
            _loc2_.radius = _loc2_._width / _loc2_.cos / 2;
            this.hits.push(_loc2_);
         }
      }
   }
   function disable()
   {
      delete this.onEnterFrame;
   }
}
