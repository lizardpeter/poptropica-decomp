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
   setCave();
}
function init2()
{
   if(!char.avatar.checkItem(medallionNum))
   {
      dropBigfoot();
   }
   else
   {
      bigfoot._visible = false;
      bigfootHit.id = null;
   }
}
function setCave()
{
   cave.onRollOver = _root.useArrow;
   cave.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   cave.targetFunction = function()
   {
      _root.manualSay(char, "Bigfoot is safe in his cave.\nNow that we've bought up all\nthis land, no one will be\nable to bother him.");
   };
}
function dropBigfoot()
{
   _root.takeClick._visible = true;
   char._x = bigfoot._x;
   char._y = bigfoot._y;
   helicopter._visible = false;
   bigfoot.t = 0;
   bigfoot.onEnterFrame = function()
   {
      this.t += 0.07;
      this._rotation = 4 * Math.sin(this.t);
      if(Math.random() * 40 < 1)
      {
         this.head.nextFrame();
      }
      this._y = bigfootHit._y += 3;
      if(this._y >= 865)
      {
         this.onEnterFrame = function()
         {
            this._rotation += -this._rotation / 4;
            if(this.parachute._y < 330)
            {
               this.parachute._y += 4;
               this.parachute._yscale -= 1.1;
            }
            else
            {
               delete this.onEnterFrame;
               this.head.gotoAndStop(1);
               char.action("celebrate");
               createFade();
            }
         };
      }
   };
}
function createFade()
{
   createEmptyMovieClip("fade", getNextHighestDepth());
   fade.lineStyle(0, 0);
   fade.beginFill(0);
   fade.moveTo(char._x - 500, char._y - 500);
   fade.lineTo(char._x + 500, char._y - 500);
   fade.lineTo(char._x + 500, char._y + 500);
   fade.lineTo(char._x - 500, char._y + 500);
   fade.endFill();
   fade._alpha = 0;
   char.avatar.completeEvent("cryptid_freedBigfoot");
   char.avatar.FunBrain_so.data.winningCryptidsIsland = true;
   fade.onEnterFrame = function()
   {
      this._alpha += 1;
      if(this._alpha > 150)
      {
         delete this.onEnterFrame;
         char.loadScene("MansionMuseum", 880, 1154);
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   helicopter.loadMovie("scenes/islandCryptid/assets/helicopter.swf");
}
baseGround = 1170;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bigfoot Cave";
roomNo = 365;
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
_root.loadSceneChars(0);
