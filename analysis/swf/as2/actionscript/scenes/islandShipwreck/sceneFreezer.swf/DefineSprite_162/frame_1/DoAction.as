function initChef()
{
   char1.enterSave = char1.onEnterFrame;
   char1.sayFunction = resumeOomph;
   char1.iceFalling = false;
   char1.onEnterFrame = waitOomph;
   delete char1.onRollOver;
   char1.interaction = "none";
   char1.avatar.gotoAndStop(190);
   char1.avatar.head.mouth.gotoAndStop("angry");
   var _loc1_ = char1.avatar.head.eyes.pupils;
   _loc1_.enterSave = _loc1_.onEnterFrame;
   _loc1_.aimPt = char.coordinates;
   _loc1_.localPt = new flash.geom.Point(0,0);
   _loc1_.onEnterFrame = moveEyes;
}
function resumeOomph()
{
   this.avatar.head.mouth.gotoAndStop("angry");
   this.onEnterFrame = waitOomph;
}
function waitOomph()
{
   var _loc3_;
   if(this.iceFalling == true)
   {
      if(this._parent.currentHit != null || this._parent._y == this._parent.ground)
      {
         this.iceFalling = false;
         delete this.onEnterFrame;
         _loc3_ = Math.random();
         if(_loc3_ < 0.2)
         {
            _root.manualSay(this,"Ommph!");
         }
         else if(_loc3_ < 0.5)
         {
            _root.manualSay(this,"Hmmff!");
         }
         else if(_loc3_ < 0.7)
         {
            _root.manualSay(this,"Mrrmph!");
         }
         else
         {
            _root.manualSay(this,"Mmfph!");
         }
         this.avatar.head.mouth.gotoAndStop("angry");
      }
   }
   else if(this._parent.currentHit == null && this._parent._y != this._parent.ground)
   {
      this.iceFalling = true;
   }
}
function moveEyes()
{
   this.localPt.x = this.aimPt.x;
   this.localPt.y = this.aimPt.y;
   this.globalToLocal(this.localPt);
   rad1 = Math.atan((this.localPt.y - this.pupil1._y) / (this.localPt.x - this.pupil1._x));
   degrees1 = 180 * rad1 / 3.141592653589793;
   if(this.localPt.x - this.pupil1._x >= 0)
   {
      rad1 += 3.141592653589793;
      degrees1 += 180;
   }
   this.pupil1._rotation = degrees1;
   rad2 = Math.atan((this.localPt.y - this.pupil2._y) / (this.localPt.x - this.pupil2._x));
   degrees2 = 180 * rad2 / 3.141592653589793;
   if(this.localPt.x - this.pupil2._x >= 0)
   {
      degrees2 += 180;
   }
   this.pupil2._rotation = degrees2;
   if(this._parent._currentframe == 1 || this._parent._currentframe == 2)
   {
      this._parent.eyelids._y = this.pupil1._y - 10 * Math.sin(rad1) - 65;
      this._parent._parent.eyelashes._y = this.pupil1._y - 10 * Math.sin(rad1) - 32;
      if(Math.sin(rad1) > 0)
      {
         this._parent.eyelids._rotation = -4 * Math.sin(rad1);
      }
      else
      {
         this._parent.eyelids._rotation = 0;
      }
   }
   else
   {
      this._parent._parent.eyelashes._y = -32;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",16703704,6048834,"open",5,"SRflask",1,"SRflask","SRflask","mtTwain",1,"spatulla","SRflask",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   initChef();
   iceBlock.groundClip = blockPlat;
   freezerExit.desc = ["GalleyS4",299,654];
   freezerExit.labelText = "EXIT";
   freezerExit.angle = 360;
   initBoxes();
   wonGame = char.avatar.checkEvent("shipwreck_wonFreezer");
   if(wonGame != true)
   {
      initIceBlock();
      initThermometer();
   }
   else
   {
      iceBlock._visible = false;
      boxPlat._visible = false;
      thermometer._visible = false;
   }
   initIce();
}
function init2()
{
   bg.freezerPress = bg.onPress;
   bg.onPress = doBgPress;
   if(wonGame != true)
   {
      this.onEnterFrame = doUpdate;
   }
   else
   {
      this.onEnterFrame = doRepeatUpdate;
   }
}
function doBgPress()
{
   targetBox = null;
   bg.freezerPress();
}
function initBoxes()
{
   var _loc3_ = box0_0;
   var _loc8_;
   var _loc6_;
   var _loc7_ = {};
   BOX_HEIGHT = _loc3_._height;
   BOX_WIDTH = _loc3_._width;
   boxes = new Array(ROWS);
   var _loc5_ = 0;
   var _loc4_;
   while(_loc5_ < ROWS)
   {
      boxes[_loc5_] = new Array(COLS);
      _loc4_ = 0;
      while(_loc4_ < COLS)
      {
         _loc3_ = this["box" + _loc5_ + "_" + _loc4_];
         mc = this.createEmptyMovieClip("bbox" + _loc5_ + "_" + _loc4_,this.getNextHighestDepth());
         mc.row = _loc5_;
         mc.col = _loc4_;
         _loc6_ = _loc7_[_loc3_.boxType];
         if(_loc6_ == null)
         {
            _loc6_ = bitmapBox(_loc3_);
            _loc7_[_loc3_.boxType] = _loc6_;
         }
         mc.bitClip = mc.createEmptyMovieClip("bitClip",1);
         mc.bitClip.attachBitmap(_loc6_,1,null,true);
         mc.bitClip._x = (- BOX_WIDTH) / 2;
         mc.bitClip._y = - BOX_HEIGHT;
         mc.boxType = _loc3_.boxType;
         mc._x = _loc3_._x + BOX_WIDTH / 2;
         mc._y = _loc3_._y + BOX_HEIGHT;
         mc.onRelease = clickBox;
         mc.targetFunction = breakBox;
         mc.onRollOver = _root.useArrow;
         boxes[_loc5_][_loc4_] = mc;
         mc.swapDepths(_loc3_);
         _loc3_.removeMovieClip();
         _loc4_ = _loc4_ + 1;
      }
      _loc5_ = _loc5_ + 1;
   }
}
function initIce()
{
   ice1.count = 4;
   ice2.count = 2;
   ice1.vx = ice2.vx = ice1.vy = ice2.vy = 0;
   boxes[0][4].ice = boxes[1][4].ice = ice2;
   boxes[2][1].ice = boxes[2][2].ice = boxes[3][1].ice = boxes[3][2].ice = ice1;
}
function bitmapBox(box)
{
   var _loc1_ = new flash.display.BitmapData(box._width,box._height,true,0);
   _loc1_.draw(box);
   return _loc1_;
}
function initIceBlock()
{
   BLOCK_ROW = Math.floor((ROWS - 1) * Math.random());
   BLOCK_COL = Math.floor((COLS - 1) * Math.random());
   var _loc1_ = boxes[BLOCK_ROW][BLOCK_COL];
   iceBlock._x = _loc1_._x + BOX_WIDTH / 2;
   iceBlock._y = _loc1_._y + 0.8 * BOX_HEIGHT;
   _loc1_.goalBlock = true;
   boxes[BLOCK_ROW + 1][BLOCK_COL].goalBlock = true;
   boxes[BLOCK_ROW][BLOCK_COL + 1].goalBlock = true;
   boxes[BLOCK_ROW + 1][BLOCK_COL + 1].goalBlock = true;
   iceBlock.goalCount = 4;
}
function initThermometer()
{
   curTemp = MAX_TEMP;
   thermometer.starty = thermometer.curArrow._y;
   thermometer.coldClip._visible = false;
}
function clickBox()
{
   targetBox = this;
   char.clickClipTarget(this);
}
function breakBox(b)
{
   delete b.onRelease;
   delete b.targetFunction;
   delete b.onRollOver;
   b._visible = false;
   var _loc2_;
   var _loc3_;
   var _loc5_ = 0;
   while(_loc5_ < 3)
   {
      _loc3_ = this.getNextHighestDepth();
      _loc2_ = this.attachMovie("BoxDebris","debris" + _loc3_,_loc3_);
      _loc2_.gotoAndStop(1 + Math.floor(_loc2_._totalframes * Math.random()));
      _loc2_._rotation = 360 * Math.random();
      _loc2_.vx = -12 + 24 * Math.random();
      _loc2_.vy = 4 - 20 * Math.random();
      _loc2_._x = b._x;
      _loc2_._y = b._y;
      _loc2_.onEnterFrame = doDebris;
      _loc5_ = _loc5_ + 1;
   }
   var _loc6_ = b.boxType + "Debris";
   _loc5_ = 0;
   while(_loc5_ < 4)
   {
      _loc3_ = this.getNextHighestDepth();
      _loc2_ = this.attachMovie(_loc6_,"debris" + _loc3_,_loc3_);
      _loc2_.gotoAndStop(1 + Math.floor(_loc2_._totalframes * Math.random()));
      _loc2_._rotation = 360 * Math.random();
      _loc2_.vx = -12 + 24 * Math.random();
      _loc2_.vy = 4 - 20 * Math.random();
      _loc2_._x = b._x;
      _loc2_._y = b._y;
      _loc2_.onEnterFrame = doDebris;
      _loc5_ = _loc5_ + 1;
   }
   if(b.goalBlock == true)
   {
      iceBlock.goalCount--;
      if(iceBlock.goalCount <= 0)
      {
         blockFreed();
      }
   }
   if(b.ice != null)
   {
      b.ice.count--;
      if(b.ice.count == 0)
      {
         b.ice.onEnterFrame = doDebris;
      }
   }
}
function checkBoxDist()
{
   var _loc2_ = targetBox._x - char._x;
   var _loc1_ = targetBox._y - char._y + 50;
   if(Math.abs(_loc2_) <= 40 && Math.abs(_loc1_) < 60)
   {
      breakBox(targetBox);
      char.targetClip = targetBox = null;
      char.trackingClip = false;
      char.targetX = char._x;
      char.targetY = char._y;
   }
}
function doRepeatUpdate()
{
   if(targetBox != null)
   {
      checkBoxDist();
   }
}
function doUpdate()
{
   if(targetBox != null)
   {
      checkBoxDist();
   }
   curTemp -= 0.02;
   with(thermometer)
   {
      curArrow._y = mercury._y = starty + (curTemp - MAX_TEMP) / (MIN_TEMP - MAX_TEMP) * (minArrow._y - starty);
   }
   if(iceBlock.currentHit == doorPlatform)
   {
      delete this.onEnterFrame;
      doWin();
   }
   else if(curTemp <= MIN_TEMP)
   {
      delete this.onEnterFrame;
      doLose();
   }
}
function blockFreed()
{
   iceBlock.vy = 0;
   iceBlock.swapDepths(this.getNextHighestDepth());
   char1.onRelease = function()
   {
      _root.manualSay(char,"The chef! He\'s frozen\nsolid!");
   };
   iceBlock.onEnterFrame = doBlockFall;
}
function doBlockFall()
{
   this.vy += 1;
   this._y += this.vy;
   if(this._y >= baseGround)
   {
      delete this.onEnterFrame;
      this._y = baseGround;
      this.nextFrame();
   }
}
function doDebris()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += 1;
   if(this._y >= downLimit)
   {
      this.removeMovieClip();
   }
}
function doLose()
{
   _root.takeClick._visible = true;
   makeFadeBox();
   char.sayFunction = function()
   {
      _root.camera.scene.onEnterFrame = fadeOut;
   };
   _root.manualSay(char,"I better take a break\nbefore I freeze.");
}
function doWin()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.avatar.completeEvent("shipwreck_wonFreezer");
   makeFadeBox();
   char.sayFunction = function()
   {
      _root.camera.scene.onEnterFrame = fadeOut;
   };
   _root.manualSay(char,"Let\'s get you out\nof here.");
}
function makeFadeBox()
{
   var _loc3_ = this.createEmptyMovieClip("freezeFader",this.getNextHighestDepth());
   _loc3_._x = - _root.camera._x - 40;
   _loc3_._y = - _root.camera._y - 40;
   _loc3_.beginFill(0,100);
   _loc3_.lineTo(680,0);
   _loc3_.lineTo(680,500);
   _loc3_.lineTo(0,500);
   _loc3_.lineTo(0,0);
   _loc3_.endFill();
   _loc3_._alpha = 0;
}
function fadeOut()
{
   freezeFader._alpha += 8;
   if(freezeFader._alpha >= 100)
   {
      delete this.onEnterFrame;
      char.loadScene("GalleyS4",299,654);
   }
}
baseGround = 430;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Freezer";
roomNo = 581;
var MIN_TEMP = 70;
var MAX_TEMP = 98.6;
var ROWS = 5;
var COLS = 5;
var BOX_HEIGHT;
var BOX_WIDTH;
var BLOCK_ROW;
var BLOCK_COL;
var boxes;
var targetBox;
var curTemp;
var wonGame;
var char1 = iceBlock.npc;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
