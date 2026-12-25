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
   templeExit.desc = ["HimalayaTemple", 1400, 2082];
   templeExit.angle = 360;
   templeExit.scale = 100;
   templeExit.labelText = "EXIT";
   if(char.avatar.checkItem(lanternNum) == true)
   {
      hasLanternText();
   }
   else
   {
      char1.interaction = "chat";
      char1.q1 = "Can I please have the Yeti scalp?";
      char1.a1 = "Absolutely not. We are\nsworn to guard it.";
      char1.q2 = "I’d split the million dollar\nreward with you.";
      char1.a2 = "Money means nothing to us.";
      char1.q3 = "Please, I need to find proof\nof the yeti’s existence.";
      char1.a3 = "I see you are a seeker.\nPerhaps this lantern will\nhelp light your way.";
      char1.askFunction3 = function()
      {
         _root.takeClick._visible = true;
      };
      char1.chatFunction3 = getLantern;
      char1.avatar.loadPart("item", "cryptidLantern2");
   }
   yetiClick.onRollOver = _root.useArrow;
   yetiClick.onRelease = function()
   {
      _root.manualSay(char, "Proof of the Yeti - so\nclose, and yet so far away.");
   };
}
function init2()
{
}
function useCamera()
{
   _root.manualSay(char, "The monks won't allow it.");
}
function getLantern()
{
   _root.takeClick._visible = false;
   _root.pickedItem = lanternNum;
   _root.popup("getcard.swf");
   char.avatar.getItem(lanternNum);
   char1.avatar.loadPart("item", 1);
   hasLanternText();
}
function hasLanternText()
{
   char1.interaction = "phrase";
   char1.talkyText = "Good luck, seeker.";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, 1, "shadyCop", 1, 1, "bald", "monk", "monk", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 560;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Himalaya Temple Interior";
roomNo = 369;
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
