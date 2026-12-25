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
   if(char._y < 0)
   {
      char._x = 3890;
      char.platformOff();
   }
   setSub();
   setFish();
}
function init2()
{
}
function useWhistle()
{
   _root.manualSay(char, "This won't do much\ngood underwater.");
}
function setSub()
{
   nessiePlatform.id = null;
   char._visible = false;
   sub.t = 0;
   sub.onEnterFrame = function()
   {
      this.t += 0.1;
      char.speed *= 0.9;
      this._x = char._x;
      this._y = char._y + 6 * Math.sin(this.t);
      this._rotation += (-char.vSpeed - this._rotation) / 4;
      if(char.mouseFollow || char._y < 200 || char.trackingClip && useTargetControl)
      {
         gravity = 0.5;
      }
      else
      {
         gravity = 0;
      }
      if(useTargetControl)
      {
         char.airControl = true;
      }
      else
      {
         char.airControl = false;
      }
      if(_root.takeClick._visible)
      {
         this.spotlight._rotation += -this.spotlight._rotation / 8;
      }
      else
      {
         this.spotlight._rotation = (0 - (_ymouse - this._y)) / 10;
      }
      if(Math.random() < 0.1)
      {
         addBubble();
      }
   };
}
function addBubble()
{
   bubble = bg.attachMovie("Bubble", "bubble" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   bubble._x = sub._x + Math.random() * 40 - 20;
   bubble._y = sub._y - 150;
   bubble._xscale = bubble._yscale = Math.random() * 50 + 50;
   bubble.vy = 0;
   bubble.onEnterFrame = moveBubble;
}
function moveBubble()
{
   this.vy += -0.2;
   this._y += this.vy;
   this._alpha -= 1.5;
   if(this._alpha < 0)
   {
      this.removeMovieClip();
   }
}
function useCamera()
{
   if(char.avatar.checkEvent("cryptid_haveLochPhoto2"))
   {
      _root.manualSay(char, "I already took a photo.");
   }
   else if(char._x > 1700 || char._y < 900)
   {
      _root.manualSay(char, "I should look around\nand see if there's something\nworth photographing.");
   }
   else
   {
      _root.takeClick._visible = true;
      char.avatar.gotoAndPlay("stand");
      char.savedEnterFrame = char.onEnterFrame;
      char.onEnterFrame = function()
      {
         dx = nessiePlatform._x - this._x;
         dy = nessiePlatform._y - this._y;
         this._x += dx / 20;
         this._y += dy / 20;
         if(Math.abs(this._x - nessiePlatform._x) < 5 && Math.abs(this._y - nessiePlatform._y) < 5)
         {
            delete this.onEnterFrame;
            takePhoto();
         }
      };
   }
}
function takePhoto()
{
   char.spin = 0;
   char._rotation = 0;
   char.avatar._rotation = 0;
   char._xscale = char.charScale;
   char._visible = true;
   _root.manualSay(char, "What is this thing!?");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      char.action("takephoto");
      finishPhoto = function()
      {
         char.avatar.completeEvent("cryptid_haveLochPhoto2");
         _root.pickedItem = photoNum;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            _root.manualSay(char, "I've got to bring\nthis picture to the\nguys at the pub!");
            char.sayFunction = function()
            {
               char.exitRoom(exitClick1);
            };
         };
      };
   };
}
function setFish()
{
   for(i = 1; i <= 3; i++)
   {
      fish = this["fish" + i];
      fish.t = i;
      fish.bx = fish._x;
      fish.by = fish._y;
      fish.onEnterFrame = moveFish;
   }
}
function moveFish()
{
   this.t += 0.02;
   this._x = this.bx + 200 * Math.sin(this.t);
   this._y = this.by + 4 * Math.cos(this.t * 20);
   if(Math.cos(this.t) > 0)
   {
      this._xscale = -100;
      this._rotation = -4 * Math.sin(this.t * 20);
   }
   else
   {
      this._xscale = 100;
      this._rotation = 4 * Math.sin(this.t * 20);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1800;
gravity = 0;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Loch Ness Underwater";
roomNo = 368;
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
diving = true;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
