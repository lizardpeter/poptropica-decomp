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
   loadTrainData([CoalMan,Tesla,Conductor]);
}
function init()
{
   if(char.avatar.checkItem(teslasSketchNum) && !char.avatar.checkEvent("train_caughtTesla"))
   {
      char.avatar.deleteItem(teslasSketchNum);
   }
   trainExit._visible = false;
   setSmoke();
   setWheels();
   setConductor();
   char.avatar.completeEvent("train_enteredTrain");
   if(!char.avatar.FunBrain_so.data.TrainIsMoving)
   {
      startingTrain = true;
   }
   if(char.avatar.checkEvent("train_caughtTesla") && !char.avatar.checkItem(transformerSketchNum))
   {
      CoalMan._x = CoalMan.targetX = 1673;
      CoalMan._y = CoalMan.ground = 488;
      setTesla();
   }
   else
   {
      Tesla._visible = false;
      CoalMan.Static = false;
      CoalMan.maxLeft = CoalMan._x - 100;
      CoalMan.maxRight = CoalMan._x + 100;
   }
}
function init2()
{
   if(startingTrain)
   {
      _root.manualSay(Conductor,"Full steam ahead!");
   }
}
function setConductor()
{
   Conductor._xscale *= -1;
   Conductor.interaction = "phrase";
   Conductor.talkyText = "Want to get off\nthe train and visit\nanother Island?";
   Conductor.targetFunction = function()
   {
      delete this.targetFunction;
      Conductor.sayFunction = function()
      {
         delete this.sayFunction;
         Conductor.onPress();
         Conductor.interaction = "chat";
         Conductor.q2 = "Yes, please let me off\nat the next stop.";
         Conductor.a2 = "Sure thing.";
         Conductor.q3 = "No, I\'ll stay\non the train.";
         Conductor.a3 = "Then move to the\npassenger cars, please.";
         Conductor.askFunction2 = function()
         {
            stopTrain();
         };
      };
   };
}
function setTesla()
{
   Tesla.avatar.mouthFrame = "shadyCop";
   Tesla.avatar.overshirtFrame = "MTteslaChains";
   Tesla.avatar.pantsFrame = "leo";
   Tesla.avatar.foot1._rotation = -10;
   Tesla.avatar.foot2._rotation = -15;
   Tesla.avatar.setParts();
   Tesla.avatar.arm1._visible = Tesla.avatar.arm2._visible = Tesla.avatar.hand1._visible = Tesla.avatar.hand2._visible = false;
   Tesla.avatar.gotoAndPlay("sit");
   if(!char.avatar.checkItem(teslasSketchNum))
   {
      canUsePencil = true;
      delete Tesla.targetFunction;
      Tesla.interaction = "chat";
      Tesla.q1 = "I\'m sorry. The evidence\nwas all pointing at you.";
      Tesla.a1 = "I have no idea how that device\nended up in my trunk. But we\'ve\ngot bigger problems now!";
      Tesla.q2 = "What\'s the matter?";
      Tesla.a2 = "I left something very important\nin my cabin when I was arrested.\nNow it\'s sitting there unprotected!";
      Tesla.q3 = "Can I help?";
      Tesla.a3 = "Yes - do you have something\nI can write with?";
   }
   else if(char.avatar.checkItem(teslasSketchNum) && !char.avatar.checkEvent("train_checkedTeslaCabin"))
   {
      delete Tesla.targetFunction;
      Tesla.interaction = "phrase";
      Tesla.talkyText = "Go to my cabin and see if you\ncan find anything different.";
   }
   else if(char.avatar.checkItem(teslasSketchNum) && !char.avatar.checkEvent("train_teslaFindDiff") && char.avatar.checkEvent("train_checkedTeslaCabin"))
   {
      delete Tesla.targetFunction;
      Tesla.interaction = "phrase";
      Tesla.talkyText = "Show me on the sketch\nwhat is different.";
   }
   else if(char.avatar.checkEvent("train_teslaFindDiff") && !char.avatar.checkEvent("train_briefcaseChat"))
   {
      delete Tesla.targetFunction;
      Tesla.interaction = "chat";
      Tesla.q1 = "The briefcase was open.";
      Tesla.a1 = "Oh no!";
      Tesla.q2 = "What\'s the matter?";
      Tesla.a2 = "That briefcase contained my\nmost important invention! The\nFair can’t go on without it!";
      Tesla.q3 = "How did somebody open it?";
      Tesla.a3 = "I... I don’t know. The key\nis still around my neck!";
      char.askFunction3 = function()
      {
         delete this.askFunction3;
         char.avatar.completeEvent("train_briefcaseChat");
         addClue(9);
      };
   }
   else if(char.avatar.completeEvent("train_releasedTesla"))
   {
      delete Tesla.targetFunction;
      Tesla.interaction = "phrase";
      Tesla.talkyText = "I was carrying a small\ntransformer capable of\npowering the Ferris Wheel.";
   }
   else if(char.avatar.checkEvent("train_houdiniSaved"))
   {
      delete Tesla.targetFunction;
      Tesla.interaction = "chat";
      Tesla.q3 = "All right, Tesla, come\nclean. What were you hiding?";
      Tesla.a3 = "Let me out of here\nand I\'ll talk.";
      char.askFunction3 = function()
      {
         delete this.askFunction3;
         char.avatar.completeEvent("train_telsaReleaseChat");
      };
   }
   else if(char.checkItem.getItem(transformerSketchNum))
   {
      Tesla.interaction = "phrase";
      Tesla.talkyText = "Find my transformer!";
   }
}
function doInteract()
{
}
function useCabinSketch()
{
   _root.popup("Train/teslaCabinSearch.swf",true,true);
}
function useLockPickBag()
{
   if(char.avatar.checkEvent("train_caughtTesla") && !char.avatar.checkItem(transformerSketchNum) && char.avatar.checkEvent("train_telsaReleaseChat"))
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(lockPickTarget);
      lockPickTarget.targetFunction = function()
      {
         char._xscale = - char.charScale;
         _root.popup("Train/teslaLockPick.swf",true,true);
         _root.takeClick._visible = false;
      };
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to use the\nlock pick bag here.");
   }
}
function usePencil()
{
   if(!canUsePencil)
   {
      _root.manualSay(char,"No need to use\nthe pencil now.");
      return undefined;
   }
   canUsePencil = false;
   _root.closePopup();
   char.clickClipTarget(lockPickTarget);
   lockPickTarget.targetFunction = function()
   {
      char._xscale = - char.charScale;
      _root.pickedItem = pencilNum;
      _root.giveTarget = Tesla;
      _root.popup("givecard.swf");
      Tesla.giveFunction = function()
      {
         _root.takeClick._visible = true;
         _root.manualSay(Tesla,"Here is a sketch of what my cabin\nlooked like when they locked me\nup. Go to my cabin and see if\nyou can find anything different.");
         Tesla.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = teslasSketchNum;
            char.avatar.getItem(teslasSketchNum);
            _root.popup("getcard.swf");
            getFunction = function()
            {
               _root.takeClick._visible = false;
               delete getFunction;
               Tesla.interaction = "phrase";
               Tesla.talkyText = "Go to my cabin and see if you\ncan find anything different.";
            };
         };
      };
   };
}
function finishLockPick(bol)
{
   if(bol == true)
   {
      _root.takeClick._visible = true;
      Tesla.avatar.mouthFrame = "leo";
      Tesla.avatar.overshirtFrame = 1;
      Tesla.avatar.pantsFrame = "MTtesla";
      Tesla.avatar.foot1._rotation = 0;
      Tesla.avatar.foot2._rotation = 0;
      Tesla.avatar.setParts();
      Tesla.avatar.arm1._visible = Tesla.avatar.arm2._visible = Tesla.avatar.hand1._visible = Tesla.avatar.hand2._visible = true;
      Tesla.avatar.gotoAndPlay("stand");
      char.avatar.completeEvent("train_releasedTesla");
      _root.manualSay(Tesla,"I was carrying a small transformer\ncapable of generating an enormous\namount of wattage.");
      Tesla.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(Tesla,"Only this device\nwould provide enough electricity\nto power the Ferris Wheel.");
         Tesla.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char,"Why would somebody steal that?");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(Tesla,"Egotistic fools – nobody wants\nto be upstaged by the Wheel!");
               Tesla.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.pickedItem = transformerSketchNum;
                  char.avatar.getItem(transformerSketchNum);
                  _root.popup("getcard.swf");
                  _root.takeClick._visible = false;
                  addClue(13);
                  removeClue(12);
                  Tesla.interaction = "phrase";
                  Tesla.talkyText = "I was carrying a small\ntransformer capable of\npowering the Ferris Wheel.";
               };
            };
         };
      };
   }
   else if(char.avatar.completeEvent("train_releasedTesla"))
   {
      Tesla.interaction = "phrase";
      Tesla.talkyText = "I was carrying a small\ntransformer capable of\npowering the Ferris Wheel.";
   }
   else
   {
      Tesla.interaction = "phrase";
      Tesla.talkyText = "Let me out of here\nand I’ll talk.";
      Tesla.sayFunction = function()
      {
         delete this.sayFunction;
      };
   }
   _root.savedClose();
   _root.closePopup();
}
function setExit()
{
   trainExit.targetFunction = function()
   {
      stopTrain();
   };
}
function stopTrainFunction()
{
   if(char.avatar.checkItem(medalNum))
   {
      trainExit.desc = ["TrainMain",2875,1620];
   }
   else if(char.avatar.checkEvent("train_arrivedAtFair"))
   {
      trainExit.desc = ["WCStation",1675,670];
   }
   char.exitRoom(trainExit);
}
function setSmoke()
{
   onEnterFrame = function()
   {
      if(Math.random() < 0.3)
      {
         makeSmoke();
      }
      if(char._y >= baseGround)
      {
         char.hitChar(-4,-22,-10);
      }
   };
}
function makeSmoke()
{
   s = smoke.attachMovie("Smoke","s" + smoke.getNextHighestDepth(),smoke.getNextHighestDepth());
   s._x = 2170;
   s._y = 140;
   s.vx = 0;
   s.vy = -8 - Math.random() * 2;
   s._xscale = s._yscale = Math.random() * 50 + 50;
   s.onEnterFrame = moveSmoke;
}
function moveSmoke()
{
   if(this.vx > - bdMoving.trainSpeed)
   {
      this.vx -= 1;
   }
   this.vy *= 0.95;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 3;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function setWheels()
{
   i = 1;
   while(i <= 3)
   {
      wheel = this["wheel" + i];
      wheel.onEnterFrame = moveWheel;
      i++;
   }
}
function moveWheel()
{
   this._rotation += bdMoving.trainSpeed * 0.8;
}
baseGround = 620;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Coal Car";
roomNo = 489;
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
finishFindDiff = function(bol)
{
   if(bol == true)
   {
      char.avatar.completeEvent("train_teslaFindDiff");
      delete Tesla.targetFunction;
      Tesla.interaction = "chat";
      Tesla.q1 = "The briefcase was open.";
      Tesla.a1 = "Oh no!";
      Tesla.q2 = "What\'s the matter?";
      Tesla.a2 = "That briefcase contained my\nmost important invention! The\nFair can’t go on without it!";
      Tesla.q3 = "How did somebody open it?";
      Tesla.a3 = "I... I don’t know. The key\nis still around my neck!";
      char.askFunction3 = function()
      {
         delete this.askFunction3;
         char.avatar.completeEvent("train_briefcaseChat");
         addClue(9);
      };
   }
   else if(!char.avatar.checkEvent("train_teslaFindDiff"))
   {
      _root.manualSay(char,"Tesla wants to know\nwhat has changed.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
      };
   }
   _root.savedClose();
   _root.closePopup();
};
