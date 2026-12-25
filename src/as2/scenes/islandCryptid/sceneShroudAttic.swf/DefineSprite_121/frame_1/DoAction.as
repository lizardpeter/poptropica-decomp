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
   setOverlay();
   setBarrel();
   if(!char.avatar.checkItem(hookNum))
   {
      hookItem.id = "hit";
      hookItem.funcName = "itemHit";
      hookItem.item = hookNum;
   }
   else
   {
      hookItem._visible = false;
   }
}
function init2()
{
}
function setBarrel()
{
   onEnterFrame = function()
   {
      if(!passedPoint1 && char._x > 600)
      {
         passedPoint1 = true;
         char.mouseFollow = false;
         _root.manualSay(char, "This place gives\nme the creeps.");
      }
      if(!passedPoint2 && char._x > 1100)
      {
         passedPoint2 = true;
         char.mouseFollow = false;
         char.speed = 0;
         _root.manualSay(char, "What was that!!?");
         _root.showSound("thump", 1400, baseGround - 50, 2);
      }
      if(char._x > 1400)
      {
         startBarrel();
      }
   };
}
function startBarrel()
{
   delete onEnterFrame;
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   panChar = barrel;
   barrel.t = 0;
   barrel.mag = 2;
   barrel.onEnterFrame = moveBarrel;
}
function moveBarrel()
{
   overlay._x += (this._x - overlay._x) / 4;
   overlay._y += (this._y - overlay._y) / 4;
   this.t += 1;
   this._rotation = this.mag * Math.sin(this.t);
   if(this.t > 120)
   {
      this.mag *= 0.8;
      if(this.t == 140)
      {
         char.action("grief");
         this.play();
      }
   }
   else if(Math.random() < 0.2)
   {
      this.mag = Math.random() * 4 + 0.5;
   }
}
function endBarrel()
{
   delete barrel.onEnterFrame;
   _root.takeClick._visible = false;
   panChar = char;
   _root.manualSay(char, "Phew! Just a raccoon.");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 550;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Shroud House Attic";
roomNo = 366;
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
_root.loadSceneChars(0);
