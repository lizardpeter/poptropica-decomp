class CloudChar extends MovieClip
{
   var gx;
   var gy;
   var hittable;
   var midY;
   var myChar;
   var onEnterFrame;
   var puffMgr;
   var puffs;
   var scene;
   var t;
   var vx;
   var vy;
   static var MAX_PUFFS = 30;
   var isObject = true;
   var coordinates = {x:0,y:0};
   var talkHeight = 180;
   var alive = true;
   var accel = 2;
   var basey = 0;
   function CloudChar()
   {
      super();
      this.hittable = 0;
      this.vx = this.vy = 0;
      this.t = 0;
   }
   function init(s, PuffMgr)
   {
      this.scene = s;
      this.myChar.charScale = this.myChar._xscale = this.myChar._yscale *= 0.8;
      this.midY = (- this.myChar._height) / 2;
      delete this.myChar.onEnterFrame;
      this.myChar.isPlayer = false;
      this.myChar.avatar.gotoAndStop("stand");
      this.puffMgr = PuffMgr;
      this.initPuffs(9);
   }
   function testPuffs()
   {
      if(this.alive == false)
      {
         return undefined;
      }
      var _loc4_ = this.puffMgr.getPuffs();
      var _loc2_;
      var _loc7_;
      var _loc6_;
      var _loc5_ = _loc4_.length - 1;
      var _loc3_ = _loc5_;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc7_ = _loc2_._x + _loc2_._width / 2 - this._x;
         _loc6_ = _loc2_._y + _loc2_._height / 2 - this._y;
         if(Math.abs(_loc6_) <= 16)
         {
            if(Math.abs(_loc7_) <= 100)
            {
               this.catchPuff(_loc2_);
               _loc4_[_loc3_] = _loc4_[_loc5_];
               _loc4_.length = _loc5_--;
               _loc2_.removeMovieClip();
            }
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function catchPuff(mc)
   {
      var _loc2_ = this.puffMgr.copyPuff(mc,this,this.getNextHighestDepth());
      _loc2_._x = mc._x - this._x;
      _loc2_._y = mc._y - this._y;
      _loc2_.vy = 0;
      this.puffs.push(_loc2_);
   }
   function testBolt(mc)
   {
      if(this.hittable > 0)
      {
         return false;
      }
      var _loc3_ = mc._x - this._x;
      var _loc2_ = mc._y - (this._y + this.midY);
      var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      if(_loc4_ > - this.midY)
      {
         return false;
      }
      this.hittable = 30;
      this.myChar.avatar.gotoAndPlay("hurt");
      this.losePuffs(1);
      return true;
   }
   function testHit(mc, n)
   {
      if(this.hittable > 0)
      {
         return false;
      }
      if(this.myChar.hitTest(mc) == false)
      {
         return false;
      }
      this.hittable = 30;
      this.myChar.avatar.gotoAndPlay("hurt");
      this.losePuffs(n);
      return true;
   }
   function losePuffs(n)
   {
      if(n > this.puffs.length)
      {
         n = this.puffs.length;
      }
      var _loc3_;
      var _loc4_ = this.puffs.splice(0,n);
      var _loc2_ = 0;
      while(_loc2_ < n)
      {
         _loc3_ = _loc4_[_loc2_];
         _loc3_.vx += -8 + 16 * Math.random();
         _loc3_.vy += -6 + 12 * Math.random();
         _loc2_ = _loc2_ + 1;
      }
      this.puffMgr.fadePuffs(_loc4_);
      if(this.puffs.length <= 0)
      {
         this.alive = false;
         this._parent.charDied(this);
      }
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc3_ = this.puffs.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.puffs[_loc3_];
         _loc2_.vx += (- (_loc2_._x + _loc2_._width / 2)) / 16;
         _loc2_._x += _loc2_.vx;
         if(Math.abs(_loc2_._x) < 10 && Math.abs(_loc2_.vx) < 4)
         {
            _loc2_.vx *= 1.2;
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.puffs.length < MAX_PUFFS)
      {
         this.testPuffs();
      }
      this.t++;
      this.myChar._y = this.basey + 10 * Math.sin(this.t / 10);
      if(this.hittable > 0)
      {
         this.hittable--;
         if(this.hittable <= 0)
         {
            this.hittable = 0;
            this.myChar.avatar.gotoAndStop("stand");
         }
      }
   }
   function doTrack()
   {
      var _loc4_ = this.gx - this._x;
      var _loc3_ = this.gy - this._y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ < 2)
      {
         this._x = this.gx;
         this._y = this.gy;
         return true;
      }
      if(_loc2_ > 100)
      {
         this.vx += this.accel * _loc4_ / _loc2_;
         this.vy += this.accel * _loc3_ / _loc2_;
      }
      else
      {
         this.vx += (_loc4_ / 4 - this.vx) / 4;
         this.vy += (_loc3_ / 4 - this.vy) / 4;
      }
      this._x += this.vx;
      this._y += this.vy;
      this.vx *= 0.9;
      this.vy *= 0.9;
      return false;
   }
   function doFall()
   {
      this._x += this.vx;
      this.vx *= 0.9;
      if(this._x < 0)
      {
         this._x = 0;
      }
      else if(this._x > this._parent.rightLimit)
      {
         this._x = this._parent.rightLimit;
      }
      this.vy = 0.98 * (this.vy + 1.5);
      this._y += this.vy;
      if(this._y >= this._parent.downLimit + this._height)
      {
         delete this.onEnterFrame;
         this.scene.fallDone(this);
      }
   }
   function initPuffs(n)
   {
      this.puffs = new Array(n);
      var _loc2_;
      var _loc6_ = this.myChar._width / (n - 1);
      var _loc4_ = (- this.myChar._width) / 2;
      var _loc5_ = 1000;
      var _loc3_ = 0;
      while(_loc3_ < n)
      {
         _loc2_ = this.puffMgr.makePuff(this,_loc5_++);
         _loc2_._x = _loc4_ - _loc2_._width / 2;
         _loc4_ += _loc6_;
         _loc2_._y = -10 + 20 * Math.random() - _loc2_._height / 2;
         _loc2_.vy = 0;
         _loc2_.vx = 6 + 6 * Math.random();
         if(Math.random() < 0.5)
         {
            _loc2_.vx = - _loc2_.vx;
         }
         this.puffs[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
   }
   function setFacing(dir)
   {
      if(dir == 1)
      {
         this.myChar._xscale = - this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
   }
   function doTalk()
   {
      this.myChar.avatar.head.mouth.gotoAndStop("talk");
      this.myChar.avatar.head.eyes.pupils.gotoAndStop(2);
   }
   function stopTalk()
   {
      this.myChar.avatar.head.mouth.gotoAndStop(this.myChar.avatar.mouthFrame);
      this.myChar.avatar.head.eyes.pupils.gotoAndStop(1);
   }
   function setHittable(n)
   {
      this.myChar.action("stand");
      this.hittable = n;
   }
   function isHittable()
   {
      return this.hittable == 0;
   }
}
