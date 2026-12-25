class DrainPipe extends MovieClip
{
   var char;
   var cos;
   var flow;
   var fountain;
   var mySink;
   var mySource;
   var myState;
   var omega;
   var onEnterFrame;
   var onPress;
   var onRollOver;
   var radius;
   var sin;
   var sinkCross;
   var sinkDot;
   var srcCross;
   var srcDot;
   var tRotate;
   var tX;
   var tY;
   var target;
   var vx;
   var vy;
   var DEG_PER_RAD = 57.29577951308232;
   var RAD_PER_DEG = 0.017453292519943295;
   static var STUCK = 1;
   static var FOLLOWING = 2;
   static var FALLING = 3;
   static var DROPPED = 4;
   function DrainPipe()
   {
      super();
      this.onPress = this.doClick;
      this.onRollOver = _root.useArrow;
      this.char = this._parent.char;
      this.flow = 0;
      this.myState = STUCK;
      this.radius = Math.sqrt(this._width * this._width + this._height * this._height) / 2;
   }
   function doClick()
   {
      if(this.myState == STUCK)
      {
         this.char.clickClipTarget(this.mySink);
         this.onEnterFrame = this.checkDist;
         return undefined;
      }
      if(this.myState != FOLLOWING)
      {
         this.char.clickClipTarget(this);
      }
      else
      {
         this.dropPipe();
      }
   }
   function breakPipe()
   {
      if(this.tX-- > 0)
      {
         return undefined;
      }
      this._xscale = -100;
      this.swapDepths(this._parent.getNextHighestDepth());
      _root.takeClick._visible = false;
      this.char.avatar.gotoAndPlay("stopPull");
      this.myState = FOLLOWING;
      this.onEnterFrame = this.doUpdate;
      this.fountain.setListener(this);
      this.fountain.addHit(this.mySink);
      this.mySource.setInitVelocity(14,-8);
   }
   function checkDist()
   {
      if(this.char.targetClip != this.mySink)
      {
         delete this.onEnterFrame;
         return undefined;
      }
      var _loc3_ = this.char._x - this.mySink._x;
      var _loc4_ = this.char._y - 50 - this.mySink._y;
      if(this.char.currentHit == null || Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_) > 60)
      {
         return undefined;
      }
      _root.takeClick._visible = true;
      if(_loc3_ > 0)
      {
         this.char._xscale = this.char.charScale;
      }
      else
      {
         this.char._xscale = - this.char.charScale;
      }
      this._parent.useTargetControl = false;
      this.char.charState = null;
      this.char.jumping = false;
      this.char.action("pull");
      this.char.avatar.gotoAndPlay("pull");
      this.tX = 31;
      this.onEnterFrame = this.breakPipe;
   }
   function targetFunction()
   {
      this.myState = FOLLOWING;
      this.flow = 0;
      this.onEnterFrame = this.doUpdate;
   }
   function doFollow()
   {
      this._rotation -= this._rotation / 4;
      if(this.char._xscale > 0)
      {
         this._x += (this.char._x - this._x) / 2;
      }
      else
      {
         this._x += (this.char._x - this._x) / 2;
      }
      this._y += (this.char._y - 30 - this._y) / 2;
      if(this._x <= 0)
      {
         this._x = 2;
         this.dropPipe();
      }
   }
   function dropPipe()
   {
      if(this.char.currentHit != null && this.char.currentHit.funcName == "platformHit")
      {
         this.target = this.char.currentHit;
      }
      else
      {
         this.target = this.findPlat();
      }
      if(this.target == null)
      {
         return undefined;
      }
      this.tX = Math.cos(this.RAD_PER_DEG * this.target._rotation);
      this.tY = Math.sin(this.RAD_PER_DEG * this.target._rotation);
      this.tRotate = this.target._rotation;
      this.vx = this.char.speed;
      this.vy = this.char.vSpeed;
      this.omega = 0;
      this.myState = FALLING;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.myState == FOLLOWING)
      {
         this.doFollow();
         this.cos = Math.cos(this._rotation * this.RAD_PER_DEG);
         this.sin = Math.sin(this._rotation * this.RAD_PER_DEG);
      }
      else if(this.myState == FALLING)
      {
         this.doFall();
      }
      else
      {
         this.cos = Math.cos(this._rotation * this.RAD_PER_DEG);
         this.sin = Math.sin(this._rotation * this.RAD_PER_DEG);
      }
      this.doFlow();
      this.moveClips();
   }
   function doFall()
   {
      this._x += this.vx;
      this._y += this.vy;
      if(this._x <= 0)
      {
         this.vx = 2;
         this._x = 2;
      }
      this.vx *= 0.94;
      this.vy *= 0.94;
      this._rotation += this.omega;
      this.cos = Math.cos(this._rotation * this.RAD_PER_DEG);
      this.sin = Math.sin(this._rotation * this.RAD_PER_DEG);
      var _loc2_ = this.tRotate - this._rotation;
      if(_loc2_ > 180)
      {
         _loc2_ -= 360;
      }
      else if(_loc2_ < -180)
      {
         _loc2_ += 360;
      }
      this.omega = 0.8 * (this.omega + _loc2_ / 20);
      if(this.testHit(this._x,this._y) == true)
      {
         if(Math.sqrt(this.vx * this.vx + this.vy * this.vy) < 4 && Math.abs(_loc2_) < 4)
         {
            this.pipeDropped();
         }
      }
      else
      {
         this.vy += 1.5;
      }
   }
   function testHit(px, py)
   {
      var _loc5_ = px - this.target._x;
      var _loc4_ = py - this.target._y;
      var _loc3_ = _loc5_ * this.tY - _loc4_ * this.tX;
      if(_loc3_ > 2)
      {
         return false;
      }
      var _loc2_ = this.vx * this.tY - this.vy * this.tX;
      if(_loc2_ > 0)
      {
         return true;
      }
      this._x -= _loc3_ * this.tY;
      this._y += _loc3_ * this.tX;
      this.vx -= 1.2 * _loc2_ * this.tY;
      this.vy += 1.2 * _loc2_ * this.tX;
      return true;
   }
   function findPlat()
   {
      var _loc4_;
      var _loc3_;
      var _loc7_;
      var _loc5_ = this._parent.baseGround - this._y;
      var _loc6_ = this._parent;
      var _loc2_;
      for(var _loc8_ in _loc6_)
      {
         _loc2_ = _loc6_[_loc8_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_.id != "hit" || _loc2_.funcName != "platformHit" && _loc2_.funcName != "swimHit"))
         {
            _loc4_ = this._x - _loc2_._x;
            if(Math.abs(_loc4_) <= _loc2_._width / 2)
            {
               _loc3_ = this._y - _loc2_._y + _loc4_ * Math.tan(this.RAD_PER_DEG * _loc2_._rotation);
               if(_loc3_ < 0 && - _loc3_ < _loc5_)
               {
                  _loc5_ = _loc3_;
                  _loc7_ = _loc2_;
               }
            }
         }
      }
      return _loc7_;
   }
   function pipeDropped()
   {
      this.myState = DROPPED;
      this._rotation = this.tRotate;
   }
   function moveClips()
   {
      this.mySink._x = this._x + (this.sinkDot * this.cos + this.sinkCross * this.sin);
      this.mySink._y = this._y + (this.sinkDot * this.sin - this.sinkCross * this.cos);
      this.mySource._x = this._x + (this.srcDot * this.cos + this.srcCross * this.sin);
      this.mySource._y = this._y + (this.srcDot * this.sin - this.srcCross * this.cos);
   }
   function waterHit(hit, p)
   {
      this.mySource.enable();
      this.flow += 4;
      this.onEnterFrame = this.doUpdate;
   }
   function doFlow()
   {
      if(this.flow <= 0)
      {
         this.mySource.disable();
         if(this.myState == DROPPED)
         {
            delete this.onEnterFrame;
         }
      }
      else
      {
         this.flow--;
      }
   }
   function setClips(fount, pipeSource, pipeSink)
   {
      this.fountain = fount;
      this.mySource = pipeSource;
      this.mySink = pipeSink;
      this.mySink.noSink = true;
      this.cos = Math.cos(this._rotation * this.RAD_PER_DEG);
      this.sin = Math.sin(this._rotation * this.RAD_PER_DEG);
      var _loc3_ = pipeSource._x - this._x;
      var _loc2_ = pipeSource._y - this._y;
      this.srcDot = - (_loc3_ * this.cos + _loc2_ * this.sin);
      this.srcCross = _loc3_ * this.sin - _loc2_ * this.cos;
      _loc3_ = pipeSink._x - this._x;
      _loc2_ = pipeSink._y - this._y;
      this.sinkDot = - (_loc3_ * this.cos + _loc2_ * this.sin);
      this.sinkCross = _loc3_ * this.sin - _loc2_ * this.cos;
   }
}
