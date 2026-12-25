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
   loadTrainData([Eiffel,Tesla]);
}
function init()
{
   Eiffel._xscale *= -1;
   Eiffel.Static = false;
   Eiffel.maxLeft = Eiffel._x - 200;
   Eiffel.maxRight = Eiffel._x + 200;
   Tesla._visible = false;
   if(!char.avatar.checkEvent("train_caughtTesla"))
   {
      if(char.avatar.checkEvent("train_startedInvestigation"))
      {
         setTeslaInside();
      }
      else
      {
         setTeslaOutside();
      }
   }
}
function init2()
{
}
function setTeslaInside()
{
   Tesla.talkHeight = 150;
   teslaExit.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char.action("knock");
   };
   knockFunction = function()
   {
      if(char.avatar.checkItem(porterOutfitNum) && char.avatar.facialFrame == "mtPorter")
      {
         _root.manualSay(char,"You ordered a prune juice?");
         char.sayFunction = function()
         {
            char.exitRoom(teslaExit);
         };
      }
      else
      {
         _root.takeClick._visible = false;
         _root.manualSay(Tesla,"What do I care of Edison\'s\nmisfortune? I\'m working!\nDon\'t bother me again.");
      }
   };
}
function setTeslaOutside()
{
   Tesla._visible = true;
   teslaExit.targetFunction = function()
   {
      _root.manualSay(Tesla,"Sorry, but I can\'t allow\nanyone in my cabin.");
   };
}
function startLeMondeChase()
{
   _root.closePopup();
   _root.takeClick._visible = true;
   stopTrain();
   _root.manualSay(Eiffel,"The train is stopping. We\nhave arrived at the fair.");
   Eiffel.sayFunction = function()
   {
      _root.manualSay(Eiffel,"She may be trying to\ndestroy the transformer!\nYou must stop her!");
      Eiffel.sayFunction = function()
      {
         char.loadScene("WCStation",1675,670);
      };
   };
}
baseGround = 492;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "VIP Car 1";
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
loadBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
