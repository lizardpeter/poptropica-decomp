function init()
{
   if(char.avatar.checkEvent("myth_sphinxWet") == true)
   {
      swimHit.id = "hit";
      delete base.id;
      bgVector.gotoAndStop(2);
      char.setMask(charMask);
      wfx._visible = true;
   }
   else
   {
      bgVector.gotoAndStop(1);
   }
   _root.makeBackground();
   initBitmap();
   initWater();
   linkWater();
   initBridges();
   initLevers();
   mazeExit._visible = false;
   door.targetFunction = tryDoor;
   door.onRelease = doClick;
   door.onRollOver = _root.useArrow;
   initSphinx();
   initFlower();
   initOlive();
   if(char.avatar.checkItem(171) || char.avatar.checkEvent("myth_usedPomegranates"))
   {
      fruit._visible = false;
   }
   else
   {
      fruit.funcName = "itemHit";
      fruit.item = 171;
      fruit.id = "hit";
   }
}
function init2()
{
   startFlow(w0);
   this.onEnterFrame = doUpdate;
   canvas.onEnterFrame = doCanvas;
}
function initOlive()
{
   olive.onRollOver = _root.useArrow;
   olive.onRelease = function()
   {
      _root.athenaText = "Music can open up new doors.";
      _root.popup("Myth/athena.swf",true,true);
   };
}
function initBitmap()
{
   var _loc3_ = this.attachMovie("WaterPart","wp",100);
   _loc3_._x = -1000;
   _loc3_._y = -1000;
   my_bm = new flash.display.BitmapData(BM_WIDTH,BM_HEIGHT,false);
   my_bm.draw(_loc3_);
   mat1 = new flash.geom.Matrix();
   var _loc2_ = box._height / BM_HEIGHT;
   BM_WIDTH = BM_WIDTH * _loc2_ * 0.8660254037844387;
   mat1.rotate(0.5235987755982988);
   mat1.scale(_loc2_,_loc2_);
   mat2 = new flash.geom.Matrix();
   mat2.rotate(1.5707963267948966);
   mat2.scale(_loc2_,_loc2_);
   _loc3_.removeMovieClip();
}
function initWater()
{
   var _loc3_ = 0;
   var _loc2_ = this["w" + _loc3_];
   while(_loc2_ != null)
   {
      _loc2_._visible = false;
      _loc2_.flowing = false;
      _loc2_.falls = false;
      makeRect(_loc2_);
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["w" + _loc3_];
   }
   _loc3_ = 0;
   _loc2_ = this["f" + _loc3_];
   while(_loc2_ != null)
   {
      _loc2_._visible = false;
      _loc2_.flowing = false;
      _loc2_.foam = this["foam" + _loc3_];
      _loc2_.falls = true;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["f" + _loc3_];
   }
   flowing = new Array();
   foam0.cnt = foam1.cnt = foam2.cnt = foam3.cnt = 0;
}
function makeRect(w)
{
   var _loc9_ = w._rotation / DEG_PER_RAD;
   var _loc6_ = Math.sin(_loc9_);
   var _loc7_ = Math.cos(_loc9_);
   var _loc5_ = new Array(3);
   var _loc3_ = box._width * w._xscale / 100;
   var _loc8_ = box._height * w._yscale / 100;
   var _loc2_ = w._x + _loc3_ * _loc7_;
   var _loc1_ = w._y + _loc3_ * _loc6_;
   _loc5_[0] = {x:_loc2_,y:_loc1_};
   _loc2_ += (- _loc8_) * _loc6_;
   _loc1_ += _loc8_ * _loc7_;
   _loc5_[1] = {x:_loc2_,y:_loc1_};
   _loc2_ -= _loc3_ * _loc7_;
   _loc1_ -= _loc3_ * _loc6_;
   _loc5_[2] = {x:_loc2_,y:_loc1_};
   w.pts = _loc5_;
}
function linkWater()
{
   lever0.control = w0;
   w0.nxt = f0;
   w0.alt = w2;
   f0.nxt = w1;
   lever1.control = w2;
   w2.nxt = w3;
   w2.alt = f1;
   f1.nxt = w4;
   bridge1.control = w4;
   w4.alt = w5;
   lever2.control = w5;
   w5.nxt = w6;
   w5.alt = f2;
   f2.nxt = w7;
   bridge2.control = w7;
   w7.alt = w8;
   lever3.control = w8;
   w8.nxt = w9;
   w8.alt = f3;
}
function initBridges()
{
   var _loc5_;
   var _loc4_;
   var _loc3_ = 1;
   while(_loc3_ <= 2)
   {
      _loc4_ = this["btn" + _loc3_];
      _loc5_ = this["bridge" + _loc3_];
      _loc4_.onRollOver = _root.useArrow;
      _loc4_.onPress = doClick;
      _loc4_._alpha = 0;
      _loc4_.targ = _loc5_;
      _loc4_.targetFunction = pushBridge;
      _loc5_.myHit = this["bHit" + _loc3_];
      _loc5_.myHit.id = null;
      _loc5_.isDown = false;
      _loc3_ = _loc3_ + 1;
   }
   bridge1._xscale = -100;
}
function initLevers()
{
   var _loc2_;
   lever0.turnState = LEFT;
   lever1.turnState = RIGHT;
   lever2.turnState = LEFT;
   lever3.turnState = RIGHT;
   var _loc3_ = 0;
   while(_loc3_ < levers.length)
   {
      _loc2_ = levers[_loc3_];
      _loc2_.onRollOver = _root.useArrow;
      _loc2_.onPress = doClick;
      _loc2_.targetFunction = doLever;
      if(_loc2_.turnState == LEFT)
      {
         _loc2_._rotation = MIN_THETA;
      }
      else
      {
         _loc2_._rotation = MAX_THETA;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function doClick()
{
   char.clickClipTarget(this);
}
function tryDoor()
{
   _root.manualSay(char,"It won\'t open.");
}
function doUpdate()
{
   gTimer += 10;
   if(gTimer > 1000)
   {
      gTimer %= BM_WIDTH;
   }
   mat2.ty = (mat2.ty + 10) % BM_WIDTH;
}
function pushBridge()
{
   char.avatar.gotoAndPlay("push");
   if(this == btn1)
   {
      char._xscale = char.charScale;
   }
   else if(this == btn2)
   {
      char._xscale = - char.charScale;
   }
   this.t = 0;
   this.onEnterFrame = waitPush;
   _root.takeClick._visible = true;
   delete this.onPress;
   delete this.onRollOver;
   delete this.onRelease;
   this._visible = false;
}
function waitPush()
{
   if(++this.t >= 30)
   {
      delete this.onEnterFrame;
      _root.takeClick._visible = false;
      char.avatar.gotoAndStop("stand");
      doBridge(this.targ);
      delete this.t;
      delete this.targ;
   }
}
function doBridge(b)
{
   b.isDown = true;
   b.omega = 0;
   if(b._xscale < 0)
   {
      b.mult = -1;
   }
   else
   {
      b.mult = 1;
   }
   b.myHit.id = "hit";
   b.onEnterFrame = bridgeFall;
   delete b.myHit;
}
function bridgeFall()
{
   this.omega = 0.98 * (this.omega + this.mult);
   this._rotation += this.omega;
   if(this._rotation * this.mult >= DOWN_THETA)
   {
      if(Math.abs(this.omega) > 3)
      {
         this.omega *= -0.94;
      }
      else
      {
         this._rotation = DOWN_THETA * this.mult;
         delete this.onEnterFrame;
         doSwitch(this.control);
      }
   }
}
function openDoor()
{
   function doOpen()
   {
      this._y -= 2;
      if(this._y <= dy)
      {
         delete this.onEnterFrame;
         this._y = dy;
         panChar = char;
      }
   }
   if(mazeExit._visible == true)
   {
      return undefined;
   }
   mazeExit._visible = true;
   delete door.onRelease;
   delete door.onRollOver;
   delete door.targetFunction;
   var dy = door._y - 0.4 * door._height;
   panChar = door;
   door.onEnterFrame = doOpen;
}
function doLever()
{
   char.avatar.gotoAndPlay("pointitem");
   delete this.onPress;
   this.t = 0;
   if(this.turnState == LEFT)
   {
      this.onEnterFrame = turnRight;
   }
   else
   {
      this.onEnterFrame = turnLeft;
   }
   this.turnState = !this.turnState;
}
function turnLeft()
{
   this.t += 0.02;
   if(this.t >= 1.5707963267948966)
   {
      this.onPress = doClick;
      this._rotation = MIN_THETA;
      delete this.onEnterFrame;
      doSwitch(this.control);
   }
   else
   {
      this._rotation = MAX_THETA + (MIN_THETA - MAX_THETA) * Math.sin(this.t);
   }
}
function turnRight()
{
   this.t += 0.02;
   if(this.t >= 1.5707963267948966)
   {
      this.onPress = doClick;
      this._rotation = MAX_THETA;
      delete this.onEnterFrame;
      doSwitch(this.control);
   }
   else
   {
      this._rotation = MIN_THETA + (MAX_THETA - MIN_THETA) * Math.sin(this.t);
   }
}
function doSwitch(w)
{
   var _loc2_ = w.alt;
   w.alt = w.nxt;
   w.nxt = _loc2_;
   if(w.flowing == false)
   {
      return undefined;
   }
   if(w.nxt != null && w.nxt.flowing == false)
   {
      startFlow(w.nxt);
   }
   if(w.alt != null && w.alt.flowing == true)
   {
      stopFlow(w.alt);
   }
}
function startFlow(w)
{
   w.flowing = true;
   if(w.falls == true)
   {
      w.onEnterFrame = bitFall;
      w.foam.onEnterFrame = doFoam;
      w._visible = true;
      if(w == f3)
      {
         floodScene();
      }
   }
   else
   {
      flowing.push(w);
   }
   if(w.nxt != null && w.nxt.flowing == false)
   {
      startFlow(w.nxt);
   }
}
function stopFlow(w)
{
   if(w.nxt != null && w.nxt.flowing == true)
   {
      stopFlow(w.nxt);
   }
   if(w.falls == true)
   {
      delete w.onEnterFrame;
      delete w.foam.onEnterFrame;
      w._visible = false;
      w.flowing = false;
      return undefined;
   }
   var _loc1_ = flowing.length - 1;
   while(_loc1_ >= 0)
   {
      if(flowing[_loc1_] == w)
      {
         mySplice(flowing,_loc1_);
         break;
      }
      _loc1_ = _loc1_ - 1;
   }
   w.flowing = false;
}
function floodScene()
{
   char.setMask(charMask);
   wfx._visible = true;
   this.bgVector.nextFrame();
   _root.makeBackground();
   delete base.id;
   swimHit.id = "hit";
   char.avatar.completeEvent("myth_sphinxWet");
   if(char.avatar.checkEvent("myth_hasFlower") == false)
   {
      flower._visible = true;
   }
}
function initSphinx()
{
   head.midx = head._x;
   head.midy = head._y;
   head.xr = 0;
   head.yr = 0;
   head.t = 0;
   head.destr = 0;
   head.isObject = true;
   head.coordinates = {x:head._x,y:head._y};
   head.talkHeight = 30;
   head.mouth.stop();
}
function doAwake()
{
   this.t += 0.08;
   var _loc2_ = char._x - head._x;
   var _loc5_ = char._y - 80 - head._y;
   this.destr = DEG_PER_RAD * Math.atan2(_loc5_,_loc2_);
   if(this.destr < -35)
   {
      this.destr = -35;
   }
   else if(this.destr > 35)
   {
      this.destr = 35;
   }
   if(_loc2_ < -15)
   {
      this.destr *= -1;
      if(this._xscale != -100)
      {
         this._xscale = -100;
         this._x -= 20;
         this.midx -= 20;
         this._rotation = this.destr;
      }
   }
   else if(_loc2_ > 15)
   {
      if(this._xscale != 100)
      {
         this._xscale = 100;
         this._x += 20;
         this.midx += 20;
         this._rotation = this.destr;
      }
   }
   else
   {
      this.destr = this._rotation;
   }
   var _loc4_;
   var _loc3_;
   if(this.t >= 6)
   {
      this.t = 0;
      _loc4_ = Math.random();
      if(_loc4_ < 0.4)
      {
         this.xr = -5 + 10 * Math.random();
         if(Math.abs(this.xr) < 5)
         {
            this.xr = 5 * (this.xr / Math.abs(this.xr));
         }
         this.yr = 0;
      }
      else if(_loc4_ < 0.8)
      {
         this.yr = -10 + 20 * Math.random();
         if(Math.abs(this.yr) < 10)
         {
            this.yr = 10 * (this.yr / Math.abs(this.yr));
         }
         this.xr = 0;
      }
   }
   else
   {
      _loc3_ = Math.sin(this.t);
      this._x += (this.midx + this.xr * _loc3_ - this._x) / 10;
      this._y += (this.midy + this.yr * _loc3_ - this._y) / 10;
      this._rotation += (this.destr - this._rotation) / 10;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function doCanvas()
{
   this.clear();
   var _loc2_;
   var _loc3_;
   var _loc4_ = flowing.length - 1;
   while(_loc4_ >= 0)
   {
      _loc2_ = flowing[_loc4_];
      _loc3_ = _loc2_.pts;
      if(_loc2_._rotation < 0)
      {
         mat1.tx = - gTimer;
      }
      else
      {
         mat1.tx = gTimer;
      }
      canvas.beginBitmapFill(my_bm,mat1,true,true);
      canvas.moveTo(_loc2_._x,_loc2_._y);
      canvas.lineTo(_loc3_[0].x,_loc3_[0].y);
      canvas.lineTo(_loc3_[1].x,_loc3_[1].y);
      canvas.lineTo(_loc3_[2].x,_loc3_[2].y);
      canvas.lineTo(_loc2_._x,_loc2_._y);
      canvas.endFill();
      _loc4_ = _loc4_ - 1;
   }
}
function mySplice(a, i)
{
   a[i] = a[a.length - 1];
   a.length -= 1;
}
function initFlower()
{
   if(char.avatar.checkEvent("myth_sphinxWet") == true)
   {
      doFace("awake");
      if(char.avatar.checkEvent("myth_hasFlower") == true)
      {
         btnFlower._visible = false;
         flower._visible = false;
      }
   }
   else
   {
      doFace("sleep");
      flower._visible = false;
   }
   btnFlower.targetFunction = takeFlower;
   btnFlower.onRollOver = _root.useArrow;
   btnFlower.onRelease = doClick;
}
function takeFlower()
{
   doFace("awake");
   if(char.avatar.checkEvent("myth_sphinxWet") == true)
   {
      if(char.avatar.checkEvent("myth_hasFlower") == false)
      {
         flower._visible = false;
         btnFlower._visible = false;
         char.avatar.getItem(162);
         _root.pickedItem = 162;
         _root.popup("getcard.swf");
         head.phase = 6;
         getFunction = sphinxTalk;
         char.avatar.completeEvent("myth_hasFlower");
      }
   }
   else
   {
      head.sayFunction = sphinxTalk;
      char.sayFunction = sphinxTalk;
      head.phase = 1;
      if(char._x > head._x)
      {
         char._xscale = char.charScale;
      }
      else
      {
         char._xscale = - char.charScale;
      }
      _root.takeClick._visible = true;
      sphinxTalk();
   }
}
function doFace(type)
{
   head.mouth.gotoAndStop(type);
   head.eyes.gotoAndStop(type);
   if(type == "awake")
   {
      head.onEnterFrame = doAwake;
   }
}
function sphinxTalk()
{
   var _loc2_ = head.phase++;
   if(_loc2_ == 1)
   {
      panChar = head;
      head.mouth.gotoAndStop("talk");
      _root.manualSay(head,"To gain one of my flowers,\nyou must pass my test.");
   }
   else if(_loc2_ == 2)
   {
      panChar = char;
      head.mouth.gotoAndStop("awake");
      _root.manualSay(char,"What do I have to do?");
   }
   else if(_loc2_ == 3)
   {
      panChar = head;
      head.mouth.gotoAndStop("talk");
      _root.manualSay(head,"What once was wet is now dried up.");
   }
   else if(_loc2_ == 4)
   {
      head.mouth.gotoAndStop("talk");
      _root.manualSay(head,"When once again the water flows");
   }
   else if(_loc2_ == 5)
   {
      head.sayFunction = talkDone;
      head.mouth.gotoAndStop("talk");
      _root.manualSay(head,"Then I will grant you one red rose.");
      head.phase = 3;
   }
   else
   {
      panChar = head;
      head.mouth.gotoAndStop("talk");
      head.sayFunction = talkDone;
      getFunction = null;
      _root.manualSay(head,"Your fate awaits you.");
   }
}
function talkDone()
{
   head.mouth.gotoAndStop("awake");
   head.sayFunction = null;
   char.sayFunction = null;
   _root.takeClick._visible = false;
   panChar = char;
}
function bitFall()
{
   this.clear();
   this.beginBitmapFill(my_bm,mat2,true);
   this.moveTo(-18,0);
   this.lineTo(18,0);
   this.lineTo(55,150);
   this.lineTo(-55,150);
   this.endFill();
}
function doFoam()
{
   var _loc2_;
   var _loc3_ = 0;
   while(_loc3_ < 2)
   {
      _loc2_ = this.attachMovie("Foam","f" + this.cnt,this.cnt++);
      _loc2_._alpha = 50;
      _loc2_._x = -60 + 120 * Math.random();
      _loc2_.vx = -4 + 8 * Math.random();
      _loc2_.vy = -4 - 4 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 30 + 70 * Math.random();
      _loc2_._rotation = 180 * Math.random();
      _loc2_.onEnterFrame = fizz;
      _loc3_ = _loc3_ + 1;
   }
}
function fizz()
{
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
   this._xscale = this._yscale += 2;
   this._x += this.vx;
   this._y += this.vy;
   this.vx *= 0.96;
   this.vy += 1;
   if(this._y >= 0)
   {
      this.vy *= -1;
   }
}
baseGround = 2541.2;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Sphinx Garden";
roomNo = 273;
hasItems = false;
var BM_WIDTH = 400;
var BM_HEIGHT = 150;
var DEG_PER_RAD = 57.29577951308232;
var MIN_THETA = -90;
var MAX_THETA = 40;
var LEFT = false;
var RIGHT = true;
var DOWN_THETA = 100;
var levers = [lever0,lever1,lever2,lever3];
var flowing;
var my_bm;
var mat1;
var mat2;
var gTimer = 0;
_root.makeBackdrop();
_root.loadSceneChars(0);
wfx._visible = false;
