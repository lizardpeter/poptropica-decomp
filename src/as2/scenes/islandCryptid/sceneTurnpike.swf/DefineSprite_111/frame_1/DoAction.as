function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   setCar();
   if(!char.avatar.checkEvent("cryptid_freedHangGlider"))
   {
      setHangman();
   }
   else
   {
      char1._visible = false;
      useShears = undefined;
   }
   setDumpster();
   if(char.avatar.checkEvent("cryptid_openedDumpster"))
   {
      openDumpster();
   }
   else
   {
      lockDumpster();
   }
}
function init2()
{
}
function useShears()
{
   if(char._x > 1870 && char._y < 820)
   {
      char1.onPress();
      char1.interaction = "statement";
      char.talkyText = "I'll get you down!";
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
         char.sayFunction = function()
         {
            delete char.sayFunction;
            char.avatar.loadPart("item", "gardener");
            char.action("place");
         };
      };
      placeFunction = function()
      {
         char1.checkHits = true;
         char1.ground = baseGround;
         char1.onEnterFrame = char1.savedEnterFrame;
         panChar = char1;
         wait = 0;
         onEnterFrame = function()
         {
            wait++;
            if(wait > 50)
            {
               delete onEnterFrame;
               _root.manualSay(char1, "Thanks! Good luck, and\nwatch out for Grimlock!");
               char1.sayFunction = function()
               {
                  char1.canRun = true;
                  char1.clickTarget(-100, char1._y);
                  panChar = char;
                  _root.takeClick._visible = false;
                  char.avatar.setParts();
                  char.avatar.completeEvent("cryptid_freedHangGlider");
               };
            }
         };
      };
   }
   else
   {
      _root.manualSay(char, "There's no point in using\nthe shears right here.");
   }
}
function useCutters()
{
   char.clickClipTarget(dumpster);
   dumpster.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.giveTarget = char;
      _root.pickedItem = cuttersNum;
      _root.popup("givecard.swf");
   };
   char.giveFunction = function()
   {
      char.avatar.completeEvent("cryptid_openedDumpster");
      openDumpster();
   };
}
function setDumpster()
{
   dumpster.onRollOver = _root.useArrow;
   dumpster.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
function openDumpster()
{
   lock.nextFrame();
   dumpster.targetFunction = function()
   {
      _root.popup("Cryptid/dumpster.swf", true, true);
   };
}
function lockDumpster()
{
   dumpster.targetFunction = function()
   {
      _root.manualSay(char, "I need to cut through\nthat lock somehow.");
   };
}
function getDoor()
{
   char.avatar.getItem(doorNum);
   _root.pickedItem = doorNum;
   _root.popupClose._visible = false;
   _root.popupBack._visible = false;
   _root.popup("getcard.swf");
}
function setHangman()
{
   char1.avatar.foot1._rotation = -60;
   char1.avatar.foot2._rotation = -50;
   char1.by = char1._y;
   char1.savedEnterFrame = char1.onEnterFrame;
   char1.onEnterFrame = function()
   {
      this._y = this.by - this.avatar.head._y * 0.36 - 40;
   };
   char1.interaction = "statement";
   char.talkyText = "What happened to\nyour hang-glider?";
   char1.targetFunction = function()
   {
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char1.interaction = "phrase";
         char1.onPress();
      };
   };
   char1.talkyText = "Gretchen Grimlock did this!\nThis is getting too dangerous.\nI'm giving up my search!";
}
function setCar()
{
   car.startX = car._x;
   car.startY = car._y;
   car.onEnterFrame = function()
   {
      this.wheel1._rotation = this.wheel2._rotation += 15;
      this._x += 20;
      this._y -= 1;
      if(this._x > rightLimit + 2000)
      {
         this._x = this.startX;
         this._y = this.startY;
         this.gotoAndStop(Math.ceil(Math.random() * this._totalframes));
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 13806194, 0, "casual", "skullPirate5", 1, "gliderGirl", "gilderGirl", "gliderGirl", "pVampire_girl01", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   helicopter._xscale *= -1;
   flipShip = true;
   helicopter.loadMovie("scenes/islandCryptid/assets/helicopter.swf");
}
baseGround = 1150;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "New Jersey Turnpike";
roomNo = 366;
hasItems = false;
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
