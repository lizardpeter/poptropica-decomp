function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTrain/assets/sharedContent.swf");
}
function loadTrainData(charList)
{
   for(var _loc3_ = _root.popupBack.getDepth() - 1; _root.getInstanceAtDepth(_loc3_) != null; _loc3_--)
   {
   }
   var _loc4_ = _root.createEmptyMovieClip("TrainDataClip", _loc3_);
   this.TrainDataClip = _loc4_;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandTrain/assets/trainData.swf", _loc4_);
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
   createEmptyMovieClip("bdMoving", bd.getDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      bdMoving.loadBackdrop();
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandTrain/assets/backdropLoader.swf", bdMoving);
}
function stopTrain()
{
   bdMoving.stopTrain();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadTrainData([LeMonde, Pinkerton, Tesla, Porter, Ferris]);
}
function init()
{
   LeMonde._visible = Pinkerton._visible = Tesla._visible = Porter._visible = Ferris._visible = false;
   if(!char.avatar.checkItem(scissorsNum) && char.avatar.checkEvent("train_trainStopped"))
   {
      setCoal();
   }
   else
   {
      scissors._visible = false;
      if(clueFound("TeslaPrune"))
      {
         setClickTrunk();
      }
   }
   if(!char.avatar.checkEvent("train_trainStopped"))
   {
      coal._visible = false;
   }
   if(char.avatar.checkEvent("train_talkedToCleveland"))
   {
      useLuggageKey = useLuggageKey3;
      Ferris._visible = true;
   }
   else if(char.avatar.checkEvent("train_caughtTesla"))
   {
      useLuggageKey = useLuggageKey2;
   }
   else if(char.avatar.checkItem(keyNum))
   {
      setLeMondeWaiting();
   }
   else if(char.avatar.facialFrame == "mtPorter")
   {
      setWearingOutfit();
   }
   else if(char.avatar.checkEvent("train_investigatedCoal") && char.avatar.checkEvent("train_investigatedJuice"))
   {
      setLeMondeHint();
   }
   else
   {
   }
   hatchCeiling.id = null;
   if(!char.avatar.checkEvent("train_caughtTesla"))
   {
      hatchExit._visible = false;
      hatch.nextFrame();
      hatchCeiling.id = "hit";
      hatchHit.onRollOver = _root.useArrow;
      hatchHit.onRelease = function()
      {
         char.clickClipTarget(hatchTarget);
      };
      hatchTarget.targetFunction = function()
      {
         _root.manualSay(char, "There's a hatch here, but\nit's closed and locked.");
      };
   }
   else
   {
      setMotes();
   }
   _root.convertToBitmap(hatch, false);
}
function init2()
{
}
function setMotes()
{
   createEmptyMovieClip("motes", getNextHighestDepth());
   motes._x = hatchExit._x;
   motes._y = -10;
   motes.depth = 0;
   motes.onEnterFrame = makeMotes;
}
function makeMotes()
{
   if(Math.random() < 0.1)
   {
      this.depth++;
      mote = this.attachMovie("Mote", "mote" + this.depth, this.depth);
      mote._x += 20 + Math.random() * 50;
      mote._xscale = mote._yscale = Math.random() * 50 + 50;
      mote.vx = -5;
      mote.vy = Math.random() * 15 + 5;
      mote.vr = Math.random() * 20;
      mote._alpha = Math.random() * 70 + 30;
      mote.onEnterFrame = moveMote;
   }
}
function moveMote()
{
   this.vx += -0.5;
   this.vy *= 0.98;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vr;
   if(this._x < -this._parent._x)
   {
      this.removeMovieClip();
   }
}
function setClickTrunk()
{
   trunk.onRollOver = _root.useArrow;
   trunk.onRelease = function()
   {
      _root.manualSay(char, "The trunk is locked.");
   };
}
function useLuggageKey()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(coalTarget);
   coalTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("Train/frenchTrunk.swf", true, true);
      _root.closePopupFunction = function()
      {
         delete _root.closePopupFunction;
         _root.manualSay(char, "The device is in Tesla's\ntrunk! He's the thief!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = LeMonde;
            _root.manualSay(LeMonde, "I'll inform the\nsecurity guard!");
            LeMonde.sayFunction = function()
            {
               delete this.sayFunction;
               getGuard();
            };
         };
      };
   };
}
function useLuggageKey2()
{
   _root.manualSay(char, "I already used the key and\nfound the stolen device.");
}
function useLuggageKey3()
{
   char.clickClipTarget(coalTarget);
   coalTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("Train/frenchTrunk.swf", true, true);
   };
}
function getGuard()
{
   LeMonde.canRun = true;
   leftTarget._x = -1200;
   LeMonde.clickClipTarget(leftTarget);
   LeMonde.reachedTargetFunction = function()
   {
      LeMonde._visible = false;
      panChar = Tesla;
      Tesla._visible = Pinkerton._visible = Porter._visible = true;
      Tesla.avatar.mouthFrame = "shadyCop";
      Tesla.avatar.overshirtFrame = "MTteslaChains";
      Tesla.avatar.setParts();
      Tesla.avatar.arm1._visible = Tesla.avatar.arm2._visible = Tesla.avatar.hand1._visible = Tesla.avatar.hand2._visible = false;
      Tesla.clickClipTarget(rightTarget);
      Pinkerton.clickClipTarget(rightTarget);
      Porter.clickTarget(610, baseGround);
      Tesla.reachedTargetFunction = function()
      {
         finishGuard();
      };
      _root.manualSay(Tesla, "I didn't do it! I have\nno idea how that got in\nthere. I'm innocent!");
      Tesla.sayFunction = function()
      {
         _root.manualSay(Pinkerton, "That's what they all say.\nTo the brig with you!");
      };
   };
}
function finishGuard()
{
   panChar = char;
   _root.manualSay(Porter, "Too much excitement for my\nblood! Could you return this device\nto Mr. Edison for me?");
   Porter.sayFunction = function()
   {
      char.loadScene("EdisonCabin", 585, 450);
   };
   char.avatar.completeEvent("train_caughtTesla");
}
function setWearingOutfit()
{
   LeMonde._visible = true;
   LeMonde._xscale *= -1;
   delete LeMonde.targetFunction;
   LeMonde.interaction = "phrase";
   LeMonde.talkyText = "You're a dead ringer\nfor the Porter!";
}
function setLeMondeWaiting()
{
   LeMonde._visible = true;
   LeMonde._xscale *= -1;
   delete LeMonde.targetFunction;
   LeMonde.interaction = "phrase";
   LeMonde.talkyText = "You have the key?";
}
function setLeMondeHint()
{
   LeMonde._visible = true;
   LeMonde._xscale *= -1;
   delete LeMonde.targetFunction;
   LeMonde.interaction = "chat";
   LeMonde.q1 = "Excuse me.";
   LeMonde.a1 = "Pardon moi! I did not realize\nsomeone was in here.";
   LeMonde.q2 = "It's all right. I'm trying to get into\nTesla's trunk. He might have\nhidden Edison's device in there.";
   LeMonde.a2 = "Perhaps the key is\nin his cabin!";
   LeMonde.q3 = "That's the problem.";
   LeMonde.a3 = "I have an idea. You look just\nlike the porter. Why not put on\nthe porter's clothes and bring\nMonsieur Tesla a drink?";
   LeMonde.askFunction3 = function()
   {
      char.avatar.completeEvent("train_getPortersOutfit");
   };
   LeMonde.chatFunction3 = function()
   {
      _root.manualSay(char, "Ingenious! Maybe the porter\nkeeps an extra outfit in\nthe porter closet.");
   };
}
function setCoal()
{
   scissors._visible = false;
   coal.hit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("magnify");
   };
   coal.hit.onRelease = function()
   {
      char.clickClipTarget(coalTarget);
   };
   coalTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.takeClick._visible = true;
      _root.manualSay(char, "There are coal smudges\non this trunk.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         delete coal.onRollOver;
         delete coal.onRelease;
         char.action("place");
         throwScissors();
      };
   };
}
function throwScissors()
{
   scissors._visible = true;
   scissors.startX = scissors._x;
   scissors.throwDistance = 400;
   scissors.throwRotation = 200;
   scissors._x += scissors.throwDistance;
   scissors._rotation += scissors.throwRotation;
   scissors.vx = -30;
   scissors.onEnterFrame = moveScissors;
}
function moveScissors()
{
   this._x += this.vx;
   this._rotation += this.throwRotation / (this.throwDistance / this.vx);
   if(this._x <= this.startX)
   {
      this._x = this.startX;
      this._rotation = 0;
      this.t = 0;
      this.mag = 3;
      this.by = this._y;
      this.nextFrame();
      this.onEnterFrame = shakeScissors;
      char.avatar.stop();
   }
}
function shakeScissors()
{
   this.t += 1.5707963267948966;
   this._y = this.by - this.mag * Math.sin(this.t);
   this.mag -= 0.2;
   if(this.mag <= 0)
   {
      delete this.onEnterFrame;
      char._xscale = -char.charScale;
      char.action("pop");
      _root.manualSay(char, "Yikes!! Looks like\nsomeone doesn't want\nme snooping around!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         addClue(5);
         char.avatar.getItem(scissorsNum);
         _root.pickedItem = scissorsNum;
         _root.popup("getcard.swf");
         scissors._visible = false;
         _root.takeClick._visible = false;
         delete coal.hit.onRollOver;
         delete coal.hit.onRelease;
         setClickTrunk();
      };
   }
}
baseGround = 477;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Luggage Car";
roomNo = 492;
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
