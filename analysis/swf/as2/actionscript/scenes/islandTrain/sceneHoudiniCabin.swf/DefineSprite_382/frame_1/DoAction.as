function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTrain/assets/sharedContent.swf");
}
function loadTrainData(charList)
{
   var _loc3_ = _root.popupBack.getDepth() - 1;
   while(_root.getInstanceAtDepth(_loc3_) != null)
   {
      _loc3_ = _loc3_ - 1;
   }
   var _loc4_ = _root.createEmptyMovieClip("TrainDataClip",_loc3_);
   this.TrainDataClip = _loc4_;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandTrain/assets/trainData.swf",_loc4_);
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
   createEmptyMovieClip("bdMoving",bd.getDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      bdMoving.loadBackdrop();
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandTrain/assets/backdropLoader.swf",bdMoving);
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
   hatchExit._visible = false;
   if(clueFound("TimesArticle"))
   {
      if(char.avatar.checkItem(lockPickNum))
      {
         lockPick._visible = false;
      }
      else
      {
         lockPick.onRollOver = _root.useArrow;
         lockPick.onRelease = function()
         {
            char.clickClipTarget(this);
         };
         lockPick.onEnterFrame = function()
         {
            if(lockPick.hit.hitTest(char.hit))
            {
               delete this.onEnterFrame;
               hitLockPick();
            }
         };
      }
      if(char.avatar.checkEvent("train_houdiniChaseStarted"))
      {
         hatchExit._visible = true;
         Weisz._visible = false;
      }
      else
      {
         Weisz._visible = false;
      }
   }
   else
   {
      lockPick._visible = false;
   }
}
function init2()
{
}
function hitLockPick()
{
   lockPick._visible = false;
   _root.pickedItem = lockPickNum;
   _root.popup("getcard.swf");
   gotLockPick();
   _root.takeClick._visible = true;
}
function gotLockPick()
{
   door.onEnterFrame = waitForDoor;
}
function waitForDoor()
{
   wait++;
   if(wait > 100)
   {
      door.play();
      houdiniWalkIn();
      delete this.onEnterFrame;
   }
}
function houdiniWalkIn()
{
   _root.takeClick._visible = true;
   Weisz._xscale = -100;
   Weisz._x = 360;
   Weisz._visible = true;
   panChar = Weisz;
   Weisz.clickClipTarget(weiszTarget);
   Weisz.reachedTargetFunction = function()
   {
      char.clickClipTarget(charTarget);
      charTarget.targetFunction = function()
      {
         char._xscale = 100;
         _root.manualSay(char,"I know who you really\nare, Mr. Houdini.");
         char.sayFunction = function()
         {
            _root.manualSay(char,"And I found this set of\nlock picks in your room!");
            char.sayFunction = function()
            {
               _root.manualSay(Weisz,"You\'ve found out my\ntrue identity, but can you\ncatch me?");
               Weisz.sayFunction = function()
               {
                  Weisz.checkHits = true;
                  Weisz.clickClipTarget(jumpTarget);
                  Weisz.reachedTargetFunction = function()
                  {
                     _root.takeClick._visible = false;
                     Weisz._visible = false;
                     delete Weisz.onEnterFrame;
                     panChar = char;
                     hatchExit._visible = true;
                     char.avatar.completeEvent("train_houdiniChaseStarted");
                     char.avatar.getItem(lockPickNum);
                     removeClue(10);
                     removeClue(11);
                  };
               };
               delete this.sayFunction;
            };
         };
         delete this.targetFunction;
      };
   };
}
baseGround = 446;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Houdini Cabin";
roomNo = 491;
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
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
wait = 0;
