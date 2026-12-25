function init()
{
   char._visible = false;
   bm_bg = new flash.display.BitmapData(640,480,false,16777215);
   bm_bg.draw(vectorArt);
   bgClip = this.createEmptyMovieClip("myBG",BG_DEPTH);
   bgClip._x = bg._y = 0;
   bgClip.attachBitmap(bm_bg,1,"always",true);
   char._visible = true;
   makePhoto();
   vectorArt._visible = false;
   bgClip.setMask(myCam);
   initCamera();
   loadChars();
}
function initCamera()
{
   myCam._width = WIDTH;
   myCam._height = HEIGHT;
   myCam.vx = 0;
   myCam.vy = 0;
   myCam.driftAngle = Math.random() * 2 * 3.141592653589793;
   overlay._x = myCam._x;
   overlay._y = myCam._y;
   offx = 0;
   offy = 0;
}
function makePhoto()
{
   bm_photo = new flash.display.BitmapData(WIDTH,HEIGHT,true,10853505);
   photoClip.swapDepths(PHOTO_DEPTH);
   photoClip.attachBitmap(bm_photo,1,"always",true);
   photoClip.filters = myFilters.filters;
}
function startGame()
{
   myCam.onEnterFrame = moveCam;
   ptList = new Array(MAX_PTS);
   startExpose();
}
function startExpose()
{
   t = 0;
   ticksTotal = EXPOSE_TIME * 31;
   var _loc2_ = 1 / ticksTotal;
   vectorArt._visible = false;
   photoMatrix = new flash.geom.Matrix();
   this.onEnterFrame = expose;
}
function moveCam()
{
   myCam.vx += (myCam._parent._xmouse + offx - myCam._x) / 16;
   myCam.vy += (myCam._parent._ymouse + offy - myCam._y) / 16;
   myCam.driftAngle += (-2 + 4 * Math.random()) * 0.017453292519943295;
   offx = 100 * Math.cos(myCam.driftAngle);
   offy = 100 * Math.sin(myCam.driftAngle);
   myCam.vx *= 0.8;
   myCam.vy *= 0.8;
   myCam._x += myCam.vx;
   myCam._y += myCam.vy;
}
function expose()
{
   var _loc1_ = Math.sqrt(myCam.vx * myCam.vx + myCam.vy * myCam.vy);
   if(_loc1_ <= 4)
   {
      blendAmt += 0.06;
   }
   else if(_loc1_ > 8)
   {
      blendAmt /= 2 * _loc1_;
   }
   overlay._x = myCam._x;
   overlay._y = myCam._y;
   ptList[t % MAX_PTS] = {x:myCam._x,y:myCam._y};
   var _loc2_;
   if(t++ == ticksTotal)
   {
      showPhoto();
   }
   else
   {
      _loc2_ = 100 / d;
      rect.x = myCam._x - WIDTH / 2;
      rect.y = myCam._y - HEIGHT / 2;
      photoMatrix.tx = - (myCam._x - WIDTH / 2);
      photoMatrix.ty = - (myCam._y - HEIGHT / 2);
      bm_photo.merge(bm_bg,rect,origin,blendAmt,blendAmt,blendAmt,blendAmt);
   }
}
function showPhoto()
{
   delete this.onEnterFrame;
   delete myCam.onEnterFrame;
   bg._visible = false;
   myCam._visible = false;
   var _loc5_ = calcDeviation();
   var _loc4_ = vectorArt._x + char._x - avgx;
   var _loc3_ = vectorArt._y + char._y - avgy;
   var _loc6_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc5_ > 10)
   {
      _root.camera.scene.losePhoto(true);
   }
   else if(_loc6_ > 100)
   {
      _root.camera.scene.losePhoto(false);
   }
   else
   {
      _root.camera.scene.winPhoto();
   }
}
function calcDeviation()
{
   var _loc4_ = ptList.length;
   this.avgx = 0;
   this.avgy = 0;
   var _loc3_ = 0;
   while(_loc3_ < _loc4_)
   {
      avgx += ptList[_loc3_].x;
      avgy += ptList[_loc3_].y;
      _loc3_ = _loc3_ + 1;
   }
   avgx /= _loc4_;
   avgy /= _loc4_;
   var _loc6_ = 0;
   var _loc5_ = 0;
   var _loc2_;
   _loc3_ = 0;
   while(_loc3_ < _loc4_)
   {
      _loc2_ = ptList[_loc3_].x - avgx;
      _loc6_ += _loc2_ * _loc2_;
      _loc2_ = ptList[_loc3_].y - avgy;
      _loc5_ += _loc2_ * _loc2_;
      _loc3_ = _loc3_ + 1;
   }
   return Math.sqrt((_loc6_ + _loc5_) / _loc4_);
}
function loadChars()
{
   this.char = vectorArt.char;
   var _loc2_ = new MovieClipLoader();
   _loc2_.loadClip("char.swf",char);
   this.createEmptyMovieClip("loadCheck",1);
   loadCheck.onEnterFrame = function()
   {
      if(char.loadingFinished == true && char.avatar.partsLoading <= 0)
      {
         initChars();
         this.removeMovieClip();
      }
   };
}
function doIntro()
{
   var _loc2_ = this.attachMovie("IntroClip","introClip",INTRO_DEPTH);
   _loc2_._x = 320;
   _loc2_._y = - _loc2_._height;
   _loc2_.vy = 0;
   _loc2_.btnStart.onRelease = function()
   {
      delete this.onRelease;
      this._parent.vy = 8;
      this._parent.onEnterFrame = retract;
   };
   _loc2_.onEnterFrame = function()
   {
      this.vy += (- this._y) / 16;
      this._y += this.vy;
      this.vy *= 0.8;
      if(Math.abs(this._y) <= 1 && Math.abs(this.vy) < 1)
      {
         this._y = 0;
         delete this.onEnterFrame;
      }
   };
}
function retract()
{
   this._y += this.vy;
   this.vy += -3;
   if(this._y < -0.75 * this._height)
   {
      delete this.onEnterFrame;
      startGame();
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   this.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      bm_bg.draw(vectorArt);
      doIntro();
   };
}
var EXPOSE_TIME = 12;
var MAX_PTS = 62;
var BG_DEPTH = 10;
var PHOTO_DEPTH = 100;
var INTRO_DEPTH = 1000;
var X = 100;
var Y = 100;
var WIDTH = 300;
var HEIGHT = 200;
var bm_bg;
var bm_photo;
var photoClip;
var alphaClip;
var bgClip;
var photoMatrix;
var origin = new flash.geom.Point(0,0);
var rect = new flash.geom.Rectangle(0,0,WIDTH,HEIGHT);
var offx;
var offy;
var ticksTotal;
var t = 0;
var blendAmt = 0;
var ptList;
var char = vectorArt.char;
init();
