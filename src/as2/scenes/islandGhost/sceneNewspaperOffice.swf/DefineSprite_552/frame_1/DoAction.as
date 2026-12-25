function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 0, "undefined", 16441545, 4470824, "casual", 16, 1, "old", 40, 15, "wwDeputy", 1, 1, "Geditor", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   typewriter.onRollOver = _root.useArrow;
   typewriter.onRelease = function()
   {
      char.clickClipTarget(this);
      this.play();
   };
   file_cabinet.onRollOver = file_cabinet2.onRollOver = _root.useArrow;
   file_cabinet.onRelease = file_cabinet2.onRelease = function()
   {
      char.clickClipTarget(this);
      this.play();
   };
   lock.onRollOver = _root.useArrow;
   lock.onRelease = function()
   {
      char.clickClipTarget(this);
      _root.manualSay(char, "Looks like I can't\nget in right now.");
   };
   if(char.avatar.checkItem(medalNum))
   {
      lock._visible = false;
      subExit._x = 1955;
      char1.interaction = "phrase";
      char1.talkyText = "Thanks to you, the ghosts\nare finally at rest!";
   }
   else if(char.avatar.checkEvent("ghost_openedArchives"))
   {
      lock._visible = false;
      subExit._x = 1955;
      setBusyText();
   }
   else if(char.avatar.checkEvent("ghost_spokeToLodger"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Back so soon? Have you\nfound some evidence already?";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = true;
         _root.manualSay(char, "Not yet. I’d like to\nexamine the archives.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char1, "Be my guest.");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               char.avatar.completeEvent("ghost_openedArchives");
               panChar = char1;
               char1.clickTarget(1890);
               pauseIt = setInterval(function()
               {
                  clearInterval(pauseIt);
                  lock._visible = false;
                  _root.takeClick._visible = false;
                  panChar = char;
                  setBusyText();
                  subExit._x = 1955;
               }, 3000);
            };
         };
      };
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "My readers want to know if these\nhauntings are for real. I’ll pay\n$50 for each piece of hard\nevidence you can bring me.";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.completeEvent("ghost_editorEvidence");
      };
   }
}
function init2()
{
}
function setBusyText()
{
   if(char.avatar.checkEvent("ghost_gavePhoto"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thanks for finding that evidence.";
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "I’m busy putting my next edition\ntogether, so unless you have\nsome real proof of a ghost,\nplease be on your way.";
   }
}
function usePhoto()
{
   char1.interaction = "none";
   char1.onPress();
   char1.targetFunction = function()
   {
      delete this.targetFunction;
      _root.pickedItem = photoNum;
      char.avatar.deleteItem(photoNum);
      _root.giveTarget = char1;
      _root.popup("givecard.swf");
      char1.giveFunction = function()
      {
         _root.takeClick._visible = true;
         _root.manualSay(char1, "Sensational! This is front-page\nstuff! Here’s the $50 I\npromised. I suggest you find\na safe place for it.");
         char.avatar.completeEvent("ghost_gavePhoto");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            char1.interaction = "phrase";
            char1.talkyText = "Thanks for finding that evidence.";
            _root.pickedItem = moneyNum;
            char.avatar.getItem(moneyNum);
            _root.popup("getcard.swf");
            getFunction = function()
            {
               _root.takeClick._visible = false;
               delete getFunction;
               setBusyText();
            };
         };
      };
   };
}
baseGround = 485;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "GhostNewspaperOffice";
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
_root.loadSceneChars(1);
