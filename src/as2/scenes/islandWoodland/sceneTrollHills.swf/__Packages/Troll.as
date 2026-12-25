class Troll extends MovieClip
{
   static var RAD_PER_DEG = 0.017453292519943295;
   static var THROW_FRAME = 26;
   static var WALK_SPEED = 8;
   static var STANDING = 1;
   static var WALKING = 2;
   static var CARRYING = 3;
   static var THROWING = 4;
   static var SUICIDE = 5;
   var throwSpeed = 30;
   var waitTime = 40;
   function Troll()
   {
      super();
      this.curState = Troll.STANDING;
      this.stop();
      this.platform = this._parent.attachMovie("PlatformHit", this._name + "p", this._parent.getNextHighestDepth());
      this.platform._x = this._x;
      this.platform._y = this._y - 2 * this._yscale;
      this.platform._width = 140;
      this.platform._alpha = 0;
   }
   function init(start_state)
   {
      if(Troll.Char == null)
      {
         Troll.Char = this._parent.char;
      }
      this.initGround();
      if(this._x > this._parent.rightLimit / 2)
      {
         this.dir = -1;
         this._xscale = -100;
      }
      else
      {
         this.dir = 1;
      }
      this.facing = this.dir;
      this.startx = this._x;
      this.starty = this._y;
      this.timer = 0;
      if(start_state != null && start_state != Troll.STANDING)
      {
         this.setState(start_state);
      }
      this.isEnabled = true;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.curState == Troll.STANDING)
      {
         if(this.timer++ == this.waitTime)
         {
            this.nextState();
            return;
         }
      }
      else if(this.curState == Troll.WALKING)
      {
         this.doWalk();
         return;
      }
      else if(this.curState == Troll.CARRYING)
      {
         this.doCarry();
         return;
      }
      else if(this.curState == Troll.THROWING)
      {
         this.doThrowing();
      }
      else if(this.curState == Troll.SUICIDE)
      {
         if(this.avatar._currentframe == 70)
         {
            this._parent.sharedContent.shakeScene();
         }
      }
      if(this.avatar._currentframe == this.avatar._totalframes)
      {
         this.nextState();
      }
   }
   function doWalk()
   {
      this._x += this.facing * this.ground_dx * Troll.WALK_SPEED;
      this._y += this.facing * this.ground_dy * Troll.WALK_SPEED;
      this.platform._x = this._x;
      this.platform._y = this._y - 2 * this._yscale;
      if(this.dir > 0 && this._x + 500 <= this.startx || this.dir < 0 && this._x - 500 >= this.startx)
      {
         this.nextState();
      }
   }
   function doCarry()
   {
      this._x += this.facing * this.ground_dx * Troll.WALK_SPEED;
      this._y += this.facing * this.ground_dy * Troll.WALK_SPEED;
      this.platform._x = this._x;
      this.platform._y = this._y - 2 * this._yscale;
      if(Troll.Char._y + 300 > this._y && Troll.Char.hurting == false && Troll.Char.hitTest(this.avatar.body.boulder) == true)
      {
         Troll.Char.hurting = true;
         Troll.Char.hitChar(this.facing * 10, -10, this.facing * 20, "ouch");
      }
      if(this.dir > 0 && this._x >= this.startx || this.dir < 0 && this._x <= this.startx)
      {
         this.nextState();
      }
   }
   function doThrowing()
   {
      var _loc2_ = this.avatar._currentframe;
      if(_loc2_ < Troll.THROW_FRAME)
      {
         if(Troll.Char._y + 300 > this._y && Troll.Char.hurting == false && Troll.Char.hitTest(this.avatar.boulder) == true)
         {
            Troll.Char.hurting = true;
            Troll.Char.hitChar(this.facing * 10, -10, this.facing * 20, "ouch");
         }
      }
      else if(_loc2_ == Troll.THROW_FRAME)
      {
         this.avatar.boulder._visible = false;
         this.makeBoulder();
      }
   }
   function nextState()
   {
      if(this._parent.onStateChange(this) == false)
      {
         return;
      }
      switch(this.curState)
      {
         case Troll.STANDING:
            this.curState = Troll.WALKING;
            this.gotoAndStop(Troll.WALKING);
            this.facing = -this.dir;
            this._xscale = this.facing * 100;
            this.platform.speed = this.facing * this.ground_dx * Troll.WALK_SPEED;
            break;
         case Troll.WALKING:
            this.startCarry();
            break;
         case Troll.CARRYING:
            this.startThrowing();
            break;
         case Troll.THROWING:
            this.startStand();
            break;
         case Troll.SUICIDE:
            this.avatar.stop();
            this.disable();
            this.platform._x = this._x + 214;
            this.platform._y = this._y - 298;
            this.platform._width = 228;
            this.platform.speed = 0;
            this._parent.trollDied(this);
            break;
      }
      this.gotoAndStop(this.curState);
   }
   function startStand()
   {
      this.platform.speed = 0;
      this.curState = Troll.STANDING;
      this.gotoAndStop(Troll.STANDING);
      this.timer = 0;
   }
   function startCarry()
   {
      var _loc2_ = this._x - this.startx;
      this._y = this.starty + _loc2_ * this.ground_dy / this.ground_dx;
      this.facing = this.dir;
      this._xscale = this.facing * 100;
      this.platform.speed = this.facing * this.ground_dx * Troll.WALK_SPEED;
      this.curState = Troll.CARRYING;
      this.gotoAndStop(Troll.CARRYING);
   }
   function startThrowing()
   {
      this.curState = Troll.THROWING;
      this.gotoAndStop(Troll.THROWING);
      this.platform.speed = 0;
   }
   function makeBoulder()
   {
      var _loc3_ = this._parent;
      var _loc2_ = _loc3_.attachMovie("Boulder", "b" + _loc3_.getNextHighestDepth(), _loc3_.getNextHighestDepth());
      var _loc4_ = new flash.geom.Point(0, 0);
      this.avatar.boulder.vectorArt.localToGlobal(_loc4_);
      _loc3_.globalToLocal(_loc4_);
      _loc2_._x = _loc4_.x;
      _loc2_._y = _loc4_.y;
      _loc2_._rotation = this.avatar.boulder._rotation;
      _loc2_._xscale = _loc2_._yscale = this.avatar.boulder._xscale;
      _loc2_.radius *= _loc2_._xscale / 100;
      _loc2_.vx = this.throwSpeed * this.facing * this.ground_dx;
      _loc2_.vy = this.throwSpeed * this.facing * this.ground_dy;
      _loc3_.addBoulder(_loc2_);
   }
   function setState(s)
   {
      this.curState = s;
      this.gotoAndStop(s);
      this.platform.speed = 0;
      if(s == Troll.WALKING)
      {
         this.facing = -this.dir;
         this._xscale = this.facing * 100;
         this.platform.speed = this.facing * this.ground_dx * Troll.WALK_SPEED;
      }
      else if(s == Troll.CARRYING)
      {
         this.startCarry();
      }
   }
   function enable()
   {
      this.isEnabled = true;
      this.onEnterFrame = this.doUpdate;
   }
   function disable()
   {
      this.isEnabled = false;
      delete this.onEnterFrame;
   }
   function doPause()
   {
      delete this.onEnterFrame;
   }
   function doUnpause()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function initGround()
   {
      var _loc5_ = this._parent;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      var _loc4_ = 1000;
      for(var _loc7_ in _loc5_)
      {
         _loc2_ = _loc5_[_loc7_];
         if(typeof _loc2_ != "movieclip" || _loc2_.id != "hit" || _loc2_.funcName != "platformHit")
         {
            continue;
         }
         _loc3_ = this._y - _loc2_._y + (this._x - _loc2_._x) * Math.tan(Troll.RAD_PER_DEG * _loc2_._rotation);
         if(Math.abs(_loc3_) < _loc4_)
         {
            _loc4_ = Math.abs(_loc3_);
            _loc6_ = _loc2_;
         }
      }
      this.ground_dx = Math.cos(Troll.RAD_PER_DEG * _loc6_._rotation);
      this.ground_dy = Math.sin(Troll.RAD_PER_DEG * _loc6_._rotation);
   }
}
