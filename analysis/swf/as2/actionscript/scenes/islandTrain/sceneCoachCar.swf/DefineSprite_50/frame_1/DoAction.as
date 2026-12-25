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
   loadTrainData([Ferris,Pinkerton]);
}
function init()
{
   Ferris.Static = false;
   Ferris.maxLeft = Ferris._x - 300;
   Ferris.maxRight = Ferris._x + 300;
   if(char.avatar.checkEvent("train_talkedToCleveland"))
   {
      Ferris._visible = false;
   }
   if(char._x > Pinkerton._x)
   {
      sneakingBack = true;
   }
   if(char.avatar.checkEvent("train_caughtTesla") && !char.avatar.checkItem(transformerSketchNum))
   {
      setPinkerton();
   }
   else
   {
      Pinkerton._visible = false;
   }
}
function init2()
{
}
function setPinkerton()
{
   delete Pinkerton.targetFunction;
   Pinkerton.interaction = "chat";
   Pinkerton.q3 = "I have proof that\nMr. Tesla is innocent!";
   Pinkerton.a3 = "Buzz off. This one\'s\nopen and shut.";
   createEmptyMovieClip("PinkertonBlock",getNextHighestDepth());
   PinkertonBlock.onEnterFrame = function()
   {
      if(char._x > Pinkerton._x)
      {
         Pinkerton.onPress();
         _root.takeClick._visible = true;
         Pinkerton.interaction = "phrase";
         if(sneakingBack)
         {
            Pinkerton.talkyText = "What were you\ndoing back there?";
            Pinkerton.sayFunction = function()
            {
               sneakingBack = false;
               _root.manualSay(char,"Oh, nothing.");
               _root.takeClick._visible = false;
            };
         }
         else
         {
            Pinkerton.talkyText = "Sorry, can\'t let anyone\nin with the prisoner.";
            Pinkerton.sayFunction = function()
            {
               delete this.sayFunction;
               this.interaction = "chat";
               this.onPress();
               _root.takeClick._visible = false;
               addClue(16);
            };
         }
      }
   };
}
baseGround = 484;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Coach Car";
roomNo = 490;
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
