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
   candyDepth = 0;
   doorbell._alpha = 0;
   doorbell.targetFunction = ringBell;
   NUM_CANDIES = candyNames.length;
   unused = new Array(NUM_CANDIES);
   _root.navBar._visible = false;
}
function init2()
{
   fader.swapDepths(getNextHighestDepth());
   instructions.swapDepths(getNextHighestDepth());
}
function initGame()
{
   charlie = char4;
   _root.takeClick._visible = true;
   doRound();
   this.onEnterFrame = fadeIn;
}
function doRound()
{
   timer = 0;
   curRound++;
   resetNpcs();
   unused.length = candyNames.length;
   var _loc2_ = 0;
   while(_loc2_ < NUM_CANDIES)
   {
      unused[_loc2_] = _loc2_ + 1;
      _loc2_ = _loc2_ + 1;
   }
   this.onEnterFrame = fadeIn;
}
function resetNpcs()
{
   char.lastCandy = NONE;
   char._x = 750;
   char._y = baseGround;
   char.airControl = false;
   npcs = players.slice(1,players.length);
   var _loc1_;
   var _loc2_ = 0;
   while(_loc2_ <= NUM_NPCS - 1)
   {
      _loc1_ = npcs[_loc2_];
      _loc1_.lastCandy = NONE;
      _loc1_.gotoAndStop(1);
      _loc1_._x = _loc1_.x0 + 400;
      _loc1_._y = _loc1_.y0;
      _loc2_ = _loc2_ + 1;
   }
}
function doHouse()
{
   timer++;
   if(npcs.length <= 0)
   {
      if(timer > 90)
      {
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         talker = -1;
         delete this.onEnterFrame;
         nextSay();
      }
   }
   else if(timer % 32 == 0)
   {
      timer = 0;
      throwCandy();
   }
}
function throwCandy()
{
   var _loc3_ = Math.floor(npcs.length * Math.random());
   var _loc2_ = npcs.splice(_loc3_,1)[0];
   _loc2_.gotoAndStop(2);
   var _loc1_;
   if(_loc2_ != charlie)
   {
      _loc1_ = makeCandy(false);
   }
   else
   {
      _loc1_ = makeCandy(true);
   }
   aimChar(_loc2_,_loc1_);
   _loc1_.onEnterFrame = doCandy;
}
function makeCandy(rock)
{
   var _loc3_;
   if(rock != true)
   {
      _loc3_ = unused.splice(Math.floor(Math.random() * (unused.length - 1)),1)[0];
   }
   else
   {
      _loc3_ = candyNames.length;
   }
   var _loc2_ = this.attachMovie("Candy","c" + candyDepth,candyDepth++);
   _loc2_.gotoAndStop(_loc3_);
   _loc2_._x = door._x;
   _loc2_._y = door._y;
   return _loc2_;
}
function aimChar(p, c)
{
   var _loc4_ = p._x - 2 - door._x;
   var _loc2_ = 8 + 6 * Math.random();
   var _loc1_ = _loc4_ / _loc2_;
   c._rotation = 360 * Math.random();
   c.vx = _loc2_;
   c.vy = (p._y - 60 - door._y - 0.5 * G * _loc1_ * _loc1_) / _loc1_;
}
function doCandy()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += G;
   if(this._y >= downLimit)
   {
      this.removeMovieClip();
      return undefined;
   }
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ <= NUM_NPCS)
   {
      _loc3_ = players[_loc2_];
      if(Math.abs(_loc3_._y - this._y) < 80 && Math.abs(_loc3_._x - this._x) < 16)
      {
         if(getCandy(players[_loc2_],this) == true)
         {
            this.removeMovieClip();
            return undefined;
         }
      }
      _loc2_ = _loc2_ + 1;
   }
}
function getCandy(p, c)
{
   if(p.lastCandy != NONE)
   {
      return false;
   }
   if(p != char)
   {
      if(c._currentframe == NUM_CANDIES && p != charlie)
      {
         return false;
      }
      p.lastCandy = c._currentframe - 1;
      p.gotoAndStop(1);
      return true;
   }
   p.lastCandy = c._currentframe - 1;
   return true;
}
function nextSay()
{
   if(talker == NUM_NPCS)
   {
      if(curRound == bgVector._totalframes)
      {
         doWin();
      }
      else
      {
         _root.camera.scene.onEnterFrame = fadeOut;
         fader.swapDepths(getNextHighestDepth());
         fader._visible = true;
      }
      return undefined;
   }
   if(talker == -1)
   {
      if(char.lastCandy != NONE)
      {
         talker = 0;
      }
      else
      {
         talker = 1 + Math.floor(Math.random() * (NUM_NPCS - 1));
      }
   }
   else
   {
      talker = NUM_NPCS;
   }
   var _loc2_ = players[talker];
   var _loc3_ = _loc2_.lastCandy;
   if(_loc3_ != NONE)
   {
      _loc2_.sayFunction = nextSay;
      _root.manualSay(_loc2_,"I got " + candyNames[_loc3_]);
   }
   else
   {
      nextSay();
   }
}
function fadeIn()
{
   fader._alpha -= 2;
   if(fader._alpha <= 0)
   {
      _root.takeClick._visible = false;
      bg.onRollOver();
      fader._visible = false;
      fader._alpha = 0;
      timer = 0;
      this.onEnterFrame = walkIn;
   }
}
function fadeOut()
{
   fader._alpha += 3;
   if(fader._alpha >= 100)
   {
      fader._alpha = 100;
      _root.camera.scene.nextFrame();
      bgVector.nextFrame();
      _root.makeBackground();
      doRound();
   }
}
function doWin()
{
   delete _root.camera.scene.onEnterFrame;
   _root.takeClick._visible = true;
   _root.pickedItem = candyNum;
   char.avatar.getItem(candyNum);
   _root.popup("getcard.swf");
}
function walkIn()
{
   var _loc3_;
   var _loc4_;
   if(Math.abs(charlie._x - charlie.x0) <= 2)
   {
      _loc4_ = 1;
      while(_loc4_ <= NUM_NPCS)
      {
         _loc3_ = players[_loc4_];
         _loc3_._x = _loc3_.x0;
         _loc4_ = _loc4_ + 1;
      }
      enableBell();
      if(curRound == 1)
      {
         _root.manualSay(char1,"Knock on the door!");
      }
      delete this.onEnterFrame;
   }
   else
   {
      _loc4_ = 1;
      while(_loc4_ <= NUM_NPCS)
      {
         _loc3_ = players[_loc4_];
         _loc3_._x -= 3;
         _loc3_._y = _loc3_.y0 + 3 * Math.sin(_loc3_.wt);
         _loc3_.wt += 0.5;
         _loc4_ = _loc4_ + 1;
      }
   }
}
function enableBell()
{
   doorbell.onRelease = walkBell;
   doorbell.onRollOver = _root.useArrow;
}
function walkBell()
{
   char.clickClipTarget(this);
}
function ringBell()
{
   delete this.onRelease;
   delete this.onRollOver;
   char._xscale = char.charScale;
   char.action("knock");
   _root.camera.scene.onEnterFrame = doHouse;
}
function knockFunction()
{
}
function getFunction()
{
   char.sayFunction = endGame;
   _root.manualSay(char,"Well I\'ve got all the\ncandy I need.");
}
function endGame()
{
   char.loadScene("PeanutsMain",2200,770);
}
function breathe()
{
   this.t += 0.1;
   this._yscale = this.startScale + 0.5 * Math.sin(this.t);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   players = new Array(NUM_NPCS + 1);
   players[0] = char;
   var _loc3_;
   var _loc4_ = 1;
   while(_loc4_ <= NUM_NPCS)
   {
      _loc3_ = this["char" + _loc4_];
      _loc3_.isObject = true;
      _loc3_.coordinates = {x:_loc3_._x,y:_loc3_._y};
      _loc3_.talkHeight = 120;
      players[_loc4_] = _loc3_;
      _loc3_.startScale = _loc3_._yscale;
      _loc3_.t = 6 * Math.random();
      _loc3_.wt = 6 * Math.random();
      _loc3_.x0 = _loc3_._x;
      _loc3_.y0 = _loc3_._y;
      _loc3_.onEnterFrame = breathe;
      _loc4_ = _loc4_ + 1;
   }
   _root.nextFrame();
}
baseGround = 444;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "Trick or Treat";
roomNo = 0;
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
var NUM_CANDIES;
var NUM_NPCS = 4;
var NONE = -1;
var G = 1;
var candyNames = ["taffy","candy sticks","popcorn","jelly beans","a package of gum","a sucker","a rock"];
var players;
var npcs;
var unused;
var candyDepth;
var timer;
var charlie;
var curRound = 0;
var talker;
stop();
bgVector.stop();
_root.makeBackground();
_root.loadSceneChars(0);
