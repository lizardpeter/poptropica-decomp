function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 4008991, "open", "Ginnk", 1, "Ginnk", "Ginnk", "Ginnk", "MTtesla", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 10040064, "casual", "Ginnkw", 1, "Ginnkw", "Ginnkw", "Ginnkw", "wwMarshal", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   npcMask._visible = false;
   if(char.avatar.checkEvent("ghost_caughtInnkeeper"))
   {
      char1._visible = false;
      char2._visible = false;
      wardrobeClick._visible = false;
      moveChair();
   }
   else if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      char1._visible = false;
      char2._visible = false;
      wardrobeClick._visible = true;
      picture._rotation += 10;
      doors.gotoAndStop(2);
      setupClickables();
      bedClick._visible = false;
      moveChair();
   }
   else
   {
      setupClickables();
      char1._visible = false;
      char2._visible = false;
      wardrobeClick._visible = false;
      char1.interaction = "phrase";
      char2.interaction = "phrase";
   }
   doors.rDoor._alpha = 0;
}
function init2()
{
}
function setupClickables()
{
   bedClick.onRollOver = function()
   {
      _root.useArrow();
   };
   bedClick.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(bedTarget);
      bedTarget.targetFunction = function()
      {
         _root.manualSay(char, "Maybe I should just lie\ndown and get some rest...");
         char.sayFunction = function()
         {
            runOverlay();
            _root.takeClick._visible = false;
            delete char.sayFunction;
         };
      };
   };
   wardrobeClick.onRollOver = function()
   {
      _root.useArrow();
   };
   wardrobeClick.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.avatar.completeEvent("ghost_caughtInnkeeper");
      doors.gotoAndStop(1);
      doors.rDoor._alpha = 100;
      npcMask._visible = true;
      char1.setMask(npcMask);
      char1._visible = true;
      char2._visible = true;
      char1.checkHits = true;
      char2.checkHits = true;
      char1.ground = baseGround;
      char2.ground = baseGround;
      wardrobeClick._visible = false;
      char1.clickClipTarget(innTarget2);
      char2.clickClipTarget(innTarget);
      char1.reachedTargetFunction = function()
      {
         char1._xscale = 100;
      };
      char2.reachedTargetFunction = function()
      {
         char2._xscale = 100;
         char1.setMask(null);
         char.clickClipTarget(talkTarget);
         talkTarget.targetFunction = function()
         {
            char._xscale = -100;
            _root.manualSay(char, "What's going on here?");
            char.sayFunction = function()
            {
               _root.manualSay(char2, "We’re sorry for\ntrying to fool you.");
               char2.sayFunction = function()
               {
                  _root.manualSay(char2, "We’re just trying to\ngive people what they\nwant, a good fright.");
                  char2.sayFunction = function()
                  {
                     _root.manualSay(char, "I should report you\nto the Magistrate!");
                     char.sayFunction = function()
                     {
                        _root.manualSay(char1, "No, please don't give\nour secret away!");
                        char1.sayFunction = function()
                        {
                           delete char.sayFunction;
                           delete char1.sayFunction;
                           delete char2.sayFunction;
                           char1.talkyText = "Sorry again.";
                           char2.talkyText = "If you want to see\nthe woman in the window,\njust play her favorite\nsong on the violin.";
                           _root.takeClick._visible = false;
                           char2.onPress();
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function runOverlay()
{
   var _loc2_ = 0;
   overlay.onEnterFrame = function()
   {
      if(overlay._alpha < 100)
      {
         overlay._alpha += 2;
      }
      else
      {
         _root.popup("Ghost/room2BFirstPerson.swf", true);
         delete overlay.onEnterFrame;
      }
   };
}
function close1stPerson()
{
   _root.takeClick._visible = true;
   picture._rotation += 10;
   char.action("tremble");
   char.avatar.completeEvent("ghost_turnedToNight");
   doors.gotoAndStop(2);
   _root.closePopup();
   var _loc2_ = 0;
   moveChair();
   overlay.onEnterFrame = function()
   {
      if(overlay._alpha > 0)
      {
         overlay._alpha -= 2;
      }
      else
      {
         overlay._alpha = 0;
         bedClick._visible = false;
         wardrobeClick._visible = true;
         wait = 0;
         overlay.onEnterFrame = function()
         {
            wait++;
            if(wait > 45)
            {
               char.action("stand");
               _root.manualSay(char, "Yikes! I'd better investigate.");
               _root.takeClick._visible = false;
               delete overlay.onEnterFrame;
            }
         };
      }
   };
}
function moveChair()
{
   chair._x = 541;
   chairHit._x = 547;
}
baseGround = 450;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Room 2B";
roomNo = 554;
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
