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
   loadTrainData([LeMonde,Eiffel]);
}
function init()
{
   delete Eiffel.targetFunction;
   delete LeMonde.targetFunction;
   LeMonde._xscale *= -1;
   Eiffel.interaction = "phrase";
   Eiffel.talkyText = "You must stop her before\nshe ruins the fair!";
   if(!char.avatar.checkEvent("train_finalChaseStarted"))
   {
      this.onEnterFrame = startLeMonde;
   }
   else
   {
      LeMonde._visible = false;
   }
   if(char.avatar.checkItem(medalNum))
   {
      Eiffel.talkyText = "You did wonderful, my boy!";
   }
}
function init2()
{
}
function startLeMonde()
{
   if(Math.abs(char._x - LeMonde._x) < 300)
   {
      _root.takeClick._visible = true;
      panChar = LeMonde;
      char.airControl = false;
      char.mouseFollow = false;
      LeMonde.sayFunction = function()
      {
         LeMonde.sayFunction = function()
         {
            LeMonde.canRun = true;
            LeMonde.clickClipTarget(leMondeTarget);
            LeMonde.reachedTargetFunction = function()
            {
               char.avatar.completeEvent("train_finalChaseStarted");
               _root.takeClick._visible = false;
               panChar = char;
               delete this.reachedTargetFunction;
            };
            delete this.sayFunction;
         };
         _root.manualSay(LeMonde,"Paris will always be\nthe greatest city in\nthe world! ");
      };
      _root.manualSay(LeMonde,"The Ferris Wheel must\nbe destroyed!");
      delete this.onEnterFrame;
   }
}
baseGround = 866;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "White City Station";
roomNo = 486;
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
