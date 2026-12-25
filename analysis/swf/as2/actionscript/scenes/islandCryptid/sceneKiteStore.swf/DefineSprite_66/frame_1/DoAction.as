function setOverlay()
{
   createEmptyMovieClip("overlay",getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf",overlay);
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
      this._x = - _root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = - _root.camera._y;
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
         radians = Math.atan2(dy,dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite",1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   if(char.avatar.checkEvent("cryptid_metMews"))
   {
      setLostKite();
   }
   else if(char.avatar.checkItem(kiteNum))
   {
      setHaveKite();
   }
   else
   {
      setStart();
      setKite();
   }
   setStrings();
}
function init2()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      char1._xscale = - char1.charScale;
      _root.manualSay(char1,"Thanks for returning\nthe kite.");
      char.avatar.FunBrain_so.data.cryptidKiteFrame = null;
   }
}
function setStrings()
{
   string1.onRollOver = string2.onRollOver = _root.useArrow;
   string1.onRelease = function()
   {
      _root.manualSay(char,"This must be the\nregular kite string.");
   };
   string2.onRelease = function()
   {
      _root.manualSay(char,"Looks like they\'re\nall out of the stronger\nkitesurfing string.");
   };
}
function useRope()
{
   i = 1;
   while(i <= 10)
   {
      curKite = this["kite" + i];
      delete curKite.onRollOver;
      delete curKite.onRelease;
      i++;
   }
   _root.takeClick._visible = true;
   char1.onPress();
   char1.interaction = "statement";
   char.talkyText = "Is this nylon rope\nstrong enough for the\nKitesurfer X250?";
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char1,"It\'s perfect. Go ahead and\ngive it a try. Have fun!");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char.clickClipTarget(kite);
         kite.targetFunction = function()
         {
            delete this.targetFunction;
            char.avatar.completeEvent("cryptid_usedRope");
            char.avatar.deleteItem(ropeNum);
            char.avatar.getItem(kiteNum);
            _root.pickedItem = kiteNum;
            _root.popup("getcard.swf");
            setHaveKite();
            getFunction = function()
            {
               delete getFunction;
               _root.takeClick._visible = false;
            };
         };
      };
   };
}
function setLostKite()
{
   kite._visible = false;
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "I have bad news. The\nKiteSurfer X250 is toast.";
   char1.a2 = "I heard about it, and\nit\'s not your fault. Gretchen\nGrimlock is responsible!";
   char1.q3 = "Can I try out one\nof the other kites?";
   char1.a3 = "No problem. Just\npoint out the one\nyou\'d like to try.";
   char1.askFunction3 = function()
   {
      setKiteSelection();
   };
}
function setHaveKite()
{
   kite._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Back already? Maybe\nyou should give kite\nsurfing another try.";
}
function setKite()
{
   kite.onRollOver = _root.useArrow;
   kite.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   kite.targetFunction = function()
   {
      char._xscale = - char.charScale;
      _root.manualSay(char,"Wow, kite surfing\nwould be a blast!");
   };
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Hello.";
   char1.a2 = "Welcome to Kitty\'s Kites!";
   char1.q3 = "Can I try out one\nof these kites?";
   char1.a3 = "No problem. Just\npoint out the one\nyou\'d like to try.";
   char1.askFunction3 = function()
   {
      setKiteSelection();
   };
}
function setKiteSelection()
{
   i = 1;
   while(i <= 10)
   {
      curKite = this["kite" + i];
      curKite.num = i;
      curKite.onRollOver = _root.useArrow;
      curKite.onRelease = function()
      {
         _root.takeClick._visible = true;
         panChar = char1;
         if(char._x > char1._x)
         {
            char1._xscale = - char1.charScale;
         }
         else
         {
            char1._xscale = char1.charScale;
         }
         _root.manualSay(char1,"Ok, have fun! And remember to\nbring it back when you\'re done.");
         char.avatar.FunBrain_so.data.cryptidKiteFrame = this.num;
         char1.sayFunction = function()
         {
            char.exitRoom(doorExit);
         };
      };
      i++;
   }
   kite.onRelease = function()
   {
      _root.takeClick._visible = true;
      panChar = char1;
      char1._xscale = - char1.charScale;
      _root.manualSay(char1,"Sorry, that one needs stronger\nstring than the regular stuff,\nand we\'re all out.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         panChar = char;
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50,50,0,0,"specific",0,"undefined",16703704,4470824,"squint","sponsor_SelenaG",1,1,"sponsor_MrHan","sponsorFarmMom","conWorker1",1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 468;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Kite Store";
roomNo = 361;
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
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
