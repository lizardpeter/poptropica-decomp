function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16441545, 4796957, "squint", 17, "grandpa", 1, "tailor", "warden", "ss", 1, 1, 1, "policeman");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 7233600, 13808465, "squint", "sponsorSBdog", "sponsorCDdog", "sponsorCDdog", "sponsorSBsanta", 1, 1, "sponsorCDdog", 1, "sponsorCDdog", 1);
   char2.avatar.nextFrame();
   char2._xscale = char2._yscale = char2.charScale = 85;
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 8280105, "casual", "wwGambler", "beardShort2", 1, "prisoner4", "prisoner1", "mtPoliceman", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char._x = 158;
   downLimit = 480;
   _root.camera._y = 0;
   setGhost();
   if(char.avatar.checkItem(medalNum))
   {
      setWon();
   }
   else if(char.avatar.checkEvent("ghost_openedBankVault"))
   {
      setOpenedVault();
   }
   else if(char.avatar.checkItem(moneyNum))
   {
      setHaveMoney();
   }
   else
   {
      setStart();
   }
   setDog();
}
function init2()
{
}
function setWon()
{
   char1.interaction = "phrase";
   char1.talkyText = "For some reason the\ndog has stopped scratching\nat the floor.";
}
function setGhost()
{
   char3._xscale *= -1;
   char3._visible = false;
   char3.action("hammer");
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "Unless you’re here\nto make a deposit,\nI can’t let you in.";
}
function setHaveMoney()
{
   char1.interaction = "phrase";
   char1.talkyText = "It’s nice to see a human face.\nIt gets so lonely down here for me.\nRusty here isn’t much company.\nAre you here to make a deposit?";
}
function setOpenedVault()
{
   char3.isGhost = true;
   sharedContent.ghosts = [char3];
   char1.interaction = "phrase";
   char1.talkyText = "Well, if that’s your\nonly deposit, I guess\nyou’d better be on your way.";
   useHeatVision = function()
   {
      downLimit = startDownLimit;
      sharedContent.startHeatVision();
   };
   stopHeatVisionFunction = function()
   {
      downLimit = 480;
      _root.camera._y = 0;
      _root.takeClick._visible = true;
      _root.manualSay(char, "Why, that’s strange.\nI wonder who that is.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char1.onPress();
         _root.takeClick._visible = false;
      };
   };
}
function useMoney()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(moneyTarget);
   moneyTarget.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.pickedItem = moneyNum;
      _root.giveTarget = char1;
      _root.popup("givecard.swf");
      char1.giveFunction = function()
      {
         char.avatar.completeEvent("ghost_openedBankVault");
         char.avatar.deleteItem(moneyNum);
         setOpenedVault();
         openVault();
         panChar = char2;
         _root.manualSay(char1, "Right this way.");
         char1.clickClipTarget(depositTarget);
         char1.reachedTargetFunction = function()
         {
            char1.action("salute");
            _root.takeClick._visible = false;
         };
         char2.Static = true;
         char2.canRun = true;
         char2.clickClipTarget(rustyTarget);
         char2.reachedTargetFunction = function()
         {
            startScratching();
            _root.manualSay(char1, "I don’t know what gets into\nhim when we come in here, but\nhe does that every time. ");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char;
               _root.takeClick._visible = false;
               sharedContent.showGadgetAlert("scanner");
            };
         };
      };
   };
   delete char2.onRollOver;
   delete char2.onPress;
}
function startScratching()
{
   char2.avatar.gotoAndStop("stand");
   char2.avatar.head.eyes.gotoAndStop("open");
   char2.avatar.head.eyes.pupils.gotoAndStop("down");
   char2.avatar.body._rotation = -90;
   char2.avatar.neck._y = 55;
   char2.handBaseX = -40;
   char2.t = 0;
   char2.onEnterFrame = scratchFloor;
}
function scratchFloor()
{
   this.t += 0.5;
   this.avatar.hand1._x = this.handBaseX + 10 * Math.sin(this.t);
   this.avatar.hand2._x = this.handBaseX - 10 * Math.sin(this.t);
   this.avatar.pack._rotation = 5 * Math.sin(this.t) - 60;
   if(!this.talking && !char.talking && Math.random() * 20 < 1)
   {
      _root.manualSay(this, "Ruff ruff rrrrruff!");
   }
   char2.avatar.head.eyes.pupils.gotoAndStop("down");
}
function openVault()
{
   downLimit = startDownLimit;
   bgVector.nextFrame();
   _root.makeBackground();
   wallHit.id = null;
   downLimit = 480;
   _root.camera._y = 0;
}
function setDog()
{
   char2.onPress = function()
   {
      _root.manualSay(char2, "Ruff ruff!");
      char2.action("duck");
      createEmptyMovieClip("dogChecker", getNextHighestDepth());
      dogChecker.onEnterFrame = function()
      {
         if(char2.charState == "action")
         {
            char2.avatar.play();
         }
         else
         {
            delete this.removeMovieClip();
         }
      };
   };
}
baseGround = 448;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = startDownLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hemlock Bank Basement";
roomNo = 548;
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
char2.isCreature = true;
_root.loadSceneChars(3);
