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
   loadTrainData([NyTimes,Porter]);
}
function init()
{
   Porter._xscale *= -1;
   if(char.avatar.checkItem(portersNotepadNum) && !char.avatar.checkEvent("train_caughtTesla"))
   {
      Porter._visible = true;
   }
   else
   {
      Porter._visible = false;
   }
   if(char.avatar.checkItem(pencilNum))
   {
      pencil._visible = false;
   }
   else
   {
      setPencil();
   }
   if(clueFound("PruneJuice"))
   {
      juice._alpha = 25;
   }
   else if(char.avatar.checkEvent("train_trainStopped"))
   {
      setJuice();
   }
   else if(char.avatar.checkEvent("train_startedInvestigation"))
   {
      juice._alpha = 25;
      NyTimes._visible = false;
   }
   else
   {
      juice._visible = false;
   }
}
function init2()
{
}
function setPencil()
{
   pencil.id = "hit";
   pencil.funcName = "itemHit";
   pencil.item = pencilNum;
   pencil.onRollOver = _root.useArrow;
   pencil.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pencil.t = 0;
   pencil.onEnterFrame = function()
   {
      this.t += 0.1;
      this._rotation = 4 * Math.sin(this.t);
   };
}
function setJuice()
{
   juice.onRollOver = function()
   {
      _root.pointer.gotoAndStop("magnify");
   };
   juice.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   juice.targetFunction = function()
   {
      char._xscale = - char.charScale;
      _root.takeClick._visible = true;
      _root.manualSay(char,"Hmm... these look and smell\nlike drops of prune juice.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         addClue(4);
         delete juice.onRollOver;
         delete juice.onRelease;
         _root.takeClick._visible = false;
      };
   };
}
function getNewspaper()
{
   _root.closePopup();
   if(!char.avatar.checkItem(timesNum))
   {
      char.avatar.getItem(timesNum);
      _root.pickedItem = timesNum;
      _root.popup("getcard.swf");
   }
}
baseGround = 492;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "VIP Car 2";
roomNo = 493;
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
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
