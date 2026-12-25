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
   loadTrainData([Twain]);
}
function init()
{
   if(!clueActive("Twain"))
   {
      moveTwain();
   }
}
function init2()
{
}
function moveTwain()
{
   Twain._x = Twain.targetX = 60;
   Twain._xscale = - Twain.charScale;
   Twain.avatar.gotoAndPlay("sit");
}
function startKnockingGame()
{
   _root.closePopup();
   killLoop = false;
   delete Twain.targetFunction;
   Twain.action("tremble");
   Twain.interaction = "phrase";
   Twain.talkyText = "I have nothing to hide!";
   Twain.sayFunction = function()
   {
      Twain.action("tremble");
   };
   _root.manualSay(char,"If there\'s a secret compartment,\nit will sound different than\nthe rest of the wall.");
   i = 0;
   while(i <= 12)
   {
      panel = this["panel" + i];
      panel.onRollOver = _root.useArrow;
      panel.num = i;
      panel.onRelease = clickPanel;
      i++;
   }
}
function clickPanel()
{
   _root.takeClick._visible = true;
   if(this.num == 0)
   {
      knock = fg.attachMovie("Thump","knock" + fg.getNextHighestDepth(),fg.getNextHighestDepth());
      knock.isThump = true;
   }
   else
   {
      knock = fg.attachMovie("Knock","knock" + fg.getNextHighestDepth(),fg.getNextHighestDepth());
   }
   knock._x = _xmouse;
   knock._y = _ymouse - 20;
   knock.onEnterFrame = fadeKnock;
   char.clickClipTarget(panelTarget);
}
function fadeKnock()
{
   this._alpha -= 3;
   if(this._alpha <= 0)
   {
      _root.takeClick._visible = false;
      if(this.isThump)
      {
         findManuscript();
      }
      this.removeMovieClip();
   }
}
function findManuscript()
{
   panel0.play();
   i = 0;
   while(i <= 12)
   {
      panel = this["panel" + i];
      delete panel.onRollOver;
      delete panel.onRelease;
      i++;
   }
   _root.takeClick._visible = true;
   char._xscale = - char.charScale;
   _root.manualSay(char,"Aha! I\'ve caught\nyou red-handed.");
   char.sayFunction = function()
   {
      _root.manualSay(Twain,"It\'s true. You\nfound my manuscript.");
      Twain.sayFunction = function()
      {
         _root.manualSay(char,"Manuscript?");
         char.sayFunction = function()
         {
            _root.manualSay(Twain,"I\'m working on a book called\n\'\'The Adventures of Huckleberry Finn.\'\'\nI didn\'t want anyone to see\nit until it\'s finished.");
            Twain.sayFunction = function()
            {
               _root.manualSay(char,"So you didn\'t steal\nEdison\'s device?");
               char.sayFunction = function()
               {
                  _root.manualSay(Twain,"You don\'t see it\nin there, do you?");
                  Twain.sayFunction = function()
                  {
                     delete this.sayFunction;
                     delete char.sayFunction;
                     removeClue(3);
                     char.avatar.completeEvent("train_foundManuscript");
                     _root.TrainDataClip.swapReporterSay();
                     char._xscale *= -1;
                     _root.manualSay(char,"That\'s strange... It feels\nlike the train is stopping!\nI wonder what\'s going on.");
                     char.sayFunction = function()
                     {
                        char.loadScene("TrainStop",1227,836);
                     };
                     shakeScene();
                  };
               };
            };
         };
      };
   };
}
function shakeScene()
{
   t = 0;
   mag = 5;
   onEnterFrame = function()
   {
      t += 0.3;
      if(mag > 0)
      {
         mag -= 0.05;
      }
      _X = mag * Math.sin(t);
   };
}
baseGround = 448;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Twain Cabin";
roomNo = 493;
killLoop = true;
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
