function init()
{
   initWorld();
   initTargets();
   initGun();
   initTable();
   clown1.doStart();
   clown2.doStart();
   clown3.doStart();
   initBalloon(balloon1);
   initBalloon(balloon2);
   initBalloon(balloon3);
   acc = 0;
   timer = -1;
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
   gun.doEnable();
   this.onEnterFrame = doRun;
}
function initWorld()
{
   world.init(this,new game3d.Box(-700,700,-300,300,-50,Z_MAX));
   view = world.getView();
}
function onCollide(e1, e2)
{
   var _loc1_;
   if(e1 == clown1)
   {
      _loc1_ = e2;
   }
   else
   {
      if(e2 != clown1)
      {
         return undefined;
      }
      _loc1_ = e1;
   }
   if(clown1.hitMouth(_loc1_) == true && balloon1.done == false)
   {
      acc++;
      if(acc <= 10)
      {
         return undefined;
      }
      acc = 0;
      balloon1.nextFrame();
      balloon1.omega += -0.2 + 0.4 * Math.random();
      if(balloon1._currentframe >= 121)
      {
         doOver(balloon1);
      }
   }
}
function onWallHit(e, walls)
{
   if(e.hitType == 1)
   {
      world.removeClip(e);
      doSplash(e);
      spout.splitAt(e);
   }
}
function doSplash(clip)
{
   var _loc1_;
   var _loc4_ = clip._parent.getNextHighestDepth();
   var _loc3_ = 0;
   while(_loc3_ < 2)
   {
      _loc1_ = world.attachMovie("Water","spl" + _loc4_,_loc4_++);
      _loc1_.vx = clip.vx - 8 + 16 * Math.random();
      _loc1_.vy = clip.vy / 4 - 8 * Math.random();
      _loc1_._x = clip._x;
      _loc1_._y = clip._y;
      _loc1_._alpha = 60;
      _loc1_._xscale = _loc1_._yscale = clip._xscale * 0.6;
      _loc1_.onEnterFrame = shrink;
      _loc3_ = _loc3_ + 1;
   }
}
function shrink()
{
   this.vy += 1;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 2;
   if(this._xscale <= 2)
   {
      world.removeMovieClip(this);
      this.removeMovieClip();
   }
}
function doOver(b)
{
   if(timer > 0)
   {
      return undefined;
   }
   var _loc4_ = world.getNextHighestDepth();
   var _loc1_;
   var _loc3_ = 0;
   while(_loc3_ < 12)
   {
      _loc1_ = world.attachMovie("Water","pop" + _loc4_,_loc4_++);
      _loc1_._alpha = 60;
      _loc1_._x = b._x + (Math.random() - 0.5) * b._width;
      _loc1_._y = b._y - 10 - Math.random() * b._height;
      _loc1_.vx = -10 + 20 * Math.random();
      _loc1_.vy = -20 + 22 * Math.random();
      _loc1_._xscale = _loc1_._yscale = 60 + 20 * Math.random();
      _loc1_.onEnterFrame = doPop;
      _loc3_ = _loc3_ + 1;
   }
   b.play();
   if(b == balloon1)
   {
      pWin = true;
   }
   else
   {
      pWin = false;
   }
   timer = 50;
}
function doPop()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vx *= 0.98;
   this.vy = (this.vy + 1.5) * 0.98;
   this._xscale = --this._yscale;
}
function doEnd()
{
   delete this.onEnterFrame;
   gun.doDisable();
   if(pWin == true)
   {
      _root.camera.scene.winGame();
   }
   else
   {
      _root.camera.scene.loseGame();
   }
}
function doRun()
{
   if(timer > 0)
   {
      if(--timer <= 0)
      {
         doEnd();
         return undefined;
      }
   }
   if(balloon2.done == false && Math.random() < 0.1)
   {
      balloon2.nextFrame();
      balloon2.omega += -0.2 + 0.4 * Math.random();
      if(balloon2._currentframe >= 121)
      {
         doOver(balloon2);
      }
   }
   if(balloon3.done == false && Math.random() < 0.1)
   {
      balloon3.nextFrame();
      balloon3.omega += -0.2 + 0.4 * Math.random();
      if(balloon3._currentframe >= 121)
      {
         doOver(balloon3);
      }
   }
}
function initGun()
{
   spout = world.attachMovie("Spout","spout",200000);
   spout._x = spout._y = 0;
   spout.init();
   gun.init(world,spout);
}
function initBalloon(b)
{
   b.done = false;
   b.omega = 0;
   b.onEnterFrame = wobble;
}
function wobble()
{
   this._rotation += this.omega;
   this.omega += (- this._rotation) / 10;
   this.omega *= 0.98;
}
function initTargets()
{
   var _loc1_ = view.stageToWorld(clown1._x,clown1._y,Z_TARGET);
   clown1.setPos(_loc1_.x,_loc1_.y,_loc1_.z);
   clown1.balloon = balloon1;
   world.addClip(clown1,false);
   var _loc2_ = view.getScale(Z_TARGET);
   gun.zScale = _loc2_;
   clown1.radius /= _loc2_;
   _loc1_ = view.stageToWorld(clown2._x,clown2._y,Z_TARGET);
   clown2.setPos(_loc1_.x,_loc1_.y,_loc1_.z);
   clown2.hitCode = clown2.hitType = 0;
   clown2.balloon = balloon2;
   world.addClip(clown2,false);
   _loc1_ = view.stageToWorld(clown3._x,clown3._y,Z_TARGET);
   clown3.setPos(_loc1_.x,_loc1_.y,_loc1_.z);
   clown3.hitCode = clown3.hitType = 0;
   clown3.balloon = balloon3;
   world.addClip(clown3,false);
}
function initTable()
{
   var _loc1_ = world.table;
   var _loc4_ = new flash.display.BitmapData(_loc1_._width,_loc1_._height,false,0);
   _loc4_.draw(_loc1_);
   var _loc2_ = world.createEmptyMovieClip("tab2",world.getNextHighestDepth());
   _loc2_.attachBitmap(_loc4_,1,null,true);
   var _loc3_ = view.stageToWorld(_loc1_._x,_loc1_._y,200);
   _loc2_.noScale = true;
   world.addClip(_loc2_,false,_loc3_.x,_loc3_.y,_loc3_.z);
   _loc2_.hitCode = _loc2_.hitType = 0;
   _loc2_.radius = 0;
   _loc1_.swapDepths(world.getNextHighestDepth());
   _loc1_.removeMovieClip();
}
var Z_MAX = 600;
var Z_TARGET = 500;
var view;
var spout;
var clown1 = world.clown1;
var clown2 = world.clown2;
var clown3 = world.clown3;
var acc;
var pWon;
var timer;
init();
