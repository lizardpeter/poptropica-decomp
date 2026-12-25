function init()
{
   initBg();
   initWorld();
   view.setFocus((- Z_TARGET) * 0.48 / 0.52);
   initJars();
   initRings();
   initTable();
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
   motion = [];
   nextRing();
   this.onEnterFrame = doRun;
}
function doRun()
{
   var _loc2_;
   var _loc1_ = jars.length - 1;
   while(_loc1_ >= 0)
   {
      jars[_loc1_].tryHit(curRing);
      _loc1_ = _loc1_ - 1;
   }
}
function onWallHit(e, walls)
{
   if(walls & game3d.Box.BOTTOM)
   {
      e.vx *= 0.2;
      e.vy *= 0.2;
      e.vz *= 0.2;
      if(e == curRing)
      {
         nextRing();
      }
   }
   else if(walls & game3d.Box.BACK)
   {
      e.vx *= 0.5;
      e.vy *= 0.5;
      e.vz *= 0.2;
   }
   else
   {
      e.vx *= 0.5;
      e.vy *= 0.5;
      e.vz *= 0.5;
   }
}
function initWorld()
{
   world.init(this,new game3d.Box(- X_MAX,X_MAX,- Y_MAX,Y_MAX,-60,Z_MAX));
   view = world.getView();
}
function gotRing(ring)
{
   ringCount++;
   nextRing();
}
function nextRing()
{
   curRing = MovieClip(rings.shift());
   if(curRing == null)
   {
      this.timer = 30;
      this.onEnterFrame = waitEnd;
   }
   else
   {
      enableGrab(curRing);
   }
}
function initRings()
{
   var _loc2_ = 0;
   var _loc1_ = world.ring0;
   var _loc4_ = _loc1_._rotation;
   _loc1_._rotation = 0;
   var _loc3_ = _loc1_.radius;
   _loc1_._rotation = _loc4_;
   rings = [];
   _loc1_ = world["ring" + _loc2_++];
   while(_loc1_ != null)
   {
      _loc1_.sx = _loc1_._x;
      _loc1_.sy = _loc1_._y;
      _loc1_.radius = _loc3_;
      _loc1_.innerR = 0.62 * _loc3_;
      _loc1_.gotoAndStop(_loc2_);
      rings.push(_loc1_);
      _loc1_ = world["ring" + _loc2_++];
   }
}
function initJars()
{
   var _loc4_ = 1 / view.getScale(Z_TARGET);
   jars = [];
   var _loc3_;
   var _loc1_;
   var _loc2_ = 0;
   while(_loc2_ < 4)
   {
      _loc1_ = world["jar" + _loc2_];
      _loc1_.scaleVars(_loc4_);
      _loc3_ = view.stageToWorld(_loc1_._x,_loc1_._y,Z_TARGET);
      _loc1_.setPos(_loc3_.x,_loc3_.y,Z_TARGET);
      world.addClip(_loc1_,false);
      jars.push(_loc1_);
      _loc2_ = _loc2_ + 1;
   }
}
function doThrow(ring)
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
   if(_loc5_ < 8)
   {
      _loc5_ = 8;
   }
   else if(_loc5_ > 20)
   {
      _loc4_ = 20 * _loc4_ / _loc5_;
      _loc3_ = 20 * _loc3_ / _loc5_;
      _loc5_ = 20;
   }
   var _loc8_ = view.getFocus();
   ring.setVel((_loc4_ * (_loc8_ - _loc5_) - (ring._x - 320) * _loc5_) / _loc8_,(_loc3_ * (_loc8_ - _loc5_) - (ring._y - 240) * _loc5_) / _loc8_,_loc5_);
   ring.setPos(ring._x - 320,ring._y - 240,0);
   world.addClip(ring,1);
}
function enableGrab(ring)
{
   ring.onPress = doGrab;
   ring.onRelease = ring.onReleaseOutside = doRelease;
}
function disableGrab(ring)
{
   delete ring.onPress;
   delete ring.onRelease;
   delete ring.onReleaseOutside;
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
      this.onEnterFrame = doReturn;
      return undefined;
   }
   this.onEnterFrame = this.doAlign;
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
   this.doAlign();
}
function doReturn()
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
function initTable()
{
   var _loc1_ = world.table;
   _loc1_.swapDepths(view.getClipDepth(_loc1_,1));
   world.ring2.swapDepths(world.getNextHighestDepth());
   world.ring1.swapDepths(world.getNextHighestDepth());
   world.ring0.swapDepths(world.getNextHighestDepth());
}
function initBg()
{
   var _loc3_ = new flash.display.BitmapData(bgVector._width,bgVector._height,false,0);
   _loc3_.draw(bgVector);
   var _loc2_ = this.createEmptyMovieClip("bg",this.getNextHighestDepth());
   _loc2_._x = bgVector._x;
   _loc2_._y = bgVector._y;
   _loc2_.attachBitmap(_loc3_,1,null,true);
   _loc2_.swapDepths(bgVector);
   bgVector.removeMovieClip();
}
function waitEnd()
{
   if(timer-- <= 0)
   {
      if(ringCount >= 1)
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
var X_MAX = 580;
var Y_MAX = 500;
var Z_MAX = 500;
var Z_TARGET = 400;
var view;
var rings;
var jars;
var ringCount = 0;
var curRing;
var motion;
init();
