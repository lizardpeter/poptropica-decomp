function init()
{
   char.setMask(charMask);
   if(char.avatar.checkItem(APPLE_NUM))
   {
      setAllowed();
   }
   else
   {
      setBlocked();
   }
   setNPCs();
   setOlive();
   if(char.avatar.checkEvent("myth_graffitiClean"))
   {
      graffiti0._visible = false;
      graffiti1._visible = false;
      graffiti2._visible = false;
      char2.talkyText = "Thanks for your\nhelp! May Hades look\nfavorably upon you.";
   }
   else
   {
      initGraffiti();
   }
   onEnterFrame = panHigh;
}
function init2()
{
}
function setBlocked()
{
   char4.interaction = "phrase";
   char4.talkyText = "You must be on an\nerrand from the gods\nto pass this point.";
   createEmptyMovieClip("checkPos", getNextHighestDepth());
   checkPos.onEnterFrame = function()
   {
      if(char._x > char4._x)
      {
         char.trackingClip = false;
         char4.onPress();
      }
   };
}
function setAllowed()
{
   char4.interaction = "phrase";
   char4.talkyText = "To appease a god, you\nmust leave an appropriate\noffering upon their altar.";
}
function panHigh()
{
   highChar._x = char._x;
   if(char._x < 1800 && char._y > highChar._y)
   {
      panChar = highChar;
   }
   else
   {
      panChar = char;
   }
   if(char._x < leftWall._x && char._y > leftGround._y)
   {
      char._y = leftGround._y;
   }
}
function setNPCs()
{
   char1.interaction = "phrase";
   char1.talkyText = "The gods like to\nreceive offerings.";
   char2.interaction = "phrase";
   char2.talkyText = "Can you help me clean\nthis graffiti? I'll\npay you one drachma.";
   char3.interaction = "phrase";
   char3.talkyText = "So terrible! I heard\nZeus himself is responsible\nfor this graffiti!";
}
function setOlive()
{
   olive.onRollOver = _root.useArrow;
   olive.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   olive.targetFunction = function()
   {
      _root.athenaText = "Music soothes the savage beast.";
      _root.popup("Myth/athena.swf", true, true);
   };
}
function initGraffiti()
{
   savedClose = _root.popupBack.btnClose.onRelease;
   _root.popupBack.btnClose.onRelease = function()
   {
      if(curGraffiti && !char.avatar.checkEvent("myth_graffitiClean"))
      {
         _root.manualSay(char, "I must have\nmissed a spot.");
      }
      curGraffiti = null;
      savedClose();
   };
   graffitis = new Array();
   var _loc4_ = 0;
   for(var _loc3_ = this["graffiti" + _loc4_]; _loc3_ != null; _loc3_ = this["graffiti" + _loc4_])
   {
      graffitis[_loc4_] = _loc3_;
      makeBitmap(_loc3_);
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = doClean;
      _loc4_++;
   }
}
function doClean()
{
   curGraffiti = this;
   _root.popup("Myth/graffiti.swf", true);
}
function cleanDone()
{
   delete curGraffiti.onRelease;
   graffCount++;
   if(graffCount >= 3)
   {
      char.avatar.completeEvent("myth_graffitiClean");
      char2.talkyText = "Thanks for your\nhelp! May Hades look\nfavorably upon you.";
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.pickedItem = DRACHMA_NUM;
         char.avatar.getItem(DRACHMA_NUM);
         _root.popup("getcard.swf");
      };
      _root.takeClick._visible = true;
      char2.onPress();
   }
   savedClose();
   curGraffiti.onEnterFrame = fadeOut;
}
function fadeOut()
{
   this._alpha -= 4;
   if(this._alpha <= 0)
   {
      this._visible = false;
      delete this.onEnterFrame;
   }
}
function makeBitmap(g)
{
   var _loc2_ = new flash.display.BitmapData(g._width, g._height, true, 16777215);
   _loc2_.draw(g.art);
   g.art._visible = false;
   var _loc3_ = g.createEmptyMovieClip("bitmap", 1);
   _loc3_.attachBitmap(_loc2_, 1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 0, null, 13806194, 4470824, "squint", "mythPes1", "mythPes1", 1, "mythPes1", "mythPes1", "mythPes1", 1, 1, 1, "mythPes1");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 16703704, 0, "squint", 14, "scuffMarks", 1, "mythPes7", "mythPes7", "mythPes7", 1, "mythBucket", 1, "mythPes7");
   char2.avatar.nextFrame();
   char3.createNPC(50, 50, 0, 0, "specific", 1, null, 16639670, 13421772, "squint", "fisherman", "fisherman2", 1, "mythPes5", "mythPes5", "mythPes5", 1, 1, 1, "mythPes5");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16239983, 8218286, "open", "astroGuard1", "satyr", 1, "satyr", "bare", "satyr", "satyr", "satyr", 1, 1);
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2300;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5500;
upLimit = 0;
downLimit = 2160;
roomName = "Grove of Temples";
roomNo = 276;
hasItems = false;
DRACHMA_NUM = 169;
APPLE_NUM = 160;
var graffitis;
var curGraffiti;
var graffCount = 0;
_root.makeBackground();
_root.makeBackdrop();
_root.loadSceneChars(4);
