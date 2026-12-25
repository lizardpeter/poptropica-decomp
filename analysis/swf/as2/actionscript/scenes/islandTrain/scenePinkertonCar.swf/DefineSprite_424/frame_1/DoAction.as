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
   loadTrainData([Pinkerton]);
}
function init()
{
   delete Pinkerton.targetFunction;
   if(char.avatar.checkEvent("train_talkedToCleveland"))
   {
      traps._visible = false;
      delete Pinkerton.onEnterFrame;
      entranceBarrierWall.id = "nohit";
      entranceBarrierCeiling.id = "nohit";
      Pinkerton._y = 490;
      Pinkerton._xscale = 100;
      Pinkerton.interaction = "phrase";
      Pinkerton.talkyText = "You\'ve been given\nclearance. Carry on.";
   }
   else if(!clueActive("Transformer"))
   {
      delete Pinkerton.onEnterFrame;
      Pinkerton._x = 1460;
      Pinkerton._y = 490;
      Pinkerton._xscale = -100;
      Pinkerton.interaction = "phrase";
      Pinkerton.talkyText = "Nothing to see here. Scram!";
   }
   else
   {
      entranceBarrierWall.id = "nohit";
      entranceBarrierCeiling.id = "nohit";
      Pinkerton.action("sitsleep");
      Pinkerton.avatar.head._rotation = 30;
      delete Pinkerton.onPress;
      Pinkerton.onRelease = function()
      {
         _root.manualSay(Pinkerton,"Zzz...");
         Pinkerton.action("sitsleep");
      };
      this.onEnterFrame = onEF;
   }
}
function init2()
{
}
function onEF()
{
   if(h1.hitTest(char.hit))
   {
      runCanDrop();
      delete _root.camera.scene.onEnterFrame;
   }
   if(h2.hitTest(char.hit))
   {
      runPlatformDrop();
      delete _root.camera.scene.onEnterFrame;
   }
   if(h3.hitTest(char.hit))
   {
      runCutRope();
      delete _root.camera.scene.onEnterFrame;
   }
   if(char._y < 250 && char._x < 266)
   {
      runFlipTrap();
      delete _root.camera.scene.onEnterFrame;
   }
}
function runCanDrop()
{
   _root.takeClick._visible = true;
   panTarget._x = 1140;
   panChar = panTarget;
   char.airControl = false;
   char.mouseFollow = false;
   traps.gotoAndPlay("canDrop");
   targetFrame = 285;
   traps.onEnterFrame = trapsEF;
   panTarget.onEnterFrame = function()
   {
      if(panTarget._x > 200)
      {
         this._x -= 2.5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function runPlatformDrop()
{
   _root.takeClick._visible = true;
   panTarget._x = 1140;
   panChar = panTarget;
   char.airControl = false;
   char.mouseFollow = false;
   traps.gotoAndPlay("platformDrop");
   targetFrame = 285;
   traps.onEnterFrame = trapsEF;
   panTarget.onEnterFrame = function()
   {
      if(panTarget._x > 200)
      {
         this._x -= 2.5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function runCutRope()
{
   _root.takeClick._visible = true;
   panTarget._x = 620;
   panChar = panTarget;
   char.airControl = false;
   char.mouseFollow = false;
   traps.gotoAndPlay("cutRope");
   targetFrame = 400;
   traps.onEnterFrame = trapsEF;
   panTarget.onEnterFrame = function()
   {
      if(panTarget._x > 200)
      {
         this._x -= 2.5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function trapsEF()
{
   if(this._currentFrame > targetFrame)
   {
      Pinkerton.action("stand");
      Pinkerton.avatar.head._rotation = 0;
      Pinkerton._xscale *= -1;
      _root.manualSay(Pinkerton,"Who goes there!");
      Pinkerton.sayFunction = function()
      {
         _root.popup("Train/loseScreen.swf",true,false,true);
         delete this.sayFunction;
      };
      delete this.onEnterFrame;
   }
}
function runFlipTrap()
{
   _root.takeClick._visible = true;
   flipFloor.id = "noHit";
   char.ground = baseGround;
   char.currentHit = null;
   flipTrap.play();
   char.airControl = false;
   char.mouseFollow = false;
   Pinkerton.action("stand");
   Pinkerton.avatar.head._rotation = 0;
   Pinkerton._xscale *= -1;
   _root.manualSay(Pinkerton,"Who goes there!");
   Pinkerton.sayFunction = function()
   {
      _root.popup("Train/loseScreen.swf",true,false,true);
      delete this.sayFunction;
   };
}
function doRetry()
{
   char.loadScene(_root.desc,1560,490);
}
function doQuit()
{
   char.exitRoom(freightExit);
}
baseGround = 490;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Pinkerton Car";
roomNo = 497;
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
var targetFrame = 0;
loadBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
