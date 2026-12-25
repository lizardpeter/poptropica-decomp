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
function init()
{
   startFish();
   if(char.avatar.checkItem(medallionNum))
   {
      setWonIsland();
   }
   else if(char.avatar.checkEvent("cryptid_givenMission"))
   {
      setGivenMission();
   }
   else
   {
      setStart();
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "Mr. Mews is waiting for you in\nthe museum to the right.";
}
function setGivenMission()
{
   char1.interaction = "phrase";
   char1.talkyText = "You look lost. You'll\nfind the heliport just\noutside the mansion.";
}
function setWonIsland()
{
   char1.interaction = "phrase";
   char1.talkyText = "You've made Mr. Mews a\nhappy man. Thank you.";
}
function startFish()
{
   fishHead1.t = 0;
   fishHead1.bx = fishHead1._x;
   fishHead1.onEnterFrame = function()
   {
      this.t += 0.15;
      this._xscale = 85 + 15 * Math.sin(this.t);
      fishHead2._xscale = 85 + 15 * Math.sin(this.t);
      fishHead2._x = this.bx - 3 + 3 * Math.sin(this.t);
   };
   fishHead1.onRollOver = _root.useArrow;
   fishHead1.onRelease = function()
   {
      _root.manualSay(char, "That's, ummm... creepy.");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, "null", 16441545, 9862756, "squint", "butler", 1, 1, "butler", "butler", "butler", 1, 1, "butler", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1134;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mews Mansion Foyer";
roomNo = 364;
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
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
