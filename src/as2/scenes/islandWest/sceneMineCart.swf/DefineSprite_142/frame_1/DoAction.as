function init()
{
   _root.navBar._visible = false;
   if(char.avatar.checkItem(267))
   {
      char.avatar.loadPart("item", "wwSpudGun");
      mineScroller.useSpudGun = true;
   }
   else
   {
      char.avatar.loadPart("item", "wwPeaShooter");
   }
   char.isPlayer = false;
   char._xscale = -100;
   avatar = char.avatar;
   delete bg.onPress;
   delete _root.camera.onEnterFrame;
   initDark();
}
function initDark()
{
   var _loc2_ = this.createEmptyMovieClip("darkBm", this.getNextHighestDepth());
   _loc2_._x = _loc2_._y = 0;
   var _loc3_ = new flash.display.BitmapData(640, 480, true, 0);
   _loc3_.draw(darkness);
   _loc2_.attachBitmap(_loc3_, 1);
   darkness._visible = false;
}
function init2()
{
   _root.pointer.gotoAndStop("target");
   mineScroller.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   mineScroller.init();
   this.onMouseDown = doFire;
   this.onEnterFrame = doUpdate;
}
function doUpdate()
{
   var _loc2_ = avatar._xmouse - avatar.arm1._x;
   var _loc1_ = avatar._ymouse - avatar.arm1._y;
   var _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   if(_loc3_ == 0)
   {
      _loc3_ = 1;
      _loc2_ = 1;
      _loc1_ = 0;
   }
   _loc2_ *= HAND_RADIUS / _loc3_;
   _loc1_ *= HAND_RADIUS / _loc3_;
   avatar.hand1._x = avatar.arm1._x + _loc2_;
   avatar.hand1._y = avatar.arm1._y + _loc1_;
}
function doLose()
{
   delete this.onEnterFrame;
   delete this.onMouseDown;
   var _loc2_ = this.attachMovie("LoseClip", "loseClip", this.getNextHighestDepth());
   _loc2_._x = 320;
   _loc2_._y = -_loc2_._height;
   _loc2_.vy = 0;
   _loc2_.btnRetry.onRelease = function()
   {
      char.loadScene("MineCart");
   };
   _loc2_.btnClose.onRelease = function()
   {
      char.loadScene("Mine01", 2900, 470);
   };
   _loc2_.onEnterFrame = function()
   {
      this.vy += -this._y / 16;
      this._y += this.vy;
      this.vy *= 0.8;
      if(Math.abs(this._y) <= 2 && Math.abs(this.vy) < 1)
      {
         this._y = 0;
         delete this.onEnterFrame;
      }
   };
}
function doFire()
{
   mineScroller.makeBullet(mineScroller._xmouse, mineScroller._ymouse);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
var HAND_RADIUS = 80;
var gravity = 1;
baseGround = 0;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "Descriptive Name";
roomNo = 0;
var char = mineScroller.cart.char;
var avatar;
_root.loadSceneChars(0);
