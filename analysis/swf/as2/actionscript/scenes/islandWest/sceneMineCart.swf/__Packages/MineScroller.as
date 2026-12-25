class MineScroller extends MovieClip
{
   var Y_MAX;
   var Y_MIN;
   var activeGroups;
   var backClips;
   var backPlace;
   var bg0;
   var bgVector;
   var bullets;
   var cart;
   var curGroup;
   var fgVector;
   var forePlace;
   var frontClips;
   var gameLoops;
   var gameOver;
   var groupDepth;
   var groupIndex;
   var lastGroup;
   var objDepth;
   var onEnterFrame;
   var scenery;
   var shootable;
   var sx;
   var sy;
   var t;
   var useSpudGun;
   var SCALE = 2;
   var VIS_WIDTH = 640;
   var VIS_HEIGHT = 480;
   var BULLET_SPEED = 24;
   var MIN_SPEED = 10;
   var CART_X = MineScroller.prototype.VIS_WIDTH / 4;
   var CART_Y = 0.625 * MineScroller.prototype.VIS_HEIGHT;
   var XPAD = 100;
   var CART_DEPTH = 10000;
   var FORE_DEPTH = 40000;
   var groupList = [0,1,6,8,12,7,9,2,0,4,10,6,5,4,11,1,8,6,9,4,5,11,3,12];
   function MineScroller()
   {
      super();
      this.useSpudGun = false;
      this.scenery = [];
      this.shootable = [];
      this.bullets = [];
      this.gameLoops = 2;
      this.t = 0;
      this.gameOver = false;
   }
   function init()
   {
      this._xscale = this._yscale = 100 / this.SCALE;
      this.VIS_WIDTH *= this.SCALE;
      this.VIS_HEIGHT *= this.SCALE;
      this.CART_X *= this.SCALE;
      this.CART_Y *= this.SCALE;
      this.sx = this._x * this.SCALE;
      this.sy = this._y * this.SCALE;
      this.objDepth = this.CART_DEPTH + 10;
      this.groupDepth = 10;
      this.cart.swapDepths(this.CART_DEPTH);
      this.cart.init();
      this.initBack();
      this.initFront();
      this.initGroups();
      this.onEnterFrame = this.doUpdate;
   }
   function initBack()
   {
      var _loc2_ = this.createEmptyMovieClip("bg0",this.objDepth++);
      var _loc3_ = this.createEmptyMovieClip("bg1",this.objDepth++);
      this.backClips = new RepeatScroller(_loc2_,_loc3_,2874,2700);
      this.backClips.doBitmap(this.bgVector,this.backPlace,false);
      this.Y_MIN = (this.VIS_HEIGHT - this.backClips.HEIGHT / 2) / this.SCALE;
      this.Y_MAX = (- _loc2_._y) / this.SCALE;
   }
   function initFront()
   {
      var _loc3_ = this.createEmptyMovieClip("fg0",this.objDepth++);
      var _loc2_ = this.createEmptyMovieClip("fg1",this.objDepth++);
      this.frontClips = new RepeatScroller(_loc3_,_loc2_);
      this.frontClips.doBitmap(this.fgVector,this.forePlace,true);
      _loc3_._y = _loc2_._y = this.bg0._y;
      _loc3_.swapDepths(this.FORE_DEPTH);
      _loc2_.swapDepths(this.FORE_DEPTH + 1);
   }
   function initGroups()
   {
      this.groupIndex = 0;
      var _loc4_ = "Group" + this.groupList[this.groupIndex];
      this.groupIndex++;
      var _loc3_ = this.attachMovie(_loc4_,"g" + this.groupDepth,this.groupDepth++);
      _loc3_.init();
      this.activeGroups = [_loc3_];
      this.lastGroup = _loc3_;
      var _loc0_;
      var _loc2_ = _loc3_._x = -400;
      do
      {
         this.addGroup();
         _loc2_ = this.lastGroup._x + this.lastGroup.endPoint._x;
      }
      while(_loc2_ < this.VIS_WIDTH + this.XPAD);
      this.curGroup = null;
   }
   function hitWall()
   {
      this.cart.throwChar();
      this.gameOver = true;
      this.onEnterFrame = this.endLoop;
   }
   function doLose()
   {
      this.gameOver = true;
      this.onEnterFrame = this.endLoop;
   }
   function doWin()
   {
      this.cart.char.loadScene("Mine02");
   }
   function endLoop()
   {
      if(++this.t == 31)
      {
         delete this.onEnterFrame;
         delete this.cart.onEnterFrame;
         _root.camera.scene.doLose();
      }
      else
      {
         this.doUpdate();
      }
   }
   function doUpdate()
   {
      var _loc2_;
      this.cart.resetForces();
      var _loc3_ = this.activeGroups.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.activeGroups[_loc3_];
         if(_loc2_._x <= this.cart._x)
         {
            if(_loc2_._x + _loc2_._width < this.cart._x)
            {
               break;
            }
            if(_loc2_ != this.curGroup)
            {
               this.curGroup.onExitCart();
               this.curGroup = _loc2_;
               this.curGroup.onEnterCart();
            }
            this.testHits(_loc2_);
         }
         _loc3_ = _loc3_ - 1;
      }
      this.cart.vx += this.cart.force.fx + 1.2 * this.cart.force.dx;
      this.cart.vy += this.cart.force.fy + 1.2 * this.cart.force.dy;
      this.cart.doUpdate();
      var _loc4_ = Math.random();
      if(_loc4_ < 0.005)
      {
         if(this.shootable.length < 2)
         {
            this.makeBat();
         }
      }
      else if(_loc4_ < 0.01)
      {
         this.makeEyes();
      }
      this.scrollMine();
      if(this.bullets.length > 0)
      {
         this.doBullets();
      }
      if(this.scenery.length > 0)
      {
         this.doScenery();
      }
      if(this.sx + this.lastGroup._x + this.lastGroup._width < this.VIS_WIDTH + this.XPAD)
      {
         this.addGroup();
         _loc2_ = this.activeGroups[0];
         if(this.sx + (_loc2_._x + _loc2_._width) < 0)
         {
            this.rmGroup();
         }
      }
   }
   function testHits(grp)
   {
      var _loc3_;
      var _loc5_ = false;
      this.cart.x = this.cart._x - grp._x;
      this.cart.y = this.cart._y - grp._y;
      var _loc4_ = grp.objects;
      var _loc2_ = _loc4_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.hittable == true && _loc3_.testHit(this.cart,40) == true)
         {
            this.cart._rotation += 0.4 * (_loc3_._rotation - this.cart._rotation);
            _loc5_ = true;
         }
         _loc2_ = _loc2_ - 1;
      }
      var _loc6_;
      if(_loc5_ == true)
      {
         _loc6_ = Math.random();
         if(_loc6_ > 0.5)
         {
            this.makeSpark(this.cart._x + this.cart.wheel0._x,this.cart._y + this.cart.wRadius);
         }
         else
         {
            this.makeSpark(this.cart._x + this.cart.wheel1._x,this.cart._y + this.cart.wRadius);
         }
      }
      else
      {
         this.cart._rotation += 1;
      }
   }
   function addGroup()
   {
      var _loc3_ = "Group" + this.groupList[this.groupIndex];
      this.groupIndex++;
      if(this.groupIndex == this.groupList.length)
      {
         if(--this.gameLoops == 0)
         {
            _loc3_ = "WinGroup";
         }
         this.groupIndex = 0;
      }
      var _loc2_ = this.attachMovie(_loc3_,"g" + this.groupDepth,this.groupDepth++);
      _loc2_._x = this.lastGroup._x + this.lastGroup.endPoint._x;
      _loc2_._y = this.lastGroup._y + this.lastGroup.endPoint._y;
      _loc2_.init();
      this.activeGroups.push(_loc2_);
      this.lastGroup = _loc2_;
   }
   function makeBat()
   {
      var _loc2_ = this.attachMovie("Bat","b" + this.objDepth,this.objDepth++);
      _loc2_._x = - this._x + this.VIS_WIDTH + this.XPAD;
      _loc2_._y = - this._y + 240 * Math.random();
      this.shootable.unshift(_loc2_);
   }
   function makeRock()
   {
      var _loc2_ = this.attachMovie("Rock","r" + this.objDepth,this.objDepth++);
      _loc2_._x = this.cart._x + 540;
      _loc2_._y = (- this._y) * this.SCALE - 40;
      _loc2_.gotoAndStop(Math.floor(Math.random() * _loc2_._totalframes) + 1);
      _loc2_._rotation = 360 * Math.random();
      _loc2_.falling = true;
      _loc2_.vx = 0;
      _loc2_.vy = 1;
      this.scenery.unshift(_loc2_);
   }
   function makeEyes()
   {
      var _loc2_ = this.attachMovie("ScaryEyes","s" + this.groupDepth,this.groupDepth++);
      _loc2_.gotoAndStop(Math.floor(_loc2_._totalframes * Math.random()) + 1);
      _loc2_._x = this.cart._x + 540;
      _loc2_._y = (- this._y) * this.SCALE + this.VIS_HEIGHT * Math.random();
      _loc2_.falling = false;
      _loc2_.vx = 0;
      _loc2_.vy = 0;
      this.scenery.unshift(_loc2_);
   }
   function makeSpark(x, y)
   {
      var _loc2_ = this.attachMovie("Spark","s" + this.objDepth,this.objDepth++);
      _loc2_._x = x - 2 + 8 * Math.random();
      _loc2_._y = y - 4;
      _loc2_.vy = -12 - 8 * Math.random();
      _loc2_.vx = this.cart.vx / 2;
      _loc2_.falling = true;
      this.scenery.unshift(_loc2_);
   }
   function makeBullet(aimx, aimy)
   {
      var _loc6_ = this.cart.char.avatar;
      var _loc2_ = this.attachMovie("Bullet","b" + this.objDepth,this.objDepth++);
      _loc2_._x = this.cart._x + this.cart.char._x + 30;
      _loc2_._y = this.cart._y - 130;
      var _loc4_ = aimx - _loc2_._x;
      var _loc3_ = aimy - _loc2_._y;
      var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc5_ == 0)
      {
         _loc5_ = 1;
         _loc4_ = 1;
         _loc3_ = 0;
      }
      _loc4_ /= _loc5_;
      _loc3_ /= _loc5_;
      if(this.useSpudGun == true)
      {
         _loc2_.gotoAndStop(2);
         _loc2_._rotation = 57.29577951308232 * Math.atan2(_loc3_,_loc4_);
      }
      else
      {
         _loc2_.stop();
      }
      _loc2_.vx = this.BULLET_SPEED * _loc4_;
      _loc2_.vy = this.BULLET_SPEED * _loc3_;
      this.bullets.push(_loc2_);
   }
   function scrollMine()
   {
      var _loc0_;
      var _loc4_ = this.cart.vx *= 0.98;
      var _loc5_ = this.cart.vy *= 0.98;
      var _loc3_;
      var _loc2_ = this.activeGroups.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.activeGroups[_loc2_];
         _loc3_._x -= _loc4_;
         _loc2_ = _loc2_ - 1;
      }
      this.cart._y += _loc5_;
      if(this.gameOver == false)
      {
         this._x += (this.CART_X - (this.sx + this.cart._x)) / 16;
         this._y += (this.CART_Y - (this.sy + this.cart._y)) / 16;
      }
      this.backClips.doScroll(- _loc4_,this.sx);
      this.frontClips.doScroll(-1.2 * _loc4_,this.sx);
      this.sx = this._x * this.SCALE;
      this.sy = this._y * this.SCALE;
      if(this._y < this.Y_MIN)
      {
         this._y = this.Y_MIN;
         this.sy = this._y * this.SCALE;
         if(this.sy + this.cart._y > this.VIS_HEIGHT && this.gameOver == false)
         {
            this.doLose();
         }
      }
      else if(this._y > this.Y_MAX)
      {
         this._y = this.Y_MAX;
      }
   }
   function doBullets()
   {
      var _loc3_ = this.bullets[0];
      var _loc4_;
      if(this.sx + _loc3_._x < - this.XPAD || this.sx + _loc3_._x > this.VIS_WIDTH || this.sy + _loc3_._y < 0 || this.sy + _loc3_._y > this.VIS_HEIGHT)
      {
         _loc3_.removeMovieClip();
         this.mySplice(this.bullets,0);
      }
      var _loc2_ = this.shootable.length - 1;
      _loc4_ = this.shootable[_loc2_];
      if(this.sx + _loc4_._x < 0)
      {
         this.mySplice(this.shootable,_loc2_);
      }
      _loc2_ = this.shootable.length - 1;
      while(_loc2_ >= 0)
      {
         _loc4_ = this.shootable[_loc2_];
         if(_loc4_._parent == undefined)
         {
            this.mySplice(this.shootable,_loc2_);
         }
         else if(_loc4_.canShoot == false)
         {
            this.mySplice(this.shootable,_loc2_);
         }
         _loc2_ = _loc2_ - 1;
      }
      var _loc5_ = this.bullets.length - 1;
      while(_loc5_ >= 0)
      {
         _loc3_ = this.bullets[_loc5_];
         _loc3_._x += _loc3_.vx;
         _loc3_._y += _loc3_.vy;
         _loc2_ = this.shootable.length - 1;
         while(_loc2_ >= 0)
         {
            _loc4_ = this.shootable[_loc2_];
            if(_loc4_.testShoot(_loc3_) == true)
            {
               this.mySplice(this.shootable,_loc2_);
               _loc3_.removeMovieClip();
               this.mySplice(this.bullets,_loc5_);
               break;
            }
            _loc2_ = _loc2_ - 1;
         }
         _loc5_ = _loc5_ - 1;
      }
   }
   function doScenery()
   {
      var _loc2_;
      var _loc3_ = this.scenery.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.scenery[_loc3_];
         _loc2_._x += _loc2_.vx - this.cart.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_.falling == true)
         {
            _loc2_.vy += 1.5;
         }
         _loc3_ = _loc3_ - 1;
      }
      _loc2_ = this.scenery[this.scenery.length - 1];
      if(this.sx + _loc2_._x + this.XPAD < 0 || this.sy + _loc2_._y > this.VIS_HEIGHT)
      {
         _loc2_.removeMovieClip();
         this.scenery.length -= 1;
      }
   }
   function getShootable()
   {
      return this.shootable;
   }
   function rmGroup()
   {
      var _loc2_ = MovieClip(this.activeGroups.shift());
      _loc2_.removeMovieClip();
   }
   function mySplice(a, i)
   {
      a[i] = a[a.length - 1];
      a.length -= 1;
   }
}
