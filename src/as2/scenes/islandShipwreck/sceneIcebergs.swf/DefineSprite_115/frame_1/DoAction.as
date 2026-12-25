function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 5716263, "open", "Gboater", "SRishmael", 1, "SRishmael", "SRishmael", "eiffel", 1, 1, "SRishmael", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 15258155, "open", "astroPrincess", 1, 1, "SRstarbuck", "SRstarbuck", "mtCleveland", 1, "microphone", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 13806194, 5257770, "open", "shark", "SRstubb", 1, "SRstubb", "SRstubb", "MTnyReporter", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 6048834, "open", 2, "SRflask", 1, "SRflask", "SRflask", "mtTwain", 1, "spatulla", "SRflask", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 15455166, 10066329, "open", 14, "SRboomer", 1, "SRboomer", "Glighthouse", "eiffel", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16703704, 7489066, "open", "astroKing", 1, "SS", "SRrich02", "SRrich", "ss", 1, "dollars", "SRishmael", 1);
   char6.avatar.nextFrame();
   char7.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16441545, 7489066, "open", 2, 1, 1, "Sears1", "vendor", "chineseArtist", 1, 1, "SRishmael", 1);
   char7.avatar.nextFrame();
   char8.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16703704, 16106580, "open", "astroServant1", 1, 1, 21, "tailor", 6, 1, 1, "SRishmael", 1);
   char8.avatar.nextFrame();
   char9.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 5257770, "open", "astroKing", 1, 1, 36, "finVendor", "adams", 1, 1, "SRishmael", 1);
   char9.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   sharedContent.makeWater(1070, undefined, 1848936, undefined, 90);
   sub._visible = false;
   subHit.id = null;
   subHit2.id = null;
   for(i = 1; i <= 2; i++)
   {
      lifeSaver = this["lifeSaver" + i];
      lifeSaver.platform = this["lifeSaverHit" + i];
      sharedContent.addFloat(lifeSaver);
   }
   for(i = 5; i >= sharedContent.stageNumber; i--)
   {
      this["char" + i]._visible = false;
   }
   lifeBoat.platform = lifeBoatHit;
   sharedContent.addFloat(lifeBoat);
   setSavedNPCDialogue();
   setOtherNPCDialogue();
   if(sharedContent.stageNumber == 7)
   {
      setStage7();
   }
   else if(sharedContent.stageNumber > 1)
   {
      this["setStage" + sharedContent.stageNumber]();
      sawSinkEvent = "shipwreck_sawSink" + (sharedContent.stageNumber - 1);
      if(!char.avatar.checkEvent(sawSinkEvent))
      {
         if(sharedContent.stageNumber != 6)
         {
            char.avatar.completeEvent(sawSinkEvent);
         }
         savingNPC = true;
         savedChar = this["char" + (sharedContent.stageNumber - 1)];
         charOnEnterFrame = char.onEnterFrame;
         savedCharOnEnterFrame = savedChar.onEnterFrame;
         delete char.onEnterFrame;
         delete savedChar.onEnterFrame;
         savedChar.currentHit = null;
         char.currentHit = null;
         savedCharTarget._x = savedChar._x;
         savedCharTarget._y = savedChar._y;
         lifeSaver1._x = lifeSaverHit1._x = savedCharTarget._x;
         lifeSaver2._x = lifeSaverHit2._x = savedCharTarget._x - 140;
         savedChar._x = savedChar.targetX -= 200;
         savedChar._y = savedChar.targetY = savedChar.ground = savedChar.baseGround = baseGround;
         savedChar.checkHits = true;
         char._x = savedChar._x - 300;
         char._y = savedChar._y;
         _root.camera._x = -panChar._x + 320;
         if(_root.camera._x > 0)
         {
            _root.camera._x = 0;
         }
         _root.camera._y = -downLimit + 480;
      }
   }
   setFaucet();
}
function init2()
{
   if(savingNPC)
   {
      _root.takeClick._visible = true;
      char.onEnterFrame = charOnEnterFrame;
      savedChar.onEnterFrame = savedCharOnEnterFrame;
      savedChar.clickClipTarget(savedCharTarget);
      savedChar.reachedTargetFunction = function()
      {
         this._xscale = this.charScale;
         this.speed = 0;
         this.checkHits = false;
         this._x = savedCharTarget._x;
         this._y = savedCharTarget._y;
      };
      this["startSaving" + sharedContent.stageNumber]();
   }
   else if(finishingBonus)
   {
      _root.takeClick._visible = true;
      _root.manualSay(char5, "Great work. I knew we\ncould count on you!");
      char5.sayFunction = function()
      {
         delete this.sayFunction;
         this.onPress();
         _root.takeClick._visible = false;
      };
   }
}
function setOtherNPCDialogue()
{
   char6.interaction = "phrase";
   char6.talkyText = "What a nightmare!\nThis has completely\nruined my dinner plans.";
   if(sharedContent.stageNumber > 1)
   {
      char7.interaction = "phrase";
      char7.talkyText = "Thanks for saving my brother!";
   }
   else
   {
      char7.interaction = "phrase";
      char7.talkyText = "My brother, Ishmael,\nis still on the ship.\nYou've got to help him!";
   }
   char8.interaction = "phrase";
   char8.talkyText = "Thank goodness we\nmade it out!";
   char9.interaction = "phrase";
   char9.talkyText = "It's so cold. I\ncan see my breath!";
}
function setSavedNPCDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "There's no time to lose!\nGet back to the ship and\nlook for more passengers!";
   char2.interaction = "phrase";
   char2.talkyText = "Things aren't looking good\nover there. You should head\nback to the ship right away.";
   char3.interaction = "phrase";
   char3.talkyText = "Now get back to the ship\nand look for others!";
   char4.interaction = "phrase";
   char4.talkyText = "Hurry back! The captain\nis still on board!";
   char5.interaction = "phrase";
   char5.talkyText = "Thanks for everything.\nI owe you my life.";
}
function setFinishedNPCDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "You're a real hero!";
   char2.interaction = "phrase";
   char2.talkyText = "You've saved us all!";
   char3.interaction = "phrase";
   char3.talkyText = "I can't thank you enough\nfor saving me.";
   char4.interaction = "phrase";
   char4.talkyText = "Anybody need a cook?";
}
function startSaving2()
{
   char1.onPress();
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for saving me.\nI still don't believe that\nnice whale did all this.";
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Here, you might need this.");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.getItem(gadgetNum);
         _root.pickedItem = gadgetNum;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            _root.popup("Shipwreck/SinkingShip.swf");
            finishCutScene = function()
            {
               setSavedNPCDialogue();
               char1.onPress();
               _root.takeClick._visible = false;
            };
         };
      };
   };
}
function startSaving3()
{
   char2.onPress();
   char2.interaction = "phrase";
   char2.talkyText = "Looks like I won't win the\nTour Director Bureau's gold\nseal this year, either.";
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "Oh well. Thanks anyway.");
      char2.sayFunction = function()
      {
         delete char2.sayFunction;
         _root.popup("Shipwreck/SinkingShip.swf");
         finishCutScene = function()
         {
            setSavedNPCDialogue();
            char2.onPress();
            _root.takeClick._visible = false;
         };
      };
   };
}
function startSaving4()
{
   char3.avatar.itemFrame = "maintenanceMan";
   char3.avatar.loadPart("item", "maintenanceMan");
   char3.onPress();
   char3.interaction = "statement";
   char.talkyText = "I lied. The captain didn't\norder you off the ship.";
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char3, "Why, you little -- !\nWell, I guess you saved\nmy life. Thanks.");
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "Take this. It might\ncome in handy.");
         char3.sayFunction = function()
         {
            delete this.sayFunction;
            char3.avatar.itemFrame = 1;
            char3.avatar.loadPart("item", 1);
            char.avatar.getItem(wrenchNum);
            _root.pickedItem = wrenchNum;
            _root.popup("getcard.swf");
            getFunction = function()
            {
               delete getFunction;
               _root.popup("Shipwreck/SinkingShip.swf");
               finishCutScene = function()
               {
                  setSavedNPCDialogue();
                  char3.onPress();
                  _root.takeClick._visible = false;
               };
            };
         };
      };
   };
}
function startSaving5()
{
   char4.onPress();
   char4.interaction = "phrase";
   char4.talkyText = "Thanks. I feel so nice and\nwarm on this iceberg!";
   char4.sayFunction = function()
   {
      delete char4.sayFunction;
      _root.popup("Shipwreck/SinkingShip.swf");
      finishCutScene = function()
      {
         setSavedNPCDialogue();
         char4.onPress();
         _root.takeClick._visible = false;
      };
   };
}
function startSaving6()
{
   char5.onPress();
   char5.interaction = "phrase";
   char5.talkyText = "Thanks. I owe\nyou my life.";
   char5.sayFunction = function()
   {
      _root.manualSay(char5, "I guess that whale isn't so bad\nafter all. Why don't you\ntake my captain's medallion.\nYou've earned it this day.");
      char5.sayFunction = function()
      {
         delete char5.sayFunction;
         char.avatar.completeEvent("shipwreck_sawSink5");
         char.avatar.getItem(medalNum);
         _root.pickedItem = medalNum;
         campaignName = "SOSPromo";
         _root.popup("congratsBonus.swf", true);
         setStage6();
         _root.takeClick._visible = false;
      };
   };
}
function setStage6()
{
   setFinishedNPCDialogue();
   char5.interaction = "phrase";
   char5.talkyText = "We can still use your\nhelp, if you're willing.\nHere's what you need to know.";
   char5.sayFunction = function()
   {
      _root.popup("Shipwreck/bonusQuest.swf", true);
   };
   if(char.avatar.checkItem(suitNum))
   {
      showSub();
   }
}
function setStage7()
{
   setFinishedNPCDialogue();
   char5.interaction = "phrase";
   char5.talkyText = "Thanks for everything!\nAs for me, I guess it's\ntime to find a new job.";
   if(!char.avatar.checkEvent("shipwreck_sawSink6"))
   {
      finishingBonus = true;
      char.avatar.completeEvent("shipwreck_sawSink6");
      char._x = char5._x - 110;
      char._y = char5._y;
      char._xscale = -char.charScale;
   }
}
function startBonusQuest()
{
   _root.popup("Shipwreck/SinkingShip.swf");
   finishCutScene = function()
   {
      char5.onPress();
   };
}
function showSub()
{
   if(sub._visible)
   {
      return;
   }
   panChar = sub;
   _root.takeClick._visible = true;
   sub._visible = true;
   subHit.id = "hit";
   subHit2.id = "hit";
   sub.t = 0;
   sub.by = sub._y;
   sub.onEnterFrame = moveSub;
   sub.onRollOver = _root.useArrow;
   sub.onRelease = function()
   {
      char.clickClipTarget(subHit);
   };
   subHit.targetFunction = function()
   {
      char.loadScene("SeaFloor", 4750, 1130);
   };
}
function moveSub()
{
   this.t += 0.1;
   this._y = this.by + 2 * Math.sin(this.t);
   this._rotation = 2 * Math.cos(this.t);
   this.dy = (970 - this.by) / 10;
   if(this.dy < -2)
   {
      this.dy = -2;
   }
   this.by += this.dy;
   subHit._y = this._y;
   subHit._rotation = this._rotation;
   subHit2._y = this._y + 80;
   if(panChar == this && Math.abs(this.dy) < 0.1)
   {
      panChar = char;
      _root.takeClick._visible = false;
   }
}
function setFaucet()
{
   faucet.onRollOver = _root.useArrow;
   faucet.onPress = function()
   {
      this.onEnterFrame = addDrop;
   };
   faucet.onRelease = faucet.onReleaseOutside = function()
   {
      delete this.onEnterFrame;
   };
}
function addDrop()
{
   drop = this.attachMovie("HotChocolateDrop", "drop" + this.getNextHighestDepth(), this.getNextHighestDepth());
   drop._xscale = drop._yscale = Math.random() * 50 + 50;
   drop._x += Math.random() * 2 - 1;
   drop.vy = 0;
   drop.onEnterFrame = moveDrop;
}
function moveDrop()
{
   this.vy += 0.5;
   this._y += this.vy;
   if(this._y > 80)
   {
      this.onEnterFrame = splatDrop;
   }
}
function splatDrop()
{
   this._xscale += 25;
   this._yscale += 5;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
baseGround = 1300;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Iceberg Rescue Camp";
roomNo = 576;
cold = true;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(9);
