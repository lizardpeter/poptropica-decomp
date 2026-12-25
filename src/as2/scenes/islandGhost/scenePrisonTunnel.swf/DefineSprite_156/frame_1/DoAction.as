function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 1, "norm", 16046256, 8280105, "casual", "wwGambler", "beardShort2", 1, "prisoner4", "prisoner1", "mtPoliceman", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkItem(sardinesNum))
   {
      sardines._visible = false;
   }
   else
   {
      sardines.id = "hit";
      sardines.item = sardinesNum;
      sardines.funcName = "itemHit";
      sardines.onRollOver = _root.useArrow;
      sardines.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkItem(pickaxeNum))
   {
      pickaxe._visible = false;
   }
   else
   {
      pickaxe.id = "hit";
      pickaxe.item = pickaxeNum;
      pickaxe.funcName = "itemHit";
      pickaxe.onRollOver = _root.useArrow;
      pickaxe.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkItem(noteNum))
   {
      note._visible = false;
   }
   else
   {
      note.id = "hit";
      note.item = noteNum;
      note.funcName = "itemHit";
      note.onRollOver = _root.useArrow;
      note.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkItem(medalNum))
   {
      char1._alpha = 0;
      char1.enabled = false;
      char1._visible = false;
      sardines._visible = false;
      note._visible = false;
      pickaxe._visible = false;
      scratch_mc._visible = false;
   }
   else
   {
      char1.phantom(40, 65280);
      char1.isGhost = true;
      if(char.avatar.checkEvent("ghost_sawPrisoner"))
      {
         char1._alpha = 40;
         scratch_mc._visible = false;
         char1.enabled = true;
      }
      else
      {
         char1._alpha = 0;
         char1.enabled = false;
         char1._visible = false;
         sharedContent.showGadgetAlert("scanner");
      }
      if(!char.avatar.checkEvent("ghost_talkedPrisoner"))
      {
         doChat();
      }
      else
      {
         doPhrase();
      }
   }
}
function init2()
{
}
function useHeatVision()
{
   if(!char.avatar.checkItem(medalNum))
   {
      char1._visible = true;
      char1._alpha = 40;
      scratch_mc._visible = false;
      char1.enabled = true;
      char.avatar.completeEvent("ghost_sawPrisoner");
   }
   _root.camera.scene.sharedContent.startHeatVision();
}
function doChat()
{
   char1.interaction = "phrase";
   char1.talkyText = "At last, someone has found me!\nAfter being misled by Flatbottom,\nthat scoundrel, I became trapped\nin this miserable tunnel where I\nhave been since trying to escape.";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = true;
      _root.manualSay(char, "Why would he lead you\nto the bank vault?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char1, "I can only imagine that he was\nafraid I’d confess our crime.\nIt serves me right for tricking\nValiant, that poor young man.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            char.avatar.completeEvent("ghost_talkedPrisoner");
            doPhrase();
         };
      };
   };
}
function doPhrase()
{
   char1.interaction = "phrase";
   char1.talkyText = "Poor Valiant...";
}
function usePickaxe()
{
   _root.manualSay(char, "Digging here will just\nget me closer to nowhere!");
}
baseGround = 933;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "GhostPrisonTunnel";
roomNo = 556;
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
