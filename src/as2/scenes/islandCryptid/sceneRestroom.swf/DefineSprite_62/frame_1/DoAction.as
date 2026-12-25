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
   if(char.avatar.checkItem(shellsNum) || char.avatar.checkEvent("cryptid_usedShells"))
   {
      setFinished();
   }
   else if(char.avatar.checkItem(directionsNum))
   {
      setWarning();
   }
   else if(char.avatar.checkItem(doorNum))
   {
      setWriting();
      setHint();
   }
   else
   {
      setWriting();
      setStart();
   }
   if(!char.avatar.checkItem(directionsNum))
   {
      door._visible = false;
   }
}
function setWriting()
{
   writing.onRollOver = _root.useArrow;
   writing.onRelease = function()
   {
      _root.manualSay(char, "Looks like they're replacing these old\nstall doors. The other one must\nhave been thrown out already.");
   };
}
function useDoor()
{
   delete onEnterFrame;
   _root.takeClick._visible = true;
   char.clickClipTarget(door);
   door.targetFunction = function()
   {
      char.avatar.deleteItem(doorNum);
      char.avatar.getItem(directionsNum);
      _root.pickedItem = doorNum;
      _root.giveTarget = char;
      _root.popup("givecard.swf");
      char.giveFunction = function()
      {
         door._visible = true;
         _root.manualSay(char, "The message seems to be\ncomplete now. I'll write it\ndown for future reference.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = directionsNum;
            _root.popup("getcard.swf");
            writing._visible = false;
            _root.takeClick._visible = false;
         };
      };
   };
}
function setFinished()
{
   char1.interaction = "phrase";
   char1.talkyText = "I can't believe you made\nit back in one piece.\nDid you see anything?";
   char1.sayFunction = function()
   {
      _root.manualSay(char, "If I told you, you\nwouldn't believe me.");
   };
}
function setWarning()
{
   char1.interaction = "phrase";
   char1.talkyText = "You're not headed to Shroud House,\nare you? Only a fool would seek the\nJersey Devil in his lair.";
}
function setHint()
{
   char1.interaction = "phrase";
   char1.talkyText = "They say there are secrets\nhidden in these walls.";
   onEnterFrame = function()
   {
      if(char._x < 600)
      {
         useDoor();
      }
   };
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "This place is falling apart!\nIt's going to look much better\nafter I finish putting in these\nnew doors and fixtures.";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16441545, 8148799, "casual", "maintenanceMan", "MaintenanceMan", "MaintenanceMan", "MaintenanceMan", "MaintenanceMan", "MaintenanceMan", 1, "MaintenanceMan", 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 443;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "New Jersey Restroom";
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
_root.makeBackground();
_root.loadSceneChars(1);
