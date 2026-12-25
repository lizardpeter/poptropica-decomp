class Hook extends MovieClip
{
   var char;
   var isHeld;
   var onEnterFrame;
   var onPress;
   var onRollOver;
   var pts;
   var retracted;
   var rope;
   var sceneHook;
   var user;
   var rope_len = 460;
   var max_pts = 10;
   var seg_len = 30;
   var thickness = 6;
   var outColor = 9207382;
   var fillColor = 14731145;
   var damp = 0.8;
   var ground = 65;
   function Hook()
   {
      super();
      this.char = _root.camera.scene.char;
      this.isHeld = false;
      this.retracted = true;
   }
   function disable()
   {
      delete this.onRollOver;
      delete this.onPress;
   }
   function enable()
   {
      this.onRollOver = _root.useArrow;
      this.onPress = this.doPress;
   }
   function initHook()
   {
      var _loc3_ = _root.camera.scene;
      var _loc5_ = this.prevDepth(_loc3_,_loc3_.fg.getDepth());
      this.sceneHook = _loc3_.createEmptyMovieClip("sceneHook",_loc5_);
      var _loc6_ = new flash.display.BitmapData(Math.ceil(this._width),Math.ceil(this._height),true,0);
      _loc6_.draw(this,new flash.geom.Matrix(1,0,0,1,20,8));
      var _loc4_ = this.sceneHook.createEmptyMovieClip("bmClip",1);
      _loc4_.attachBitmap(_loc6_,1,null,true);
      _loc4_._x = -20;
      _loc4_._y = -8;
      this.sceneHook.onRollOver = _root.useArrow;
      this.sceneHook.onPress = mx.utils.Delegate.create(this,this.doPress);
      this.sceneHook._x = this._x + this._parent._x;
      this.sceneHook._y = this._parent._y;
      this.sceneHook._visible = false;
      this.rope = _loc3_.createEmptyMovieClip("sceneRope",this.prevDepth(_loc3_,_loc5_));
      this.rope._x = this._x + this._parent._x;
      this.rope._y = this._y + this._parent._y;
      this.rope._visible = false;
   }
   function doPress()
   {
      if(this.isHeld == true)
      {
         this.doDrop();
         return undefined;
      }
      var _loc3_ = this.sceneHook._x - this.char._x;
      if(Math.abs(_loc3_) < 50)
      {
         _loc3_ = this.char._y - this.sceneHook._y;
         if(Math.abs(_loc3_) < 80)
         {
            this.doGrab();
            return undefined;
         }
      }
      this.sceneHook.targetFunction = mx.utils.Delegate.create(this,this.doGrab);
      _root.camera.scene.char.clickClipTarget(this.sceneHook);
   }
   function doGrab()
   {
      var _loc2_;
      var _loc3_;
      if(this.pts == null)
      {
         this.initPts();
      }
      else
      {
         _loc3_ = this.pts.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = this.pts[_loc3_];
            _loc2_.vx = _loc2_.vy = _loc2_.x = _loc2_.y = 0;
            _loc3_ = _loc3_ - 1;
         }
      }
      if(this.retracted == true)
      {
         this.sceneHook._x = this._parent._x + this._x;
         this.sceneHook._y = this._parent._y + this._y;
         this.sceneHook._visible = true;
         this._visible = false;
      }
      this.isHeld = true;
      this.retracted = false;
      this.rope._visible = true;
      this.onEnterFrame = this.doUpdate;
   }
   function doDrop()
   {
      this.isHeld = false;
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc6_ = this.pts[0];
      var _loc8_ = this.pts.length;
      var _loc4_ = this.char._x - this.rope._x;
      var _loc3_ = this.char._y - 50 - this.rope._y;
      var _loc5_;
      if(this.isHeld == true)
      {
         _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
         if(_loc5_ > this.rope_len)
         {
            this.doDrop();
         }
         _loc2_ = this.pts[_loc8_ - 1];
         _loc2_.x = _loc4_;
         _loc2_.y = _loc3_;
         _loc2_.vx = _loc2_.vy = 0;
      }
      var _loc7_ = 1;
      while(_loc7_ < _loc8_)
      {
         _loc2_ = this.pts[_loc7_];
         _loc2_.vx *= this.damp;
         _loc2_.vy = this.damp * (_loc2_.vy + 1.5);
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         if(_loc2_.y >= this.ground)
         {
            _loc2_.y = this.ground;
            _loc2_.vy = 0;
         }
         _loc4_ = _loc2_.x - _loc6_.x;
         _loc3_ = _loc2_.y - _loc6_.y;
         _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
         if(_loc5_ <= this.seg_len)
         {
            _loc6_ = _loc2_;
         }
         else
         {
            _loc4_ *= (_loc5_ - this.seg_len) / _loc5_;
            _loc3_ *= (_loc5_ - this.seg_len) / _loc5_;
            _loc2_.vx += -0.2 * _loc4_;
            _loc2_.vy += -0.2 * _loc3_;
            _loc6_.vx += 0.2 * _loc4_;
            _loc6_.vy += 0.2 * _loc3_;
            _loc6_ = _loc2_;
         }
         _loc7_ = _loc7_ + 1;
      }
      if(_loc2_.y + this._height / 2 > this.ground)
      {
         _loc2_.y = this.ground - this._height / 2;
         _loc2_.vy = 0;
      }
      this.sceneHook._x = this.rope._x + _loc2_.x;
      this.sceneHook._y = this.rope._y + _loc2_.y;
      this.doDraw();
   }
   function retract()
   {
      if(this.retracted == true)
      {
         return undefined;
      }
      if(this.isHeld == true)
      {
         this.isHeld = false;
      }
      this.onEnterFrame = this.doRetract;
   }
   function pull(tx, ty)
   {
      if(this.retracted == true)
      {
         return undefined;
      }
      this.isHeld = false;
      var _loc3_;
      var _loc2_;
      var _loc7_;
      var _loc6_;
      var _loc5_;
      var _loc4_;
      if(tx != null)
      {
         _loc3_ = this.pts[this.pts.length - 1];
         _loc3_.x = tx - this.rope._x;
         _loc3_.y = ty - this.rope._y;
         _loc3_.vx = _loc3_.vy = 0;
         _loc4_ = this.pts.length - 2;
         while(_loc4_ > 0)
         {
            _loc2_ = this.pts[_loc4_];
            _loc7_ = _loc2_.x - _loc3_.x;
            _loc6_ = _loc2_.y - _loc3_.y;
            _loc5_ = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
            if(_loc5_ > this.seg_len)
            {
               _loc2_.x = _loc3_.x + this.seg_len * _loc7_ / _loc5_;
               _loc2_.y = _loc3_.y + this.seg_len * _loc6_ / _loc5_;
            }
            _loc3_ = _loc2_;
            _loc4_ = _loc4_ - 1;
         }
      }
      this.onEnterFrame = this.doPull;
   }
   function doRetract()
   {
      var _loc2_;
      var _loc4_ = this.pts[0];
      var _loc9_ = this.pts.length;
      var _loc6_;
      var _loc5_;
      var _loc7_;
      var _loc8_ = 0;
      var _loc3_ = 1;
      while(_loc3_ < _loc9_)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         if(_loc2_.y >= this.ground)
         {
            _loc2_.y = this.ground;
         }
         _loc6_ = _loc4_.x - _loc2_.x;
         _loc5_ = _loc4_.y - _loc2_.y;
         _loc7_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
         _loc8_ += _loc7_;
         if(_loc7_ <= 1)
         {
            _loc4_ = _loc2_;
         }
         else
         {
            _loc2_.vx = _loc6_ / 6;
            _loc2_.vy = _loc5_ / 6;
            _loc4_ = _loc2_;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc2_.y + this._height / 2 > this.ground)
      {
         _loc2_.y = this.ground - this._height / 2;
      }
      this.sceneHook._x = this.rope._x + _loc2_.x;
      this.sceneHook._y = this.rope._y + _loc2_.y;
      if(_loc8_ <= 10)
      {
         this.retractDone();
      }
      this.doDraw();
   }
   function doPull()
   {
      var _loc7_;
      var _loc2_;
      var _loc8_ = this.pts.length;
      var _loc6_;
      var _loc5_;
      var _loc4_;
      var _loc3_;
      _loc3_ = 0;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = this.pts[_loc3_];
         if(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y > 9)
         {
            break;
         }
         _loc2_.x = _loc2_.y = 0;
         _loc3_ = _loc3_ + 1;
      }
      if(_loc3_ == _loc8_)
      {
         this.doDraw();
         this.retractDone();
         return undefined;
      }
      _loc2_.x -= _loc2_.x / 4;
      _loc2_.y -= _loc2_.y / 4;
      _loc7_ = _loc2_;
      _loc3_ += 1;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.vx *= this.damp;
         _loc2_.vy = this.damp * _loc2_.vy;
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         if(_loc2_.y > this.ground)
         {
            _loc2_.y = this.ground;
            if(_loc2_.vy > 0)
            {
               _loc2_.vy = 0;
            }
         }
         _loc6_ = _loc7_.x - _loc2_.x;
         _loc5_ = _loc7_.y - _loc2_.y;
         _loc4_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
         if(_loc4_ > this.seg_len)
         {
            _loc6_ *= (_loc4_ - this.seg_len) / _loc4_;
            _loc5_ *= (_loc4_ - this.seg_len) / _loc4_;
            _loc2_.vx += 0.2 * _loc6_;
            _loc2_.vy += 0.2 * _loc5_;
            _loc7_.vx += -0.2 * _loc6_;
            _loc7_.vy += -0.2 * _loc5_;
         }
         _loc7_ = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
      this.sceneHook._x = this.rope._x + _loc2_.x;
      this.sceneHook._y = this.rope._y + _loc2_.y;
      this.doDraw();
   }
   function retractDone()
   {
      delete this.onEnterFrame;
      this.sceneHook._x = this._x + this._parent._x;
      this.sceneHook._y = this._parent._y;
      this.sceneHook._visible = false;
      this._visible = true;
      this.rope._visible = false;
      this.retracted = true;
      this.user.hookRetracted();
   }
   function doDraw()
   {
      var _loc2_;
      var _loc4_ = 0;
      var _loc3_ = 0;
      var _loc6_ = this.pts.length;
      this.rope.clear();
      this.rope.lineStyle(this.thickness + 2,this.outColor);
      this.rope.moveTo(0,0);
      var _loc5_ = 0;
      while(_loc5_ < _loc6_)
      {
         _loc2_ = this.pts[_loc5_];
         this.rope.curveTo(_loc4_,_loc3_,(_loc4_ + _loc2_.x) / 2,(_loc3_ + _loc2_.y) / 2);
         _loc4_ = _loc2_.x;
         _loc3_ = _loc2_.y;
         _loc5_ = _loc5_ + 1;
      }
      this.rope.lineTo(_loc4_,_loc3_);
      this.rope.lineStyle(this.thickness,this.fillColor);
      this.rope.moveTo(0,0);
      _loc4_ = _loc3_ = 0;
      _loc5_ = 0;
      while(_loc5_ < _loc6_)
      {
         _loc2_ = this.pts[_loc5_];
         this.rope.curveTo(_loc4_,_loc3_,(_loc4_ + _loc2_.x) / 2,(_loc3_ + _loc2_.y) / 2);
         _loc4_ = _loc2_.x;
         _loc3_ = _loc2_.y;
         _loc5_ = _loc5_ + 1;
      }
      this.rope.lineTo(_loc4_,_loc3_);
   }
   function setUser(u)
   {
      this.user = u;
   }
   function initPts()
   {
      this.pts = new Array(this.max_pts);
      var _loc2_ = 0;
      while(_loc2_ < this.max_pts)
      {
         this.pts[_loc2_] = {x:0,y:0,vx:0,vy:0};
         _loc2_ = _loc2_ + 1;
      }
   }
   function prevDepth(mc, d)
   {
      while(mc.getInstanceAtDepth(d) != null)
      {
         d = d - 1;
      }
      return d;
   }
}
