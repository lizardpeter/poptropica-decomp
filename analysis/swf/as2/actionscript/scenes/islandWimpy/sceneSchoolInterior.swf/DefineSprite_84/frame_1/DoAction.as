function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("WimpyLoadCheck",getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function init()
{
   enteredSchool = char.avatar.checkEvent("wimpy_enteredSchool");
   beatWizard = char.avatar.checkEvent("wimpy_beatTwistedWizard");
   if(enteredSchool != true)
   {
      char.avatar.completeEvent("wimpy_enteredSchool");
      chasedManny = false;
   }
   else
   {
      chasedManny = true;
      Manny._visible = false;
      delete Manny.onEnterFrame;
      spreadScraps();
   }
   initExits();
   initFountains();
   initLocker();
   initDoorClicks();
}
function init2()
{
   if(enteredSchool != true)
   {
      this.onEnterFrame = waitMannyRun;
   }
}
function waitMannyRun()
{
   var _loc3_ = Manny._x - char._x;
   if(Math.abs(_loc3_) < 200)
   {
      _root.takeClick._visible = true;
      panChar = Manny;
      onPan = startManny;
      this.onEnterFrame = waitPan;
   }
}
function initDoorClicks()
{
   var _loc4_ = 0;
   var _loc3_ = this["doorClick" + _loc4_];
   while(_loc3_ != null)
   {
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = clickDoor;
      _loc3_._alpha = 0;
      _loc4_ = _loc4_ + 1;
      _loc3_ = this["doorClick" + _loc4_];
   }
}
function clickDoor()
{
   this.targetFunction = sayLocked;
   char.clickClipTarget(this);
}
function sayLocked()
{
   _root.manualSay(char,"It\'s locked.");
}
function initFountains()
{
   var _loc2_ = fountain0;
   _loc2_._alpha = 0;
   _loc2_.onPress = startFountain;
   _loc2_.onRelease = _loc2_.onReleaseOutside = stopFountain;
   _loc2_.onRollOver = _root.useArrow;
   _loc2_ = fountain1;
   _loc2_._alpha = 0;
   _loc2_.onPress = startFountain;
   _loc2_.onRelease = _loc2_.onReleaseOutside = stopFountain;
   _loc2_.onRollOver = _root.useArrow;
   splashClip = fountains.createEmptyMovieClip("splash",10000);
   splashClip._x = splashClip._y = 0;
   splashClip.filters = [new flash.filters.GlowFilter(0,1,2,2,2)];
}
function waitPan()
{
   var _loc4_ = panChar._x;
   var _loc3_ = panChar._y;
   if(_loc4_ > rightLimit - 320)
   {
      _loc4_ = rightLimit - 320;
   }
   else if(_loc4_ < 320)
   {
      _loc4_ = 320;
   }
   if(_loc3_ < 240)
   {
      _loc3_ = 240;
   }
   else if(_loc3_ > downLimit - 240)
   {
      _loc3_ = downLimit - 240;
   }
   _loc4_ += _root.camera._x - 320;
   _loc3_ += _root.camera._y - 240;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 400)
   {
      delete this.onEnterFrame;
      onPan();
   }
}
function runToLocker()
{
   char.clickClipTarget(lockerTarget);
}
function arriveLocker()
{
   if(char.avatar.checkItem(gameGuideNum) == true || beatWizard == true)
   {
      _root.manualSay(char,"I don\'t need anything\nelse from there.");
   }
   else if(char.avatar.checkItem(comboPaperNum) != true)
   {
      _root.manualSay(char,"I don\'t know the\ncombination.");
   }
   else
   {
      _root.popup("Wimpy/comboLock.swf",true,true);
   }
}
function rightCombo()
{
   _root.closePopup();
   lockerFront.gotoAndStop(2);
   _root.pickedItem = gameGuideNum;
   _root.popup("getcard.swf");
   char.avatar.getItem(gameGuideNum);
}
function wrongCombo()
{
   _root.closePopup();
   char.manualSay("That\'s not the right\ncombination.");
}
function startManny()
{
   char.clickClipTarget(Manny);
   _root.setExitClick(windowExit);
   chasedManny = true;
   Manny.canRun = true;
   Manny.reachedTargetFunction = bottomRun;
   Manny.clickClipTarget(mannyTarget1);
}
function bottomRun()
{
   Manny.reachedTargetFunction = endManny;
   Manny.clickClipTarget(mannyTarget2);
   char.clickClipTarget(Manny);
   _root.camera.scene.onEnterFrame = waitHitBin;
}
function waitHitBin()
{
   if(Manny._x > garbageBin._x - garbageBin._width)
   {
      delete this.onEnterFrame;
      hitBin();
   }
}
function endManny()
{
   Manny._visible = false;
   delete Manny.onEnterFrame;
   onPan = resumeScene;
   _root.camera.scene.onEnterFrame = waitPan;
   panChar = char;
}
function hitBin()
{
   function doBinPaper()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vx += 0.1;
      this.vy -= 0.1;
      if(this._x >= wide)
      {
         delete this.onEnterFrame;
      }
   }
   garbageBin.omega = 4;
   var _loc2_;
   var _loc3_;
   _loc3_ = 0;
   while(_loc3_ < 14)
   {
      _loc2_ = this.attachMovie("Paper",_loc2_ + _loc3_,attachDepth++);
      _loc2_.gotoAndStop(1 + Math.floor(_loc2_._totalframes * Math.random()));
      _loc2_._x = garbageBin._x + garbageBin._width * (-0.5 + Math.random());
      _loc2_._y = garbageBin._y - 50 - 20 * Math.random();
      _loc2_.t = Math.random();
      _loc2_.vx = 12 + 12 * Math.random();
      _loc2_.vy = -20 - 10 * Math.random();
      _loc2_._xscale = 80 + 20 * Math.random();
      _loc2_._yscale = 80 + 20 * Math.random();
      _loc2_._rotation = 360 * Math.random();
      _loc2_.gRotate = -8 + 16 * Math.random();
      _loc2_.onEnterFrame = doPaper;
      _loc3_ = _loc3_ + 1;
   }
   _loc3_ = 0;
   _loc2_ = garbageBin["scrap" + _loc3_];
   var wide = 0.36 * garbageBin._width;
   while(_loc2_ != null)
   {
      _loc2_.vx = _loc2_.vy = 0;
      _loc2_.onEnterFrame = doBinPaper;
      _loc3_ = _loc3_ + 1;
      _loc2_ = garbageBin["scrap" + _loc3_];
   }
   garbageBin.onEnterFrame = function()
   {
      this.omega = 0.94 * (this.omega + 1);
      this._rotation += this.omega;
      if(this._rotation > 90)
      {
         this.omega *= -0.6;
         this._rotation = 90;
         if(Math.abs(this.omega) < 1)
         {
            delete this.onEnterFrame;
         }
      }
   };
}
function doPaper()
{
   this._x += this.vx + 4 * Math.cos(this.t);
   this._y += this.vy + 0.5 * Math.sin(this.t);
   this.t += 0.1;
   this.vy = 0.7 * (this.vy + 80 / this._xscale);
   this.vx *= 0.9;
   this._rotation += (this.gRotate - this._rotation) / 4;
   if(this._y >= baseGround + 10)
   {
      delete this.onEnterFrame;
   }
}
function spreadScraps()
{
   garbageBin._rotation = 90;
   var _loc3_;
   var _loc2_;
   _loc3_ = 0;
   while(_loc3_ < 12)
   {
      _loc2_ = this.attachMovie("Paper",_loc2_ + _loc3_,attachDepth++);
      _loc2_.gotoAndStop(1 + Math.floor(_loc2_._totalframes * Math.random()));
      _loc2_._x = 4 + garbageBin._x + garbageBin._height + 10 * _loc3_ + 40 * Math.random();
      _loc2_._y = baseGround + 10 + 10 * Math.random();
      _loc2_._xscale = 80 + 20 * Math.random();
      _loc2_._yscale = 80 + 20 * Math.random();
      _loc2_._rotation = -6 + 12 * Math.random();
      _loc3_ = _loc3_ + 1;
   }
   _loc3_ = 0;
   _loc2_ = garbageBin["scrap" + _loc3_];
   while(_loc2_ != null)
   {
      _loc3_ = _loc3_ + 1;
      _loc2_._y = -80 + -30 * Math.random();
      _loc2_._x = 30 * Math.random();
      _loc2_ = garbageBin["scrap" + _loc3_];
   }
}
function startFountain()
{
   var _loc3_ = fountains.attachMovie("Fount","ft" + fountDepth,fountDepth++);
   _loc3_.user = _root.camera.scene;
   _loc3_._x = this._x;
   _loc3_._y = this._y;
   _loc3_.doRun();
   this.curLiquid = _loc3_;
}
function resumeScene()
{
   _root.takeClick._visible = false;
}
function stopFountain()
{
   this.curLiquid.doStop();
   this.curLiquid = null;
}
function doSplash(fount, x, y)
{
   var _loc2_ = splashClip.getNextHighestDepth();
   var _loc1_ = splashClip.attachMovie("Drop","d" + _loc2_,_loc2_);
   _loc1_._x = fount._x + x;
   _loc1_._y = fount._y + y;
   _loc1_.vx = -8 + 16 * Math.random();
   _loc1_.vy = -6 - 2 * Math.random();
   _loc1_.onEnterFrame = doFall;
}
function doFall()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vx *= 0.9;
   this._xscale = this._yscale -= 4;
   this.vy += gravity;
   if(this.vy > 8)
   {
      this.removeMovieClip();
   }
}
function initLocker()
{
   if(char.avatar.checkItem(gameGuideNum) == true)
   {
      lockerFront.gotoAndStop(2);
   }
   else
   {
      lockerFront.gotoAndStop(1);
   }
   lockerFront.onRollOver = _root.useArrow;
   lockerFront.onRelease = runToLocker;
   lockerTarget.targetFunction = arriveLocker;
}
function initExits()
{
   rightExit.desc = ["SchoolExterior",1652,1181];
   rightExit.angle = 0;
   rightExit.scale = -100;
   rightExit.labelText = "LEAVE SCHOOL";
   windowExit.desc = ["SchoolExterior",891,606];
   windowExit.angle = 360;
   windowExit.scale = 100;
   windowExit.labelText = "LEAVE SCHOOL ";
   if(chasedManny == false)
   {
      windowExit.onRelease = function()
      {
         _root.manualSay(char,"I think Manny is still in here.");
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([Manny]);
}
function initWimpyChars()
{
   Manny.createNPC(0,0,0,0);
   Manny.avatar.nextFrame();
   Manny.highJump = -30;
   Manny.checkHits = true;
   Manny.Static = true;
   loadSharedContent();
}
baseGround = 885;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "School Interior";
roomNo = 426;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var chasedManny;
var enteredSchool;
var beatWizard;
var onPan;
var attachDepth = 100;
var splashClip;
var fountDepth = 100;
