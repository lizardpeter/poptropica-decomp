function init()
{
   initBg();
   initWorld();
   initBalls();
   initJugs();
   initTable();
   acc = 0;
   dialog.btnStart.onRelease = clickStart;
}
function clickStart()
{
   this._parent._parent.doStart();
}
function doStart()
{
   dialog._visible = false;
   world.doRun();
   enableGrab(ball0);
   enableGrab(ball1);
   enableGrab(ball2);
   this.onEnterFrame = doRun;
}
function initWorld()
{
   world.init(this,new game3d.Box(- X_MAX,X_MAX,- Y_MAX,Y_MAX,-60,Z_MAX));
   view = world.getView();
}
function onWobble(j, amt)
{
   if(j == jug0 || jug0.myState != MilkJug.READY)
   {
      return undefined;
   }
   if(j == jug1)
   {
      jug0.omega += (- amt) / 2;
   }
   else
   {
      jug0.omega += amt / 2;
   }
   if(jug0.onEnterFrame == null)
   {
      jug0.onEnterFrame = jug0.doWobble;
   }
}
function onWallHit(e, walls)
{
   e.vx *= 0.5;
   e.vy *= 0.5;
   e.vz *= 0.5;
   var _loc2_;
   if(walls & game3d.Box.BACK)
   {
      e.vz *= 0.2;
   }
   else if(walls & game3d.Box.BOTTOM)
   {
      _loc2_ = MovieClip(e);
      if(_loc2_ instanceof MilkJug)
      {
         if(_loc2_.myState == MilkJug.FALLEN)
         {
            return undefined;
         }
         fallenJugs++;
         _loc2_.myState = MilkJug.FALLEN;
      }
      else
      {
         if(_loc2_.used == true)
         {
            return undefined;
         }
         _loc2_.used = true;
         usedBalls++;
      }
      if(usedBalls >= 3 || fallenJugs >= 3)
      {
         this.timer = 36;
         this.onEnterFrame = waitEnd;
      }
   }
}
function removeJug(j)
{
   var _loc1_ = jugs.length - 1;
   while(_loc1_ >= 0)
   {
      if(jugs[_loc1_] == j)
      {
         jugs[_loc1_] = jugs[jugs.length - 1];
         jugs.length -= 1;
         break;
      }
      _loc1_ = _loc1_ - 1;
   }
   if(j == jug1)
   {
      jug0.pivots &= -2;
      if(jug0.onEnterFrame == null)
      {
         jug0.onEnterFrame = jug0.doWobble;
      }
   }
   else if(j == jug2)
   {
      jug0.pivots &= -3;
      if(jug0.onEnterFrame == null)
      {
         jug0.onEnterFrame = jug0.doWobble;
      }
   }
}
function doRun()
{
   var _loc3_;
   var _loc2_ = active.length - 1;
   var _loc1_;
   while(_loc2_ >= 0)
   {
      _loc3_ = active[_loc2_];
      _loc1_ = jugs.length - 1;
      while(_loc1_ >= 0)
      {
         jugs[_loc1_].tryHit(_loc3_);
         _loc1_ = _loc1_ - 1;
      }
      _loc2_ = _loc2_ - 1;
   }
}
function initJugs()
{
   var _loc5_ = view.getFocus();
   MilkJug.FOCUS = _loc5_;
   MilkJug.SCALE_RATIO = jug0._xscale / 100 * ((_loc5_ - Z_TARGET) / _loc5_);
   jug0.radius = jug1.radius = jug2.radius *= MilkJug.SCALE_RATIO;
   jug0.len = jug1.len = jug2.len *= MilkJug.SCALE_RATIO;
   var _loc4_;
   var _loc2_;
   var _loc3_ = 0;
   while(_loc3_ < 3)
   {
      _loc2_ = this["jug" + _loc3_];
      _loc4_ = view.stageToWorld(_loc2_._x,_loc2_._y,Z_TARGET);
      _loc2_.setPos(_loc4_.x,_loc4_.y,Z_TARGET + _loc3_);
      world.addClip(_loc2_,false);
      _loc2_.baseX = _loc2_.pos.x;
      _loc2_.baseY = _loc2_.pos.y;
      _loc2_.front.gotoAndStop(1 + _loc3_);
      _loc3_ = _loc3_ + 1;
   }
   jugs = [jug0,jug1,jug2];
}
function initTable()
{
   var _loc1_ = world.table;
   _loc1_.swapDepths(view.getClipDepth(_loc1_,1));
   _loc1_ = world.stand;
   stand.swapDepths(jug0.getDepth() - 4);
   ball0.swapDepths(world.getNextHighestDepth());
   ball1.swapDepths(world.getNextHighestDepth());
   ball2.swapDepths(world.getNextHighestDepth());
}
function initBalls()
{
   motion = [];
   active = [];
   ball0.sx = ball0._x;
   ball0.sy = ball0._y;
   ball1.sx = ball1._x;
   ball1.sy = ball1._y;
   ball2.sx = ball2._x;
   ball2.sy = ball2._y;
   ball0.used = ball1.used = ball2.used = false;
   ball0.spring = ball1.spring = ball2.spring = 0.4;
   ball0.autoCollide = ball1.autoCollide = ball2.autoCollide = true;
}
function doThrow(b)
{
   var _loc4_ = 0;
   var _loc3_ = 0;
   var _loc6_ = motion.length;
   var _loc2_ = 0;
   while(_loc2_ < _loc6_)
   {
      _loc4_ += motion[_loc2_++];
      _loc3_ += motion[_loc2_];
      _loc2_ = _loc2_ + 1;
   }
   _loc6_ /= 2;
   _loc3_ = this._ymouse - _loc3_ / _loc6_;
   _loc4_ = this._xmouse - _loc4_ / _loc6_;
   var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc5_ < 10)
   {
      _loc5_ = 10;
   }
   else if(_loc5_ > 30)
   {
      _loc4_ = 30 * _loc4_ / _loc5_;
      _loc3_ = 30 * _loc3_ / _loc5_;
      _loc5_ = 30;
   }
   var _loc8_ = view.getFocus();
   b.setVel((0.6 * _loc4_ * (_loc8_ - _loc5_) - (b._x - 320) * _loc5_) / _loc8_,(0.6 * _loc3_ * (_loc8_ - _loc5_) - (b._y - 240) * _loc5_) / _loc8_,2 * _loc5_);
   b.setPos(b._x - 320,b._y - 240,0);
   world.addClip(b,true);
   active.push(b);
}
function enableGrab(b)
{
   b.onPress = doGrab;
   b.onRelease = b.onReleaseOutside = doRelease;
}
function disableGrab(b)
{
   delete b.onPress;
   delete b.onRelease;
   delete b.onReleaseOutside;
}
function doGrab()
{
   motion.length = 0;
   lx = this._x;
   ly = this._y;
   this.onEnterFrame = doHold;
}
function doRelease()
{
   var _loc3_ = this._x - this.sx;
   var _loc2_ = this._y - this.sy;
   delete this.onEnterFrame;
   if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) < 40)
   {
      this.onEnterFrame = returnBall;
      return undefined;
   }
   disableGrab(this);
   doThrow(this);
}
function doHold()
{
   this._x += this._parent._xmouse - lx;
   this._y += this._parent._ymouse - ly;
   lx = this._x;
   ly = this._y;
   motion.push(lx);
   motion.push(ly);
   if(motion.length > 6)
   {
      motion.shift();
      motion.shift();
   }
}
function returnBall()
{
   var _loc3_ = this.sx - this._x;
   var _loc2_ = this.sy - this._y;
   if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) < 1)
   {
      delete this.onEnterFrame;
      enableGrab(this);
   }
   else
   {
      this._x += _loc3_ / 4;
      this._y += _loc2_ / 4;
   }
}
function initBg()
{
   var _loc4_ = new flash.display.BitmapData(bgVector._width,bgVector._height,false,0);
   var _loc3_ = {x:0,y:0};
   this.localToGlobal(_loc3_);
   bgVector.globalToLocal(_loc3_);
   _loc4_.draw(bgVector,new flash.geom.Matrix(1,0,0,1,- _loc3_.x,- _loc3_.y));
   var _loc2_ = this.createEmptyMovieClip("bg",this.getNextHighestDepth());
   _loc2_._x = bgVector._x;
   _loc2_._y = bgVector._y;
   _loc2_.attachBitmap(_loc4_,1,null,true);
   _loc2_.swapDepths(bgVector);
   bgVector.removeMovieClip();
}
function waitEnd()
{
   if(timer-- <= 0)
   {
      if(jug0.myState != MilkJug.READY && jug1.myState != MilkJug.READY && jug2.myState != MilkJug.READY)
      {
         _root.camera.scene.winGame();
      }
      else
      {
         _root.camera.scene.loseGame();
      }
      delete this.onEnterFrame;
   }
}
var X_MAX = 600;
var Y_MAX = 500;
var Z_MAX = 600;
var Z_TARGET = 500;
var T_SCALE = 0.67;
var view;
var jug0 = world.jug0;
var jug1 = world.jug1;
var jug2 = world.jug2;
var ball0 = world.ball0;
var ball1 = world.ball1;
var ball2 = world.ball2;
var lx;
var ly;
var motion;
var active;
var jugs;
var fallenJugs = 0;
var usedBalls = 0;
init();
