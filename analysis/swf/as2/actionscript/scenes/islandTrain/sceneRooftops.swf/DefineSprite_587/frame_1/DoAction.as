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
   Weisz.avatar.head.facial._visible = false;
   if(char.avatar.checkEvent("train_houdiniFell"))
   {
      p2.id = "nohit";
      Weisz._visible = false;
      hatchClosed._visible = false;
      hatchBroken._alpha = 100;
      setMovement();
      setWarningLight();
   }
   else if(char.avatar.checkEvent("train_houdiniChaseStarted"))
   {
      freightExit._visible = false;
      setupChase();
      warningLight._visible = false;
      p1.id = "nohit";
   }
   else
   {
      freightExit._visible = false;
      p2.id = "nohit";
      Weisz._visible = false;
      setMovement();
      setWarningLight();
   }
}
function init2()
{
}
function setupChase()
{
   var _loc3_;
   if(char._x != 5545)
   {
      _loc3_ = char.onEnterFrame;
      delete char.onEnterFrame;
      char._x = 5545;
      char._y = 232;
      char.onEnterFrame = _loc3_;
   }
   _root.takeClick._visible = true;
   Weisz._xscale = -100;
   char._xscale = 100;
   panChar = Weisz;
   delete Weisz.onRollOver;
   delete Weisz.onPress;
   Weisz.maxSpeed = Weisz.runMaxSpeed - 8;
   Weisz.canRun = true;
   Weisz.checkHits = true;
   _root.manualSay(Weisz,"Catch me if you can!");
   Weisz.sayFunction = function()
   {
      Weisz.clickClipTarget(houdiniTarget);
      wait = 0;
      houdiniTarget.onEnterFrame = function()
      {
         if(Weisz._x < 580)
         {
            hatchFrags.play();
            hatchClosed._visible = false;
            hatchBroken._alpha = 100;
            delete Weisz.onEnterFrame;
            delete Weisz.clickClipTarget;
            Weisz._y += 15;
            if(Weisz._y > 500)
            {
               _root.takeClick._visible = false;
               panChar = char;
               char.avatar.completeEvent("train_houdiniFell");
               houdiniTarget.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 45)
                  {
                     houdiniChase = true;
                     setMovement();
                     setWarningLight();
                     houdiniTarget.onEnterFrame = function()
                     {
                        if(char._x < 1000)
                        {
                           _root.takeClick._visible = true;
                           char.airControl = false;
                           char.mouseFollow = false;
                           char.clickClipTarget(houdiniTarget);
                           houdiniTarget.onEnterFrame = function()
                           {
                              if(char._x < 580)
                              {
                                 delete char.onEnterFrame;
                                 char._y += 15;
                                 if(char._y > 500)
                                 {
                                    delete _root.camera.scene.onEnterFrame;
                                    char.loadScene("FreightCar",998,24,"Train");
                                    delete houdiniTarget.onEnterFrame;
                                 }
                              }
                           };
                        }
                     };
                  }
               };
            }
         }
      };
      delete this.sayFunction;
   };
}
function setMovement()
{
   char.animationFrameSuffix = "Ninja";
   addObstacle();
   this.onEnterFrame = function()
   {
      _root.trc(char._x);
      if(char._y >= baseGround)
      {
         if(char._x > 200 && char._x < 800)
         {
            delete this.onEnterFrame;
         }
         else
         {
            _root.popup("Train/loseScreen.swf",true,false,true);
            delete this.onEnterFrame;
         }
      }
      var _loc3_ = 1;
      while(_loc3_ < 5)
      {
         if(this["s" + _loc3_].hitTest(Weisz))
         {
            this["s" + _loc3_].id = "hit";
         }
         else
         {
            this["s" + _loc3_].id = "nohit";
         }
         _loc3_ = _loc3_ + 1;
      }
      if(houdiniChase)
      {
         if(char.jumping)
         {
            wind = -4;
         }
         else
         {
            wind = -2;
         }
         char._x += wind;
      }
   };
}
function addObstacle()
{
   if(obstacleStage > 2)
   {
      obstacleID = 2 * Math.round(Math.random()) + 1;
   }
   else
   {
      obstacleID = 2 * Math.round(Math.random()) + 2;
   }
   nextDepth = obstacles.getNextHighestDepth();
   o = obstacles.attachMovie("Obstacle" + obstacleID,"o" + nextDepth,nextDepth);
   o._x = - _root.camera._x + 1500;
   switch(obstacleID)
   {
      case 1:
         o._y = 115;
         warningLight.gotoAndStop(1);
         warningLight._visible = true;
         warningLight.t = 0;
         break;
      case 2:
         o._y = -140 + Math.random() * 60;
         break;
      case 3:
         o._y = -185;
         warningLight.gotoAndStop(2);
         warningLight._visible = true;
         warningLight.t = 0;
         break;
      case 4:
         o._y = -30;
   }
   o.onEnterFrame = moveObstacle;
   obstacleStage++;
   if(obstacleStage > 4)
   {
      obstacleStage = 1;
   }
}
function moveObstacle()
{
   this._x -= bdMoving.trainSpeed * 2;
   if(this._x < - _root.camera._x - this._width)
   {
      addObstacle();
      this.removeMovieClip();
   }
   if(!char.hurting && this.hit.hitTest(char.avatar.hit))
   {
      char.hitChar(-10,-10,0,"whack");
      char.speed = -25;
   }
}
function setWarningLight()
{
   warningLight._visible = false;
   warningLight.t = 0;
   warningLight.onEnterFrame = function()
   {
      this._x = - _root.camera._x;
      this._y = - _root.camera._y;
      this.t += 0.3;
      this._alpha = Math.abs(100 * Math.sin(this.t));
      if(this.t > 10)
      {
         this._visible = false;
      }
   };
}
function doRetry()
{
   if(char.avatar.checkEvent("train_houdiniChaseStarted"))
   {
      char.loadScene(_root.desc,5545,232);
   }
   else
   {
      char.loadScene(_root.desc,4500,280);
   }
}
function doQuit()
{
   if(char.avatar.checkEvent("train_houdiniChaseStarted"))
   {
      char.loadScene("HoudiniCabin",363,448);
   }
   else
   {
      char.exitRoom(luggageExit);
   }
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Train Rooftops";
roomNo = 499;
obstacleStage = 1;
var houdiniChase = false;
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
