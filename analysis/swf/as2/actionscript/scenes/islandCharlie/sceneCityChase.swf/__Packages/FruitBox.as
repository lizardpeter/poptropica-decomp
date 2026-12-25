class FruitBox extends Obstacle
{
   var _parent;
   var _x;
   var back;
   var box;
   var boxH;
   var boxR;
   var clips;
   var cos;
   var createEmptyMovieClip;
   var done;
   var getInstanceAtDepth;
   var getNextHighestDepth;
   var highx;
   var highy;
   var omega;
   var onEnterFrame;
   var onPress;
   var onRollOver;
   var pivot;
   var sin;
   var theta;
   static var rad_per_deg = 0.017453292519943295;
   static var deg_per_rad = 57.29577951308232;
   function FruitBox()
   {
      super();
      this.onRollOver = _root.useArrow;
      this.clips = [];
      this.bitmapBox();
      this.maxHits = 2;
      if(this.back != null)
      {
         this.back.dy = this.back._y - this.box._y;
      }
   }
   function doHit()
   {
      delete this.onPress;
      delete this.onRollOver;
      this.initClips();
      if(this._parent.char._x > this._x)
      {
         this.pivot = -1;
      }
      else
      {
         this.pivot = 1;
      }
      this.boxR = this.box._width / 2;
      this.boxH = this.box._height / 2;
      this.theta = 0;
      this.omega = 8 * rad_per_deg * this.pivot;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.theta += this.omega;
      this.box._rotation = deg_per_rad * this.theta;
      if(this.box._rotation <= -90 || this.box._rotation >= 90)
      {
         this.box._rotation = 90 * this.pivot;
         this.onEnterFrame = this.updateClips;
         this.updateClips();
         return undefined;
      }
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.box._x = this.boxR * this.pivot * (1 - this.cos);
      this.box._y = (- this.boxR) * Math.abs(this.sin);
      if(this.back != null)
      {
         this.back._rotation = this.box._rotation;
         this.back._x = this.box._x - this.back.dy * this.sin;
         this.back._y = this.box._y + this.back.dy * this.cos;
      }
      this.highx = 2 * this.box._x - this.pivot * this.boxR;
      this.highy = 2 * this.box._y;
      this.updateClips();
      var _loc2_;
      var _loc5_;
      var _loc4_;
      var _loc3_ = this.clips.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.clips[_loc3_];
         this.constrain(_loc2_);
         _loc5_ = _loc2_._x - this.pivot * this.boxR;
         _loc4_ = Math.sqrt(_loc5_ * _loc5_ + _loc2_._y * _loc2_._y);
         _loc2_.vx += this.sin * 0.04 * _loc4_;
         _loc2_.vy += (- this.cos) * 0.04 * _loc4_;
         _loc3_ = _loc3_ - 1;
      }
   }
   function updateClips()
   {
      var _loc2_;
      var _loc3_ = this.clips.length - 1 - this.done;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.clips[_loc3_];
         _loc2_.vy += 1.5;
         _loc2_.vx *= 0.9;
         _loc2_.vy *= 0.9;
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_._y >= _loc2_.ground)
         {
            _loc2_.vx *= 0.8;
            _loc2_.vy *= -0.5;
            _loc2_._y = _loc2_.ground;
            if(Math.sqrt(_loc2_.vx * _loc2_.vx + _loc2_.vy * _loc2_.vy) < 2)
            {
               this.done++;
               if(this.done == this.clips.length)
               {
                  delete this.onEnterFrame;
               }
               else
               {
                  this.clips[_loc3_] = this.clips[0];
                  this.clips.shift();
                  this.clips.push(_loc2_);
               }
               _loc2_.vx = _loc2_.vy = 0;
            }
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function constrain(mc)
   {
      var _loc7_ = this.cos;
      var _loc6_ = this.sin;
      var _loc5_;
      var _loc4_;
      if(this.pivot > 0)
      {
         _loc5_ = mc._x - this.boxR;
         _loc4_ = mc._y;
      }
      else
      {
         _loc5_ = mc._x - this.highx;
         _loc4_ = mc._y - this.highy;
      }
      var _loc3_ = _loc5_ * _loc7_ + _loc4_ * _loc6_ + mc._width / 2;
      if(_loc3_ > 0)
      {
         mc._x -= _loc3_ * _loc7_;
         mc._y -= _loc3_ * _loc6_;
      }
      else
      {
         if(this.pivot < 0)
         {
            _loc5_ = mc._x + this.boxR;
            _loc4_ = mc._y;
         }
         else
         {
            _loc5_ = mc._x - this.highx;
            _loc4_ = mc._y - this.highy;
         }
         _loc3_ = _loc5_ * _loc7_ + _loc4_ * _loc6_ - mc._width / 2;
         if(_loc3_ < 0)
         {
            mc._x -= _loc3_ * _loc7_;
            mc._y -= _loc3_ * _loc6_;
         }
      }
      _loc5_ = mc._x - this.box._x;
      _loc4_ = mc._y - this.box._y;
      _loc7_ = this.sin;
      _loc6_ = - this.cos;
      _loc3_ = _loc5_ * _loc7_ + _loc4_ * _loc6_ - mc._width / 2;
      if(_loc3_ < 0)
      {
         mc._x -= _loc3_ * _loc7_;
         mc._y -= _loc3_ * _loc6_;
      }
   }
   function initClips()
   {
      var _loc2_;
      var _loc3_;
      for(var _loc4_ in this)
      {
         _loc2_ = this[_loc4_];
         if(!(_loc2_ == this.box || _loc2_ == this.back || typeof _loc2_ != "movieclip"))
         {
            _loc2_.ground = -4 + 8 * Math.random() - _loc2_._height / 2;
            _loc3_ = Math.ceil(100 + 2 * _loc2_.ground);
            while(this.getInstanceAtDepth(_loc3_) != null)
            {
               _loc3_ = _loc3_ + 1;
            }
            _loc2_.swapDepths(_loc3_);
            _loc2_.vx = _loc2_.vy = 0;
            this.clips.push(_loc2_);
         }
      }
      this.done = 0;
      this.box.swapDepths(1000);
   }
   function testHit(char)
   {
      if(char.hitTest(this) != true)
      {
         return 0;
      }
      var _loc2_ = this.clips.length - 1;
      while(_loc2_ >= 0)
      {
         if(char.hitTest(this.clips[_loc2_]))
         {
            if(Math.abs(this.clips[_loc2_].vx) >= 10)
            {
               return ChaseNpc.DAZED;
            }
            return ChaseNpc.TRIPPED;
         }
         _loc2_ = _loc2_ - 1;
      }
      return 0;
   }
   function bitmapBox()
   {
      var _loc2_ = this.createEmptyMovieClip("bix",this.getNextHighestDepth());
      var _loc4_ = _loc2_.createEmptyMovieClip("mc",1);
      var _loc3_ = new flash.display.BitmapData(Math.ceil(this.box._width),Math.ceil(this.box._height),true,0);
      _loc3_.draw(this.box,new flash.geom.Matrix(1,0,0,1,this.box._width / 2,this.box._height));
      _loc4_.attachBitmap(_loc3_,1,null,true);
      _loc4_._x = (- _loc3_.width) / 2;
      _loc4_._y = - _loc3_.height;
      _loc2_._x = this.box._x;
      _loc2_._y = this.box._y;
      this.box.swapDepths(_loc2_);
      this.box.removeMovieClip();
      this.box = _loc2_;
   }
}
