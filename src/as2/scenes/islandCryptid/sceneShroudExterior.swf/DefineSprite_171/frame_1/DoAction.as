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
   if(char.avatar.checkEvent("cryptid_usedHook"))
   {
      rope.gotoAndStop("end");
      devil._visible = false;
   }
   else if(char.avatar.checkEvent("cryptid_sawDevil"))
   {
      ropeHit.id = null;
      setDevil();
   }
   else
   {
      ropeHit.id = null;
      devil._visible = false;
   }
   if(char.avatar.checkItem(shellsNum))
   {
      shells._visible = false;
   }
   else
   {
      shells.id = "hit";
      shells.funcName = "itemHit";
      shells.item = shellsNum;
   }
}
function setDevil()
{
   devil.devilAnimation.play();
   onEnterFrame = function()
   {
      if(!sawDevil && Math.abs(char._x - devil._x) < 300)
      {
         delete onEnterFrame;
         char.mouseFollow = false;
         char.speed = 0;
         devil.t = 0;
         devil.by = devil._y;
         devil.vy = 0;
         panChar = devil;
         _root.takeClick._visible = true;
         devil.onEnterFrame = moveDevil;
      }
   };
}
function moveDevil()
{
   overlay._x += (devilTarget._x - overlay._x) / 2;
   overlay._y += (devilTarget._y - overlay._y) / 2;
   this.t += 0.1;
   if(this.t > 6)
   {
      this.vy -= 0.5;
      this.vy *= 0.98;
      this._x += this.vy * 0.2;
      this._y += this.vy;
      if(this._y < this.by - 1400)
      {
         this._visible = false;
         delete this.onEnterFrame;
         panChar = char;
         _root.takeClick._visible = false;
         _root.manualSay(char, "It's gone! But there's\nsomething in that tree!");
      }
   }
   else
   {
      this._y = this.by + 6 * Math.sin(this.t);
   }
}
function useHook()
{
   char.clickClipTarget(ropeTarget);
}
function endRopeThrow()
{
   ropeHit.id = "hit";
   panChar = char;
   char.avatar.completeEvent("cryptid_usedHook");
   char.avatar.deleteItem(hookNum);
   _root.takeClick._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1188;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Shroud House Exterior";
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
ropeTarget.targetFunction = function()
{
   _root.takeClick._visible = true;
   char._xscale = char.charScale;
   _root.manualSay(char, "Here goes!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = rope;
      rope.play();
   };
};
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
