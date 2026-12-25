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
   setKiteHolder();
   if(char.avatar.checkEvent("cryptid_metMews"))
   {
      openGate();
   }
   else
   {
      setStart();
   }
   onEnterFrame = function()
   {
      if(char._x < 4800 && char._y > 1220)
      {
         char._y = 1216;
      }
   };
}
function init2()
{
}
function openGate()
{
   bgVector.nextFrame();
   _root.makeBackground();
   fgVector.nextFrame();
   _root.makeForeground();
   gateWall.id = null;
   char1._xscale *= -1;
   char1.interaction = "phrase";
   char1.talkyText = "Whoa, I can't believe\nyou got inside!";
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "Is this the Harold\nMews mansion?";
   char1.a1 = "It sure is.";
   char1.q2 = "Can we go inside?";
   char1.a2 = "Nobody's been inside for years.\nMews never comes out, and\nhe never sees any visitors.";
   char1.q3 = "That's weird.";
   char1.a3 = "I know. And now that\nhe's offering that reward,\neveryone wants to get in.";
   char._x = 50;
   createEmptyMovieClip("panTarget", getNextHighestDepth());
   panChar = panTarget;
   panTarget.onEnterFrame = function()
   {
      if(char._x > 500)
      {
         this._x = char._x + 2.5 * (char._x - 500);
      }
      else
      {
         this._x = char._x;
      }
      this._y = char._y;
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 16777215, "squint", "shadyCop", "townie9", "townie9", "bald", "farmerBoy", "farmerBoy", 1, 1, 1, "PuertoRicanFarmer");
   char1.avatar.nextFrame();
   helicopter.loadMovie("scenes/islandCryptid/assets/helicopter.swf");
}
baseGround = 1600;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mews Mansion Exterior";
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
scaleFactor = 1;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
