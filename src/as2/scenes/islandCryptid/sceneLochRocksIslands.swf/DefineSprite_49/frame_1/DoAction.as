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
   if(char.avatar.checkEvent("cryptid_gotRowboat"))
   {
      char1._visible = false;
   }
   else
   {
      boatExitLeft._visible = false;
      char1.interaction = "none";
      touring = true;
   }
}
function init2()
{
   if(touring)
   {
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      _root.manualSay(char1, "Here we are.\nNow watch closely!");
      char1.sayFunction = function()
      {
         startTires();
      };
   }
}
function useWhistle()
{
   _root.manualSay(char, "I don't think Nessie would\nbe this close to shore.");
}
function useCamera()
{
   if(char.avatar.checkItem(photoNum))
   {
      _root.manualSay(char, "I already got a photo.");
      return;
   }
   char.clickClipTarget(boatExitLeft);
   boatExitLeft.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      char.action("takephoto");
      finishPhoto = function()
      {
         char.avatar.getItem(photoNum);
         _root.pickedItem = photoNum;
         _root.popup("getcard.swf");
         _root.takeClick._visible = false;
         tires.onEnterFrame = function()
         {
            this.tires1._y += 0.2;
            this.tires2._y -= 0.2;
            if(this.tires1._y > this.tires1.by)
            {
               this.tires1._y = this.tires1.by;
               this.tires2._y = this.tires2.by;
               delete this.onEnterFrame;
            }
         };
      };
   };
}
function setButton()
{
   button.onRollOver = _root.useArrow;
   button.onRelease = startTires;
}
function startTires()
{
   tires.tires1.by = tires.tires1._y;
   tires.tires2.by = tires.tires2._y;
   tires.onEnterFrame = function()
   {
      this.tires1._y -= 0.2;
      this.tires2._y += 0.2;
      if(this.tires1._y < -2)
      {
         delete this.onEnterFrame;
         _root.manualSay(char, "That looks like Nessie!\nCan we get closer?");
         char.sayFunction = function()
         {
            _root.manualSay(char1, "Uh, no. There are, um, some\ndangerous rocks out there. Why\ndon't you take a picture?");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               delete char.sayFunction;
               _root.takeClick._visible = false;
               if(!char.avatar.checkItem(cameraNum))
               {
                  _root.manualSay(char, "I need to get a camera.");
               }
            };
         };
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   BoatGuide = char1;
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 14929585, "casual", 16, "rowBoatMan", "rowBoatMan", "rowBoatMan", "rowBoatMan", "rowBoatMan", 1, 1, "rowBoatMan", "rowBoatMan");
   char1.avatar.nextFrame();
   char1.checkHits = true;
   char1.ground = baseGround;
   rowboat.loadMovie("scenes/islandCryptid/assets/rowboat.swf");
}
baseGround = 1000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Loch Rocky Islands";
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
