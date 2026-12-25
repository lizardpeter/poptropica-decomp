class SledGame extends MovieClip
{
   var activeGroups;
   var curGroup;
   var gameOver;
   var gregSled;
   var groupDepth;
   var groupIndex;
   var highDepth;
   var lastGroup;
   var lowDepth;
   var mouseIsDown;
   var obstacles;
   var onEnterFrame;
   var onMouseDown;
   var onMouseUp;
   var panning;
   var scenery;
   var sled;
   var t;
   var vx;
   var vy;
   static var CurGame;
   static var SCENERY = 1;
   static var OBSTACLE = 2;
   var SCALE = 0.6;
   var VIS_WIDTH = 640;
   var VIS_HEIGHT = 480;
   var MIN_SPEED = 10;
   var SLED_X = SledGame.prototype.VIS_WIDTH / 6;
   var SLED_Y = 0.5 * SledGame.prototype.VIS_HEIGHT;
   var XPAD = 100;
   var SLED_DEPTH = 20000;
   var GROUP_DEPTH = 10000;
   var FORE_DEPTH = 40000;
   var groupList = [0,4,0,1,10,3,10,2,6,5,1,7,0,9,11,0,8,4,12];
   function SledGame()
   {
      super();
      CurGame = this;
      this.scenery = [];
      this.obstacles = [];
      this.t = 0;
      this.vx = this.vy = 0;
      this.gameOver = false;
      this.mouseIsDown = false;
      this.panning = true;
   }
   function init()
   {
      this._xscale = this._yscale = 100 * this.SCALE;
      this._x = (- this.SCALE) * this.sled._x + this.SLED_X;
      this._y = (- this.SCALE) * this.sled._y + this.SLED_Y;
      this.lowDepth = 1;
      this.highDepth = this.FORE_DEPTH;
      this.groupDepth = this.GROUP_DEPTH;
      this.sled.swapDepths(this.SLED_DEPTH);
      this.sled.init();
      this.gregSled.swapDepths(this.SLED_DEPTH - 1);
      this.gregSled.init();
      this.initGroups();
      this.mouseIsDown = false;
      this.onMouseDown = this.doMouseDown;
      this.onMouseUp = this.doMouseUp;
      this.onEnterFrame = this.doUpdate;
   }
   function initGroups()
   {
      this.groupIndex = 0;
      var _loc4_ = "Group" + this.groupList[this.groupIndex];
      var _loc3_ = this.attachMovie(_loc4_,"g" + this.groupDepth,this.groupDepth++);
      _loc3_.init();
      this.activeGroups = [_loc3_];
      this.lastGroup = _loc3_;
      var _loc0_;
      var _loc2_ = _loc3_._x = -300;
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
      this.sled.throwChar();
      this.gameOver = true;
      this.onEnterFrame = this.endLoop;
   }
   function takeControl()
   {
      this.mouseIsDown = false;
      delete this.onMouseUp;
      delete this.onMouseDown;
   }
   function doMouseDown()
   {
      this.mouseIsDown = true;
   }
   function doMouseUp()
   {
      this.mouseIsDown = false;
   }
   function loseGame()
   {
      delete this.onMouseUp;
      delete this.onMouseDown;
      this.gameOver = true;
      this.onEnterFrame = this.endLoop;
   }
   function doLose()
   {
      this._parent.doLose();
   }
   function doWin()
   {
      this.sled.char.loadScene("SurreyStreet",3360,1449);
   }
   function endLoop()
   {
      if(++this.t == 31)
      {
         delete this.onEnterFrame;
         delete this.sled.onEnterFrame;
         delete this.sled.char.onEnterFrame;
         this.sled.vx = this.sled.vy = 0;
         delete this.gregSled.onEnterFrame;
         this.doLose();
      }
      else
      {
         this.doUpdate();
      }
   }
   function doUpdate()
   {
      var _loc2_;
      var _loc3_ = this.activeGroups.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.activeGroups[_loc3_];
         if(_loc2_._x < this.sled._x && _loc2_._x + _loc2_._width >= this.sled._x)
         {
            this.testHits(_loc2_);
            this.curGroup = _loc2_;
         }
         if(_loc2_._x < this.gregSled._x && _loc2_._x + _loc2_._width >= this.gregSled._x)
         {
            this.testGregHits(_loc2_);
         }
         _loc3_ = _loc3_ - 1;
      }
      this.gregSled.applyForces();
      this.sled.doUpdate(this.mouseIsDown);
      this.sled.applyForces();
      this.doScroll();
      if(this.scenery.length > 0)
      {
         this.doScenery();
      }
      if(this.obstacles.length > 0)
      {
         this.doObstacles();
      }
      if(this._x + this.SCALE * (this.lastGroup._x + this.lastGroup._width) < this.VIS_WIDTH + this.XPAD)
      {
         this.addGroup();
         _loc2_ = this.activeGroups[0];
         if(this._x + this.SCALE * (_loc2_._x + _loc2_._width) < - this.XPAD)
         {
            this.rmGroup();
         }
      }
   }
   function testGregHits(grp)
   {
      var _loc2_;
      var _loc5_;
      this.gregSled.x = this.gregSled._x - grp._x;
      this.gregSled.y = this.gregSled._y - grp._y;
      var _loc4_ = grp.objects;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         if(_loc2_.hittable == true)
         {
            if(_loc2_.isTrack == true && _loc2_.testHit(this.gregSled,40) == true)
            {
               _loc5_ = _loc2_;
            }
         }
         _loc3_ = _loc3_ - 1;
      }
      this.gregSled.curTrack = _loc5_;
      var _loc6_;
      if(_loc5_ != null)
      {
         _loc6_ = (this.sled._x - this.gregSled._x - 150) / 100;
         this.gregSled.force.fx += 0.9 * _loc6_ * _loc5_.cos;
         this.gregSled.force.fy += 0.9 * _loc6_ * _loc5_.sin;
      }
      else
      {
         this.gregSled.force.ftheta += (-16 - this.gregSled._rotation) / 32;
      }
   }
   function testHits(grp)
   {
      var _loc2_;
      var _loc5_;
      this.sled.x = this.sled._x - grp._x;
      this.sled.y = this.sled._y - grp._y;
      var _loc4_ = grp.objects;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         if(_loc2_.hittable == true)
         {
            if(_loc2_.testHit(this.sled,40) == true)
            {
               if(_loc2_.isTrack == true)
               {
                  _loc5_ = _loc2_;
               }
            }
         }
         _loc3_ = _loc3_ - 1;
      }
      this.sled.curTrack = _loc5_;
      if(_loc5_ != null)
      {
         this.sled.force.fx += 0.9 * _loc5_.cos;
         this.sled.force.fy += 0.9 * _loc5_.sin;
      }
      else
      {
         this.sled.force.ftheta += (-16 - this.sled._rotation) / 32;
      }
   }
   function addGroup()
   {
      var _loc3_;
      this.groupIndex = (this.groupIndex + 1) % this.groupList.length;
      _loc3_ = "Group" + this.groupList[this.groupIndex];
      var _loc2_ = this.attachMovie(_loc3_,"g" + this.groupDepth,this.groupDepth++);
      _loc2_._x = this.lastGroup._x + this.lastGroup.endPoint._x;
      _loc2_._y = this.lastGroup._y + this.lastGroup.endPoint._y;
      _loc2_.init();
      this.activeGroups.push(_loc2_);
      this.lastGroup = _loc2_;
   }
   function makeHighClip()
   {
      return this.createEmptyMovieClip("h" + this.highDepth,this.highDepth++);
   }
   function makeHighObj(sym, objType)
   {
      var _loc2_ = this.attachMovie(sym,"h" + this.highDepth,this.highDepth++);
      if(objType == SCENERY)
      {
         this.scenery.unshift(_loc2_);
      }
      else if(objType == OBSTACLE)
      {
         this.obstacles.unshift(_loc2_);
      }
      return _loc2_;
   }
   function doScroll()
   {
      this.vx = this.sled.vx;
      this.vy = this.sled.vy;
      var _loc3_;
      var _loc2_ = this.activeGroups.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.activeGroups[_loc2_];
         _loc3_._x -= this.vx;
         _loc3_._y -= this.vy;
         _loc2_ = _loc2_ - 1;
      }
      this.gregSled._x += this.gregSled.vx - this.vx;
      this.gregSled._y += this.gregSled.vy - this.vy;
      if(this.panning == true)
      {
         this._x += (this.SLED_X - (this._x + this.SCALE * this.sled._x)) / 4;
         this._y += (this.SLED_Y - (this._y + this.SCALE * this.sled._y)) / 4;
      }
   }
   function doObstacles()
   {
      var _loc2_;
      var _loc3_ = this.obstacles.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.obstacles[_loc3_];
         _loc2_._x += _loc2_.vx - this.vx;
         _loc2_._y += _loc2_.vy - this.vy;
         if(_loc2_.falling == true)
         {
            _loc2_.vy += 1.5;
         }
         if(_loc2_.testHit(this.sled) == true)
         {
            this.mySplice(this.obstacles,_loc3_);
         }
         _loc3_ = _loc3_ - 1;
      }
      _loc2_ = this.obstacles[this.obstacles.length - 1];
      if(this._x + this.SCALE * _loc2_._x < - this.XPAD)
      {
         _loc2_.removeMovieClip();
         this.obstacles.length -= 1;
      }
   }
   function doScenery()
   {
      var _loc2_;
      var _loc3_ = this.scenery.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.scenery[_loc3_];
         _loc2_._x += _loc2_.vx - this.vx;
         _loc2_._y += _loc2_.vy - this.vy;
         if(_loc2_.falling == true)
         {
            _loc2_.vy += 1.5;
         }
         _loc3_ = _loc3_ - 1;
      }
      _loc2_ = this.scenery[this.scenery.length - 1];
      if(this._x + this.SCALE * _loc2_._x < - this.XPAD)
      {
         _loc2_.removeMovieClip();
         this.scenery.length -= 1;
      }
   }
   function onWallHit(wall)
   {
      this.panning = false;
      this.sled.throwChar();
      this.loseGame();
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
