function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, "undefined", 16703704, 4008991, "open", "Ginnk", 1, "Ginnk", "Ginnk", "Ginnk", "MTtesla", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, "undefined", 16703704, 10040064, "casual", "Ginnkw", 1, "Ginnkw", "Ginnkw", "Ginnkw", "wwMarshal", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1.interaction = "phrase";
   char2.interaction = "phrase";
   if(char.avatar.checkItem(medalNum))
   {
      setupWonIsland();
   }
   else if(char.avatar.checkEvent("ghost_caughtInnkeeper"))
   {
      setupCaughtInkeepers();
   }
   else if(char.avatar.checkEvent("ghost_madeInnPreparations"))
   {
      setupMakingPreparations();
   }
   else if(char.avatar.checkItem(keyNum))
   {
      setupHasKey();
   }
   else
   {
      setupIntro();
   }
   if(char.avatar.checkItem(keyNum))
   {
      door2B._visible = true;
      if(!char.avatar.checkEvent("ghost_madeInnPreparations") && !char.avatar.checkEvent("ghost_caughtInnkeeper"))
      {
         char2.onPress();
      }
   }
   else
   {
      door2B._visible = false;
   }
}
function init2()
{
}
function setupIntro()
{
   char1.talkyText = "You appear to be in need\nof a room. Sadly, we have\nnone left to offer. ";
   char1.targetFunction = function()
   {
      char.avatar.completeEvent("ghost_spokeToInkeeper");
      delete char1.targetFunction;
   };
   char2.talkyText = "Our little inn is quite haunted,\nyou know, and my husband and I can’t\naccommodate all who wish to enjoy\na true ghostly experience.";
   char2.targetFunction = char2Targ;
}
function char2Targ()
{
   char2.sayFunction = char2Say;
   delete char2.targetFunction;
}
function char2Say()
{
   _root.manualSay(char2, "We do hope a room opens\nup soon.");
   char2.targetFunction = char2Targ;
   delete char2.sayFunction;
}
function setupHasKey()
{
   char1._visible = false;
   char2.talkyText = "I’m so glad a room became\navailable to you.";
   char2.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete char2.targetFunction;
   };
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "Well, I’m off to\nmeet my husband.");
      char2.sayFunction = function()
      {
         _root.manualSay(char2, "We need to make...\npreparations...\nfor the night.");
         char2.sayFunction = function()
         {
            char2.clickClipTarget(wifeTarget);
            char2.reachedTargetFunction = function()
            {
               char.avatar.completeEvent("ghost_madeInnPreparations");
               char2._visible = false;
               _root.takeClick._visible = false;
            };
            delete this.sayFunction;
         };
      };
   };
}
function setupMakingPreparations()
{
   char1._visible = false;
   char2._visible = false;
}
function setupCaughtInkeepers()
{
   char1._visible = false;
   char2._visible = false;
   if(char.avatar.checkItem(violinNum))
   {
      violin._visible = false;
   }
   else
   {
      violin.funcName = "itemHit";
      violin.item = violinNum;
      violin.id = "hit";
      violin.onRollOver = _root.useArrow;
      violin.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function setupWonIsland()
{
   violin._visible = false;
   char1.talkyText = "I'm sorry we tried\nto trick you.";
   char2.talkyText = "The problem with ghosts is\nthat they don't always show up\nwhen you want them to!";
}
baseGround = 725;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hemlock Inn";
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
