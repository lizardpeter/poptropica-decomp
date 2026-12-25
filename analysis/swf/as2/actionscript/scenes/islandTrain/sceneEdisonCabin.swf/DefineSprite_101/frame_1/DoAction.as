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
   loadTrainData([Edison,NyTimes]);
}
function init()
{
   NyTimes._visible = false;
   if(!char.avatar.checkItem(grainyNum))
   {
      if(char.avatar.checkEvent("train_caughtTesla"))
      {
         returningDevice = true;
      }
      else if(char.avatar.checkEvent("train_trainStopped"))
      {
         device.nextFrame();
      }
      else if(char.avatar.checkEvent("train_startedInvestigation"))
      {
         device.nextFrame();
         NyTimes._visible = true;
      }
      else if(checkMetEveryone())
      {
         setMotionDevice();
      }
      else
      {
         setStart();
      }
   }
}
function init2()
{
   if(returningDevice)
   {
      startReturningDevice();
   }
}
function startReturningDevice()
{
   _root.takeClick._visible = true;
   Edison._xscale = - Edison.charScale;
   _root.manualSay(Edison,"Tesla and I are rivals,\nbut I can\'t believe he\nwould resort to thievery.");
   Edison.sayFunction = function()
   {
      _root.manualSay(Edison,"There must be more to the story...");
      Edison.sayFunction = function()
      {
         _root.manualSay(Edison,"Wait - the device! It was running at\nthe time of the theft! Maybe it\ncaptured the thief\'s image!");
         Edison.sayFunction = function()
         {
            _root.popup("Train/grainyPicture.swf",true,true);
            _root.closePopupFunction = function()
            {
               delete _root.closePopupFunction;
               getGrainyPicture();
            };
         };
      };
   };
}
function getGrainyPicture()
{
   char.avatar.getItem(grainyNum);
   removeClue(2);
   removeClue(7);
   addClue(8);
   _root.pickedItem = grainyNum;
   _root.popup("getcard.swf");
   getFunction = function()
   {
      delete getFunction;
      _root.manualSay(char,"When we went around that curve,\nTesla was all the way on the\nother side of the train!");
      char.sayFunction = function()
      {
         _root.manualSay(Edison,"I knew it. But you realize\nwhat this means?");
         Edison.sayFunction = function()
         {
            _root.manualSay(char,"The thief is still\non the loose!");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(Edison,"Make haste and talk to Tesla.\nPerhaps he knows something\nthat can help us.");
               delete this.sayFunction;
               Edison.sayFunction = function()
               {
                  _root.takeClick._visible = false;
               };
            };
         };
      };
   };
}
function checkMetEveryone()
{
   if(char.avatar.checkEvent("train_metEveryone"))
   {
      return true;
   }
   if(char.avatar.checkEvent("train_metWeisz") && char.avatar.checkEvent("train_metAnthony") && char.avatar.checkEvent("train_metFerris") && char.avatar.checkEvent("train_metNyTimes") && char.avatar.checkEvent("train_metLeMonde") && char.avatar.checkEvent("train_metEiffel") && char.avatar.checkEvent("train_metTwain") && char.avatar.checkEvent("train_metTesla"))
   {
      char.avatar.completeEvent("train_metEveryone");
      return true;
   }
   return false;
}
function setStart()
{
   delete Edison.targetFunction;
   Edison.interaction = "phrase";
   Edison.talkyText = "I\'ll need your help once I get\nthis set up. You should\ngo meet the other passengers\nwhile you\'re waiting.";
}
function setMotionDevice()
{
   Edison.interaction = "phrase";
   Edison.talkyText = "I\'m going to unveil an\nincredible new device. It\nactually captures moving\npictures! Let\'s try it out.";
   Edison.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
   };
   Edison.sayFunction = function()
   {
      delete this.sayFunction;
      startMotionDevice();
   };
}
function startMotionDevice()
{
   Edison.action("sword");
   char.clickClipTarget(deviceTarget);
   deviceTarget.targetFunction = function()
   {
      char._xscale = - char.charScale;
   };
   device.by = device._y;
   device.t = 0;
   device.wait = 0;
   char._xscale = - char.charScale;
   device.onEnterFrame = function()
   {
      this.t += 0.5;
      this._y = this.by - Math.abs(Math.sin(this.t));
      this.wheel._rotation += 2;
      this.wait++;
      if(this.wait == 300)
      {
         _root.popup("Train/trainTunnel.swf",true,false,true);
      }
      else if(this.wait == 60)
      {
         _root.manualSay(Edison,"It\'s working! Wait here,\nI\'ve got to go find that\nNew York Times reporter!");
         Edison.sayFunction = function()
         {
            delete this.sayFunction;
            Edison.clickClipTarget(exitClick);
            Edison.reachedTargetFunction = function()
            {
               this._visible = false;
            };
         };
      }
   };
}
function turnOffLights()
{
   createEmptyMovieClip("darkness",getNextHighestDepth());
   darkness.lineStyle(0,0,0);
   darkness.beginFill(0);
   darkness.moveTo(0,0);
   darkness.lineTo(rightLimit,0);
   darkness.lineTo(rightLimit,downLimit);
   darkness.lineTo(0,downLimit);
   darkness.endFill();
   darkness._alpha = 0;
   darkness.wait = 0;
   darkness.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 60)
      {
         _root.manualSay(char,"I can\'t see a thing!");
         delete device.onEnterFrame;
         device.nextFrame();
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 120)
            {
               this._alpha = 0;
               delete this.onEnterFrame;
               _root.manualSay(char,"Hey... where\'d it go!?");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  returnEdison();
               };
            }
            else if(this.wait == 113)
            {
               this._alpha = 80;
            }
            else if(this.wait == 110)
            {
               this._alpha = 0;
            }
         };
      }
      else if(this.wait == 40)
      {
         this._alpha = 100;
      }
      else if(this.wait == 33)
      {
         this._alpha = 0;
      }
      else if(this.wait == 25)
      {
         this._alpha = 70;
      }
      else if(this.wait == 10)
      {
         this._alpha = 0;
      }
      else if(this.wait == 5)
      {
         this._alpha = 50;
      }
   };
}
function returnEdison()
{
   Edison._visible = true;
   NyTimes._visible = true;
   NyTimes._x = NyTimes.targetX = exitClick._x;
   Edison.clickClipTarget(edisonTarget);
   Edison.reachedTargetFunction = function()
   {
      Edison.action("grief");
      onEnterFrame = function()
      {
         if(Edison.charState != "action")
         {
            delete onEnterFrame;
            _root.manualSay(Edison,"*gasp* My machine! What have\nyou done with it?");
            Edison.sayFunction = function()
            {
               _root.manualSay(char,"I don\'t know what happened to it!\nIt was here when the lights\nwent out, and then...");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(Edison,"My invention - stolen! The thief\ncan\'t have gone far...");
                  Edison.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.popup("Train/startInvestigation.swf",true);
                     addClue(1);
                     char.avatar.completeEvent("train_startedInvestigation");
                     _root.takeClick._visible = false;
                     Edison.interaction = "none";
                     Edison.targetFunction = TrainDataClip.doChatMenu;
                     NyTimes.interaction = "none";
                     NyTimes.targetFunction = TrainDataClip.doChatMenu;
                  };
               };
            };
         }
      };
   };
}
baseGround = 450;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Edison Cabin";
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
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
