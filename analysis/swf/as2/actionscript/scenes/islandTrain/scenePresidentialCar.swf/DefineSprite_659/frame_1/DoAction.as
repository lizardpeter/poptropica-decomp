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
   loadTrainData([Cleveland]);
}
function init()
{
   Cleveland._xscale *= -1;
   delete Cleveland.targetFunction;
   if(char.avatar.checkEvent("train_talkedToCleveland"))
   {
      setFinal();
   }
   else
   {
      setStart();
   }
}
function init2()
{
}
function setFinal()
{
   Cleveland.interaction = "phrase";
   Cleveland.talkyText = "If you take a closer look at the trunk\nand identify its owner, you will find\nthe true identity of the thief.";
}
function setStart()
{
   Cleveland.interaction = "phrase";
   Cleveland.talkyText = "I knew you\'d make\nit here eventually.";
   Cleveland.sayFunction = function()
   {
      delete this.sayFunction;
      this.interaction = "chat";
      this.onPress();
   };
   Cleveland.q2 = "Who are you?";
   Cleveland.a2 = "I\'m President Grover Cleveland!\nI\'ve been following your\ninvestigation with the\nhelp of my Pinkerton man.";
   Cleveland.q3 = "You\'ve been trying to\nsolve the mystery, too?";
   Cleveland.a3 = "Yes! And we\'ve almost got it.\nYou have all the evidence you\nneed to collar a suspect. Let\'s\ntry to put it all together.";
   Cleveland.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   Cleveland.chatFunction3 = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Train/cleveland.swf",true,true);
   };
}
baseGround = 844;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Presidential Car";
roomNo = 498;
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
