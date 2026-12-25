function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char2]);
   _root.loadSceneChars(2);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5987163, "squint", "astroGuard1", "magician", "nateG", "MTeiffel", "SS", "SS", 1, 1, "labCoat", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 2960722, 10066329, "squint", 1, 1, 1, 1, "GSrCop", 1, 1, 1, 1, 1);
   char2._xscale = char2._yscale = char2.charScale = 160;
   char2.talkHeight = 120;
   sharedContent.setFloatingHands(char2);
   sharedContent.loadRobotHand(char2.avatar.hand1, 3);
   sharedContent.loadRobotHand(char2.avatar.hand2, 3);
   char2.avatar.nextFrame();
   char2._visible = false;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("gameshow_beatSlidePuzzle1"))
   {
      slidingDoor._visible = false;
      slidingDoorWall.id = null;
      char1._visible = false;
   }
   else if(char.avatar.checkItem(thumbDriveNum))
   {
      setSlidingDoor();
      char1._visible = false;
   }
   else
   {
      setSlidingDoor();
      setStart();
   }
   if(char.avatar.checkEvent("gameshow_beatSlidePuzzle2"))
   {
      _root.convertToBitmap(hatch.vectorArt, true);
      openHatch();
   }
   else
   {
      setHatch();
   }
}
function init2()
{
   if(starting)
   {
      _root.takeClick._visible = true;
      char1.onPress();
   }
}
function setStart()
{
   starting = true;
   char1.interaction = "none";
   char1.targetFunction = function()
   {
      _root.manualSay(char, "Where are we?");
      char.sayFunction = function()
      {
         _root.manualSay(char1, "This is Holmes’ inner sanctum. He\ncommands all the robots from here.");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "What are we waiting for?\nLet’s go stop him!");
            char.sayFunction = function()
            {
               _root.manualSay(char1, "It’s not that easy. He’s set up\nan advanced security system that\nI can’t crack. But maybe you can.");
               char1.sayFunction = function()
               {
                  _root.manualSay(char, "I’ll give it a shot.");
                  char.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.manualSay(char1, "If you can reach him, you\nshould be able to reprogram him\nand end the robot menace. Upload\nthis code to his mainframe!");
                     char1.sayFunction = function()
                     {
                        delete this.sayFunction;
                        delete this.targetFunction;
                        this.interaction = "phrase";
                        this.talkyText = "Upload the thumb drive\nto Holmes' mainframe!";
                        _root.takeClick._visible = false;
                        char.avatar.getItem(thumbDriveNum);
                        _root.pickedItem = thumbDriveNum;
                        _root.popup("getcard.swf");
                     };
                  };
               };
            };
         };
      };
   };
}
function setSlidingDoor()
{
   if(char._x < slidingDoorWall._x)
   {
      openSlidingDoor();
   }
   _root.convertToBitmap(slidingDoor.vectorArt, true);
   computer1.onRollOver = _root.useArrow;
   computer1.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   computer1.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("GameShow/floorPuzzle1.swf", true, true);
   };
}
function winPuzzle1()
{
   computer1._visible = false;
   openSlidingDoor();
}
function slidingDoorOpened()
{
   if(!char.avatar.checkEvent("gameshow_beatSlidePuzzle1"))
   {
      _root.takeClick._visible = true;
      char2._visible = true;
      panChar = char2;
      char2.checkHits = true;
      char2.ground = baseGround;
      char2.clickClipTarget(char2Target);
      char2.interaction = "phrase";
      char2.talkyText = "Stop right there, human!\nYou'll never get away with this!";
      _root.manualSay(char2, char2.talkyText);
      char2.reachedTargetFunction = function()
      {
         char2._xscale = char2.charScale;
      };
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         laser._x = char2._x - 10;
         laser._y = char2._y - 83;
         laser.init();
         slidingDoor.wait = 0;
         slidingDoor.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               panChar = char;
               delete this.sayFunction;
               holmes.init();
               holmes.mouthOffsetY = 30;
               _root.manualSay(holmes, "I am not impressed. Humans\nwill always be inferior to\nrobots. All of your prize\nmoney belongs to me!");
               holmes.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  delete holmes.sayFunction;
                  _root.manualSay(char, "I'd better hurry. That wall\nwon't hold up for long!");
               };
            }
         };
      };
   }
   char.avatar.completeEvent("gameshow_beatSlidePuzzle1");
}
function openSlidingDoor()
{
   doorIsOpen = true;
   slidingDoorWall._x += 600;
   slidingDoor.onEnterFrame = function()
   {
      this._rotation += 2;
      if(this._rotation >= 90)
      {
         this._rotation = 90;
         delete this.onEnterFrame;
         slidingDoorOpened();
      }
   };
}
function closeSlidingDoor()
{
   doorIsOpen = false;
   slidingDoorWall._x -= 600;
   slidingDoor.onEnterFrame = function()
   {
      this._rotation -= 2;
      if(this._rotation <= 0)
      {
         this._rotation = 0;
         delete this.onEnterFrame;
      }
   };
}
function setHatch()
{
   hatchExit._visible = false;
   _root.convertToBitmap(hatch.vectorArt, true);
   computer2.onRollOver = _root.useArrow;
   computer2.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   computer2.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("GameShow/floorPuzzle2.swf", true, true);
   };
}
function winPuzzle2()
{
   char.avatar.completeEvent("gameshow_beatSlidePuzzle2");
   computer2._visible = false;
   openHatch();
   holmes._x = screenBorder2._x;
   holmes._y = screenBorder2._y;
   holmes.init();
   holmes.mouthOffsetY = -30;
   _root.manualSay(holmes, "Perhaps we can\nwork out a deal.");
   holmes.sayFunction = function()
   {
      delete holmes.sayFunction;
      holmes.mouthOffsetY = 30;
      _root.manualSay(holmes, "You must forfeit your earnings\nand work for me, but I will\ngive you weekends off.");
   };
}
function openHatch()
{
   hatchExit._visible = true;
   hatch.onEnterFrame = function()
   {
      this._rotation -= 2;
      if(this._rotation <= -142)
      {
         this._rotation = -142;
         delete this.onEnterFrame;
      }
   };
}
baseGround = 570;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Holmes Lair 1";
roomNo = 514;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.makeBitmap(bdVector, this, bd, rightLimit, downLimit, true, 16777215, _root.bdScale);
_root.makeBackground();
_root.makeForeground();
bd.mc1_0._x += 1;
