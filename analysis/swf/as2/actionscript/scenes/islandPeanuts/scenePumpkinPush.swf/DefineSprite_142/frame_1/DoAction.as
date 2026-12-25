function changeCloseButton()
{
   _root.savedCloseRelease = _root.popupClose.btnClose.onRelease;
   _root.popupClose.loadMovie("scenes/islandPeanuts/assets/CloseButton.swf");
}
function loadPeanutsChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandPeanuts/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("PeanutsLoadCheck",getNextHighestDepth());
   PeanutsLoadCheck.onEnterFrame = function()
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
                  changePeanutsMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changePeanutsEyes(this,this.curEyes);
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
         initPeanutsChars();
         this.removeMovieClip();
      }
   };
}
function changePeanutsAvatar(clip, newAvatar)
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
function changePeanutsMouth(clip, newMouth)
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
function changePeanutsEyes(clip, newEyes)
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
function makeNight()
{
   if(bd)
   {
      bdVector.nextFrame();
      _root.makeBackdrop();
   }
   if(bg)
   {
      bgVector.nextFrame();
      _root.makeBackground();
   }
   if(fg)
   {
      fgVector.nextFrame();
      _root.makeForeground();
   }
}
function init()
{
   Platform.InitWidth(this);
   initPumpkin();
   initSwings();
   initSectors();
   flag0.id = 0;
   flag1.id = 1;
   flag2.id = 2;
   saveObj = char.avatar.FunBrain_so.data.peanutsRollReset;
   var _loc3_;
   if(saveObj != null && saveObj.flag != null)
   {
      pumpkin._x = saveObj.x;
      pumpkin._y = saveObj.y;
      _loc3_ = saveObj.flag;
      while(_loc3_ >= 0)
      {
         this["flag" + _loc3_]._visible = true;
         _loc3_ = _loc3_ - 1;
      }
   }
   else
   {
      saveObj = {};
   }
   char._x = pumpkin._x + 70;
   char._y = pumpkin._y;
   _root.camera._x = - char._x + 320;
}
function init2()
{
   this.onEnterFrame = doRun;
   pumpkin.onEnterFrame = doPumpkin;
}
function initPumpkin()
{
   pumpkin.gotoAndStop(1);
   pumpkin.vx = pumpkin.vy = 0;
   pumpkin.radius = pumpkin._width / 2;
   pumpkin.omega = 0;
}
function doRun()
{
   var _loc5_ = sectors[Math.floor(pumpkin._x / SECTOR_LEN)];
   var _loc3_;
   if(_loc5_ == null)
   {
      return undefined;
   }
   var _loc2_ = _loc5_.length - 1;
   var _loc1_;
   var _loc4_;
   while(_loc2_ >= 0)
   {
      _loc3_ = _loc5_[_loc2_];
      if(_loc3_.hitTest(pumpkin) != false)
      {
         _loc1_ = _loc3_.doHit(pumpkin);
         if(_loc1_ != null)
         {
            if(_loc1_.fx != null)
            {
               pumpkin.vx += _loc1_.fx;
               pumpkin.vy += _loc1_.fy;
               _loc4_ = _loc1_.fx * _loc1_.fx + _loc1_.fy * _loc1_.fy;
               if(_loc1_.broken == true || Math.sqrt(_loc4_) > 26)
               {
                  doBreak();
                  doLose("Oops.");
                  return undefined;
               }
            }
            else if(_loc1_.stuck == true)
            {
               doLose("Uh oh, the\npumpkin\'s stuck.");
               return undefined;
            }
            if(_loc1_.fa != null)
            {
               pumpkin.omega += _loc1_.fa;
            }
         }
      }
      _loc2_ = _loc2_ - 1;
   }
}
function doLose(msg)
{
   delete this.onEnterFrame;
   delete pumpkin.onEnterFrame;
   _root.takeClick._visible = true;
   _root.loseScreenFrame = "PumpkinPush";
   char.sayFunction = doPopup;
   _root.manualSay(char,msg);
}
function doPopup()
{
   if(saveObj != null)
   {
      char.avatar.FunBrain_so.data.peanutsRollReset = saveObj;
      char.avatar.FunBrain_so.flush();
   }
   _root.takeClick._visible = false;
   _root.popup("Peanuts/loseScreen.swf");
}
function doPumpkin()
{
   var _loc1_ = char._y - 50 * char.charScale / 100 - pumpkin._y;
   var _loc2_ = pumpkin._x - char._x;
   if(Math.abs(_loc1_) < 80 && Math.abs(_loc2_) < pumpkin.radius + 30)
   {
      if(_loc1_ > 40 && pumpkin.vy > 0)
      {
         pumpkin.vy += -200 / _loc1_;
         if(pumpkin.vy < 0)
         {
            pumpkin.vy = 0;
         }
      }
      else
      {
         doPush(_loc2_);
      }
   }
   pumpkin._rotation += pumpkin.omega / RAD_PER_DEG;
   pumpkin.omega *= 0.98;
   pumpkin.vy += 1;
   pumpkin.vx *= 0.97;
   pumpkin.vy *= 0.97;
   pumpkin._x += pumpkin.vx;
   pumpkin._y += pumpkin.vy;
   if(pumpkin._y > baseGround)
   {
      doLose("Oops. I lost the pumpkin.");
      return undefined;
   }
   if(pumpkin._x < 475)
   {
      doWin();
   }
}
function doWin()
{
   delete pumpkin.onEnterFrame;
   delete this.onEnterFrame;
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   panChar = Lucy;
   _root.manualSay(Lucy,"Oh good, you got\nthe pumpkin here\nin one piece.");
   char.avatar.completeEvent("peanuts_movedPumpkin");
   Lucy.sayFunction = function()
   {
      char.loadScene("PeanutsHouse",1180,480);
   };
}
function doPush(dx)
{
   if(Math.abs(dx) < MIN_DIST)
   {
      if(dx < 0)
      {
         dx = - MIN_DIST;
      }
      else
      {
         dx = MIN_DIST;
      }
      char._x = pumpkin._x - dx;
   }
   pumpkin.vx += 20 / dx;
   pumpkin.omega += 20 / dx / pumpkin.radius;
}
function setSector(newSector)
{
   var _loc3_;
   var _loc1_ = curSector.length - 1;
   while(_loc1_ >= 0)
   {
      curSector[_loc1_]._visible = false;
      _loc1_ = _loc1_ - 1;
   }
   _loc1_ = newSector.length - 1;
   while(_loc1_ >= 0)
   {
      newSector[_loc1_]._visible = true;
      _loc1_ = _loc1_ - 1;
   }
   curSector = newSector;
}
function doSave(flag)
{
   if(saveObj.id == null || flag.id > saveObj.id)
   {
      saveObj.x = flag._x;
      saveObj.y = flag._y;
      saveObj.flag = flag.id;
   }
}
function doBreak()
{
   if(pumpkin._currentframe != 1)
   {
      return undefined;
   }
   pumpkin.nextFrame();
   pumpkin._rotation = 0;
   delete pumpkin.onEnterFrame;
   var _loc2_;
   var _loc3_ = 0;
   while(_loc3_ < 3)
   {
      _loc2_ = this.attachMovie("Filling","f" + getNextHighestDepth(),getNextHighestDepth());
      _loc2_.gotoAndStop(Math.floor(_loc2_._totalframes * Math.random()) + 1);
      _loc2_._rotation = 360 * Math.random();
      _loc2_._x = pumpkin._x + pumpkin._width * (-0.5 + Math.random());
      _loc2_._y = pumpkin._y + 10 * Math.random();
      _loc2_.vx = pumpkin.vx / 2 - 5 + 10 * Math.random();
      _loc2_.vy = -10 - 16 * Math.random();
      _loc2_.onEnterFrame = doDrop;
      _loc3_ = _loc3_ + 1;
   }
}
function doDrop()
{
   this._y += this.vy;
   this._x += this.vx;
   this.vy += gravity;
   this.vy *= 0.98;
   this.vx *= 0.98;
   if(this._y > downLimit)
   {
      this.removeMovieClip();
   }
}
function initSwings()
{
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ < 3)
   {
      _loc3_ = this["s" + _loc2_];
      _loc3_.swapClip = this["swap" + _loc2_];
      _loc3_.shadClip = this["shad" + _loc2_];
      _loc3_.setKid(_loc2_);
      _loc2_ = _loc2_ + 1;
   }
}
function initSectors()
{
   sectors = new Array(NUM_SECTORS);
   var _loc3_ = 0;
   while(_loc3_ < NUM_SECTORS)
   {
      sectors[_loc3_] = [];
      _loc3_ = _loc3_ + 1;
   }
   SECTOR_LEN = this._width / NUM_SECTORS;
   var _loc2_;
   var _loc5_;
   var _loc4_;
   for(var _loc6_ in this)
   {
      _loc2_ = this[_loc6_];
      if(typeof _loc2_ == "movieclip")
      {
         if(_loc2_.type == "entity")
         {
            _loc2_.init();
            _loc5_ = Math.floor((_loc2_._x - _loc2_._width / 2) / SECTOR_LEN);
            _loc4_ = Math.floor((_loc2_._x + _loc2_._width / 2) / SECTOR_LEN);
            _loc3_ = _loc5_;
            while(_loc3_ <= _loc4_)
            {
               sectors[_loc3_].push(_loc2_);
               _loc3_ = _loc3_ + 1;
            }
         }
      }
   }
}
function doQuit()
{
   char.loadScene("PeanutsPumpkins",1380,610);
}
function doRetry()
{
   char.loadScene("PumpkinPush");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Lucy]);
}
function initPeanutsChars()
{
   Lucy.createNPC(0,0,0,0);
   Lucy.avatar.nextFrame();
   Lucy.interaction = "none";
   Lucy._xscale = -100;
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 8120;
upLimit = 0;
downLimit = 860;
roomName = "Pumpkin Push";
roomNo = 604;
hasItems = false;
bagNum = 220;
suckerNum = 221;
invitationNum = 222;
blanketNum = 223;
footballNum = 224;
penNum = 225;
maskNum = 226;
candyNum = 227;
medallionNum = 1015;
changeCloseButton();
var NUM_SECTORS = 10;
var SECTOR_LEN;
_root.makeBackground();
_root.loadSceneChars(0);
var RAD_PER_DEG = 0.017453292519943295;
var MIN_DIST = 20;
var sectors;
var curSector;
var saveObj;
