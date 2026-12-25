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
   loadTrainData([Conductor,Ferris,NyTimes]);
}
function init()
{
   Ferris._visible = NyTimes._visible = false;
   if(char.avatar.checkEvent("train_foundManuscript") && !char.avatar.checkEvent("train_trainStopped"))
   {
      setTrainStopped();
   }
   else
   {
      setConductor();
   }
}
function init2()
{
}
function setConductor()
{
   delete Conductor.targetFunction;
   Conductor.interaction = "phrase";
   Conductor.talkyText = "Hop aboard when you\'re\nready to continue.";
}
function setTrainStopped()
{
   maxAdHits = getNextHighestDepth();
   i = 0;
   while(i <= maxAdHits)
   {
      this["adHit" + i].removeMovieClip();
      i++;
   }
   npc1._visible = npc2._visible = false;
   nextFrame();
   bgVector.nextFrame();
   _root.makeBackground();
   trainExit._visible = false;
   Ferris._visible = NyTimes._visible = true;
   Conductor.targetFunction = Ferris.targetFunction = NyTimes.targetFunction = function()
   {
      this._parent["talkedTo" + this._name] = true;
      if(talkedToConductor && talkedToFerris && talkedToNyTimes)
      {
         _root.takeClick._visible = true;
         char.avatar.completeEvent("train_trainStopped");
      }
   };
   Conductor.interaction = "phrase";
   Conductor.talkyText = "Where is that incompetent\ncoal man? This must\nbe his fault!";
   Ferris.interaction = "phrase";
   Ferris.talkyText = "An unscheduled stop?\nOh well, maybe the fresh\nair will clear my head.";
   NyTimes.interaction = "phrase";
   NyTimes.talkyText = "I just remembered: I heard somebody\nrunning past my cabin from\nthe direction of Edison\'s room\naround the time of the theft.";
   NyTimes.sayFunction = function()
   {
      NyTimes.talkyText = "Maybe they left a\nclue outside the door!";
      _root.manualSay(NyTimes,NyTimes.talkyText);
      NyTimes.sayFunction = function()
      {
         allAboard();
      };
   };
   Conductor.sayFunction = Ferris.sayFunction = function()
   {
      allAboard();
   };
}
function allAboard()
{
   if(talkedToConductor && talkedToFerris && talkedToNyTimes)
   {
      panChar = Conductor;
      _root.manualSay(Conductor,"All aboard!");
      Conductor.sayFunction = function()
      {
         char.avatar.FunBrain_so.data.TrainIsMoving = false;
         char.exitRoom(trainExit);
      };
   }
}
stop();
baseGround = 972;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 485;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
