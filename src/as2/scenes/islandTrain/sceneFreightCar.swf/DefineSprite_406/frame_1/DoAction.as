function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTrain/assets/sharedContent.swf");
}
function loadTrainData(charList)
{
   for(var _loc3_ = _root.popupBack.getDepth() - 1; _root.getInstanceAtDepth(_loc3_) != null; _loc3_--)
   {
   }
   var _loc4_ = _root.createEmptyMovieClip("TrainDataClip", _loc3_);
   this.TrainDataClip = _loc4_;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandTrain/assets/trainData.swf", _loc4_);
   this.onLoadInit = function()
   {
      loader.removeListener(this);
      delete loader;
      delete this.onLoadInit;
      TrainDataClip.loadTrainChars(charList);
   };
}
function trainDataLoaded(clueMgr)
{
   this.clueManager = clueMgr;
   _root.nextFrame();
}
function addClue(id)
{
   this.clueManager.addClue(id);
}
function removeClue(id)
{
   this.clueManager.removeClue(id);
}
function clueActive(s)
{
   return this.clueManager.clueActive(s);
}
function clueFound(s)
{
   return this.clueManager.clueFound(s);
}
function loadBackdrop()
{
   createEmptyMovieClip("bdMoving", bd.getDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      bdMoving.loadBackdrop();
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandTrain/assets/backdropLoader.swf", bdMoving);
}
function stopTrain()
{
   bdMoving.stopTrain();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadTrainData([Weisz]);
}
function init()
{
   setupClickableItems();
   smoke._visible = false;
   Weisz.avatar.head.facial._visible = false;
   delete Weisz.onPress;
   delete Weisz.onRollOver;
   if(char.avatar.checkEvent("train_houdiniFell"))
   {
      if(!char.avatar.checkEvent("train_houdiniSaved"))
      {
         setupRescue();
      }
      else
      {
         tarp._visible = false;
         Weisz.isMasked = true;
         if(Weisz.getDepth() > char.getDepth())
         {
            Weisz.swapDepths(char);
         }
         Weisz._visible = false;
         glassDoor.gotoAndStop(2);
      }
   }
   else
   {
      Weisz.isMasked = true;
      Weisz._visible = false;
   }
}
function init2()
{
}
function setupRescue()
{
   tarp.onRollOver = _root.useArrow;
   tarp.onRelease = function()
   {
      _root.manualSay(char, "I need to cut\nthat rope!");
   };
   hatchBroken._alpha = 100;
   hatchClosed._visible = false;
   Weisz.isMasked = true;
   if(Weisz.getDepth() > char.getDepth())
   {
      Weisz.swapDepths(char);
   }
   scissorsAvailable = true;
   _root.manualSay(Weisz, "blub... blub...");
}
function useScissors()
{
   if(scissorsAvailable)
   {
      tarp.play();
      Weisz.action("treadStart");
      runHoudiniInTrouble();
      scissorsAvailable = false;
   }
   else
   {
      _root.manualSay(char, "There's no reason to use\nthe scissors here.");
   }
}
function runHoudiniInTrouble()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(walkTarget);
   walkTarget.targetFunction = function()
   {
      char._xscale = -100;
      char.sayFunction = function()
      {
         Weisz.sayFunction = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Train/lockPickGame.swf", true, true);
         };
         _root.manualSay(Weisz, "HELP! Blub... blub...\nGet me out of here!\n ...blub...");
         Weisz.action("treadStart");
         delete this.sayFunction;
      };
      _root.manualSay(char, "Mr. Houdini!");
   };
}
function winLockPicking()
{
   openedLocks = true;
   glassDoor.gotoAndStop(2);
   drops.runDrops();
   delete Weisz.onEnterFrame;
   Weisz.action("sit");
   Weisz._y += 30;
   tarp._visible = false;
   _root.popupClip.onRollOver = _root.popupClose.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 20)
      {
         _root.popupClose.btnClose.onRelease();
         _root.takeClick._visible = true;
         delete _root.popupClip.onRollOver;
         delete _root.popupClose.onRollOver;
         char.sayFunction = function()
         {
            Weisz.sayFunction = function()
            {
               Weisz.sayFunction = function()
               {
                  char.sayFunction = function()
                  {
                     Weisz.sayFunction = function()
                     {
                        Weisz.sayFunction = function()
                        {
                           char.sayFunction = function()
                           {
                              Weisz.sayFunction = function()
                              {
                                 smoke._visible = true;
                                 smoke.play();
                              };
                              _root.manualSay(Weisz, "Find what Tesla was\nhiding, and you’ll find\nthe thief.");
                              delete this.sayFunction;
                           };
                           _root.manualSay(char, "What do I do now?");
                        };
                        _root.manualSay(Weisz, "...likely the same person\nwho stole Tesla’s device!");
                     };
                     _root.manualSay(Weisz, "I couldn’t escape the water\ntank because someone stole\none of my lockpicks...");
                  };
                  _root.manualSay(char, "I need proof that\nyou’re not the culprit.");
               };
               _root.manualSay(Weisz, "I had to stay undercover\nso no one would notice.");
            };
            _root.manualSay(Weisz, "I’m not the thief.\nI’ve been trying to crack\nthis mystery myself.");
            delete this.sayFunction;
         };
         _root.manualSay(char, "I’ve got you now, thief!");
         delete onEnterFrame;
      }
   };
}
function houdiniDisappear()
{
   Weisz._visible = false;
   _root.takeClick._visible = false;
   char.avatar.completeEvent("train_houdiniSaved");
   addClue(12);
}
function quitLockPicking()
{
   char.loadScene(_root.desc, 998, 24);
}
function setupClickableItems()
{
   clickFranks.onRollOver = _root.useArrow;
   clickFranks.onRelease = function()
   {
      _root.manualSay(char, "Franks! I can't wait\nto get to the fair!");
   };
   clickCottonCandy.onRollOver = _root.useArrow;
   clickCottonCandy.onRelease = function()
   {
      _root.manualSay(char, "Cotton Candy! Mmm...");
   };
   clickCactus.onRollOver = _root.useArrow;
   clickCactus.onRelease = function()
   {
      _root.manualSay(char, "Youch! Better not\ntouch those...");
   };
   clickSoldier.onRollOver = _root.useArrow;
   clickSoldier.onRelease = function()
   {
      _root.manualSay(char, "This guy looks serious...");
   };
   clickSudz.onRollOver = _root.useArrow;
   clickSudz.onRelease = function()
   {
      _root.manualSay(char, "That's a pretty big\ncan of soda!");
   };
   clickGreek.onRollOver = _root.useArrow;
   clickGreek.onRelease = function()
   {
      _root.manualSay(char, "These look like statues\nof Greek Gods...");
   };
   clickSusanB.onRollOver = _root.useArrow;
   clickSusanB.onRelease = function()
   {
      _root.manualSay(char, "Property of Susan B. Anthony");
   };
   clickPopcorn.onRollOver = _root.useArrow;
   clickPopcorn.onRelease = function()
   {
      _root.manualSay(char, "MMM. Popcorn.");
   };
   clickEyeGlass.onRollOver = _root.useArrow;
   clickEyeGlass.onRelease = function()
   {
      _root.manualSay(char, "I bet I could see a\nlong way with that.");
   };
   clickCoil.onRollOver = _root.useArrow;
   clickCoil.onRelease = function()
   {
      _root.manualSay(char, "I wonder what this\ncrazy thing is?");
   };
   clickGum.onRollOver = _root.useArrow;
   clickGum.onRelease = function()
   {
      _root.manualSay(char, "I never have gum\nwhen I want it...");
   };
   clickTotems.onRollOver = _root.useArrow;
   clickTotems.onRelease = function()
   {
      _root.manualSay(char, "Whoa! These totem guys\nare a little scary!");
   };
   tarp.onRollOver = _root.useArrow;
   tarp.onRelease = function()
   {
      _root.manualSay(char, "I wonder what's\nunder that?");
   };
}
baseGround = 485;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Freight Car";
roomNo = 496;
timesNum = 330;
lemondeNum = 331;
porterOutfitNum = 332;
suffrageNum = 333;
ticketNum = 334;
keyNum = 335;
grainyNum = 336;
lockPickNum = 337;
transformerSketchNum = 338;
telegramNum = 339;
pencilNum = 340;
scissorsNum = 341;
portersNotepadNum = 342;
transformerNum = 343;
teslasSketchNum = 344;
medalNum = 1021;
loadSharedContent();
loadBackdrop();
var openedLocks = false;
var scissorsAvailable = false;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
