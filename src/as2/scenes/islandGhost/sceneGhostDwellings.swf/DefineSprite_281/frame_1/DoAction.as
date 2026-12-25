function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 4666144, "open", "bartenderPub", "PuertoRicoFarmer2", 1, "Gtent", "Gtent", "HunterGiveUp", 1, 1, "Gtent", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 14601384, 6710886, "casual", "Gcrone", "MTHbasho", "MTnyReporter", "MTtownie02", "SS", "SS", 1, "cane02", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 3021583, "open", "Glodger", "MTHscaredSumo", 1, "Glodger", "Glodger", "Glodger", 1, "briefcase01", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 5720882, "squint", "Gboater", 1, "wwMarshal", "Gboater", "Gboater", "eiffel", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setupBlockedBinoculars();
   cLodger._visible = false;
   cMagistrate._visible = false;
   cBoater._visible = false;
   cTentGuy._xscale = 100;
   cTentGuy.interaction = "phrase";
   cTentGuy.talkyText = "This is the day,\nI can tell!";
   b1.id = b2.id = b3.id = b4.id = b5.id = "nohit";
   if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      boat.gotoAndStop(2);
      bgVector.shadowShape._alpha = 100;
      if(char.avatar.checkItem(medalNum))
      {
         bgVector.roses.nextFrame();
         bgVector.shadowShape.nextFrame();
      }
      sharedContent.turnToNight();
   }
   _root.convertToBitmap(boat, false);
   boat._visible = false;
   boatLine._visible = false;
   boatDoor._visible = false;
   if(char.avatar.checkEvent("ghost_sawNewspaper"))
   {
      binoculars._visible = false;
      setupBoatGuy();
   }
   else if(char.avatar.checkItem(violinNum))
   {
      if(char.avatar.checkEvent("ghost_arrestedTentGuy"))
      {
         setupTentGuyArrested();
         setupBinoculars();
      }
      else
      {
         setupTentGuyArrest();
      }
      if(char.avatar.checkEvent("ghost_playedViolin"))
      {
         delete useViolin;
      }
   }
   else
   {
      setupState1();
   }
   if(char.avatar.checkEvent("ghost_sawCrone"))
   {
      cellarDoor._visible = true;
      croneFrontDoor._visible = true;
      binoculars._visible = false;
   }
   else
   {
      cellarDoor._visible = false;
      croneFrontDoor._visible = false;
   }
}
function init2()
{
   if(char.avatar.checkEvent("ghost_placedThermometer") && char.avatar.checkEvent("ghost_sawPrisoner") && !char.avatar.checkEvent("ghost_shipWreckOpen"))
   {
      sharedContent.showGadgetAlert("thermometer");
      char.avatar.completeEvent("ghost_saidCheckLighthouse");
      _root.manualSay(char, "The thermometer sensor is\npicking up a drop in temperature.\nI should go check the lighthouse.");
   }
}
function setupState1()
{
   cTentGuy.talkyText = "I’ve been waiting forever\nto see the Woman in the Window.\nI hope she shows up soon.";
   cTentGuy.targetFunction = function()
   {
      _root.takeClick._visible = true;
      cTentGuy.sayFunction = function()
      {
         _root.manualSay(cTentGuy, "The Magistrate’s already\nwarned me twice about\nghost hunting.");
         cTentGuy.sayFunction = function()
         {
            _root.takeClick._visible = false;
            delete cTentGuy.sayFunction;
         };
      };
   };
}
function setupLodger()
{
   if(char.avatar.checkEvent("ghost_spokeToLodger"))
   {
      cLodger.clickClipTarget(lodgerTarget);
      cLodger._visible = true;
      cLodger.interaction = "phrase";
      cLodger.talkyText = "Maybe you can find record\nof my uncle, Silas Moon\nsomewhere on Main Street.";
   }
   else
   {
      cLodger.canRun = true;
      cLodger.checkHits = true;
      cLodger.interaction = "phrase";
      cLodger.talkyText = "Maybe you can find record\nof my uncle, Silas Moon\nsomewhere on Main Street.";
      char.airControl = false;
      char.mouseFollow = false;
      _root.takeClick._visible = true;
      char.clickClipTarget(charTarget);
      charTarget.targetFunction = function()
      {
         char._xscale = -100;
      };
      this.onEnterFrame = function()
      {
         if(Math.abs(innDoor._x - char._x) > 200)
         {
            cLodger._visible = true;
            this.onEnterFrame = function()
            {
               cLodger.maxSpeed = cLodger.runMaxSpeed - 3;
               lodgerTarget._x = charTarget._x + 100;
               cLodger.clickClipTarget(lodgerTarget);
               cLodger.reachedTargetFunction = function()
               {
                  cLodger._xscale = 100;
                  _root.manualSay(cLodger, "I heard you say\nyou were looking for\na place to stay.");
                  cLodger.sayFunction = function()
                  {
                     _root.manualSay(cLodger, "I don’t want to spend\nanother minute in that spooky\nplace. If you can help me,\nyou can have my room.");
                     cLodger.sayFunction = function()
                     {
                        _root.manualSay(char, "How can I help?");
                        char.sayFunction = function()
                        {
                           _root.manualSay(cLodger, "My uncle, Silas Moon,\nis buried somewhere in the\ncemetery, but I don’t\nknow where.");
                           cLodger.sayFunction = function()
                           {
                              _root.manualSay(cLodger, "There must be records of\nthat sort of thing somewhere\non Main Street.");
                              cLodger.sayFunction = function()
                              {
                                 char.avatar.completeEvent("ghost_spokeToLodger");
                                 _root.takeClick._visible = false;
                                 delete cLodger.sayFunction;
                              };
                           };
                           delete char.sayFunction;
                        };
                     };
                  };
               };
               delete this.onEnterFrame;
            };
         }
      };
   }
}
function setupLodgerFinal()
{
   cLodger.clickClipTarget(lodgerTarget);
   cLodger._visible = true;
   cLodger.interaction = "phrase";
   cLodger.talkyText = "Did you have any luck\nfinding information about\nmy uncle?";
   cLodger.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete cLodger.targetFunction;
   };
   cLodger.sayFunction = function()
   {
      char.avatar.completeEvent("ghost_toldSilasMoon");
      _root.manualSay(char, "Lot C, Plot 84.");
      char.sayFunction = function()
      {
         _root.manualSay(cLodger, "Thanks, I just want to\npay my respects and get out\nof this scary town.");
         cLodger.sayFunction = function()
         {
            _root.manualSay(cLodger, "Here’s my key.");
            cLodger.sayFunction = function()
            {
               char.avatar.getItem(keyNum);
               _root.pickedItem = keyNum;
               _root.popup("getcard.swf");
               lodgerTarget._x = 0;
               lodgerTarget._y = 1588;
               cLodger.checkHits = true;
               cLodger.canRun = true;
               cLodger.maxSpeed = cLodger.runMaxSpeed;
               cLodger.clickClipTarget(lodgerTarget);
               cLodger.reachedTargetFunction = function()
               {
                  cLodger._visible = false;
                  _root.takeClick._visible = false;
               };
            };
         };
         delete char.sayFunction;
      };
   };
}
function setupTentGuyArrest()
{
   cTentGuy.talkyText = "Still no luck, but she’s\ngoing to appear any second.\nI can feel it!";
   cTentGuy.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete this.targetFunction;
   };
   cTentGuy.sayFunction = function()
   {
      cMagistrate._visible = true;
      cMagistrate.clickClipTarget(magTarget);
      cMagistrate.reachedTargetFunction = function()
      {
         cTentGuy._xscale = 100;
         _root.manualSay(cMagistrate, "Young man, this is the\nthird time I’ve found you\nignoring the prohibition\nagainst tracking ghosts!");
         cMagistrate.sayFunction = function()
         {
            _root.manualSay(cMagistrate, "Now, come with me!");
            cMagistrate.sayFunction = function()
            {
               _root.manualSay(cTentGuy, "Uh oh, I’m in\nfor it now!");
               cTentGuy.sayFunction = function()
               {
                  magTarget._x = 1930;
                  cMagistrate.clickClipTarget(magTarget);
                  cTentGuy.clickClipTarget(magTarget);
                  cMagistrate.reachedTargetFunction = function()
                  {
                     cTentGuy._visible = false;
                     cMagistrate._visible = false;
                     _root.takeClick._visible = false;
                     setupBinoculars();
                     char.avatar.completeEvent("ghost_arrestedTentGuy");
                  };
                  delete this.sayFunction;
               };
               delete this.sayFunction;
            };
         };
      };
      delete this.sayFunction;
   };
}
function setupTentGuyArrested()
{
   cTentGuy._visible = false;
}
function setupSawCrone()
{
   cTentGuy._visible = false;
   cellarDoor._visible = true;
}
function setupBoatGuy()
{
   cTentGuy._visible = false;
   if(char.avatar.checkItem(keyNum))
   {
      cBoater._visible = true;
      cBoater.interaction = "phrase";
      cBoater.talkyText = "Whew! I’m exhausted after\na long trip. Do you know of any\navailable rooms in town?";
   }
   else
   {
      cBoater._visible = false;
      setupBoatDoor();
   }
   b1.id = b2.id = b3.id = b4.id = b5.id = "hit";
   boat._visible = true;
   boatLine._visible = true;
}
function setupBlockedBinoculars()
{
   binoculars.onRollOver = _root.useArrow;
   binoculars.onRelease = function()
   {
      _root.manualSay(char, "He wouldn't like it if\nI took his binoculars.");
   };
}
function setupBinoculars()
{
   if(char.avatar.checkItem(binocularsNum))
   {
      binoculars._visible = false;
   }
   else
   {
      binoculars.funcName = "itemHit";
      binoculars.item = binocularsNum;
      binoculars.id = "hit";
      binoculars.onRollOver = _root.useArrow;
      binoculars.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function useKey()
{
   if(char.avatar.checkEvent("ghost_sawNewspaper"))
   {
      if(Math.abs(char._x - cBoater._x) < 300)
      {
         char.clickClipTarget(boatTalkTarget);
         boatTalkTarget.targetFunction = function()
         {
            char._xscale = -100;
         };
         _root.takeClick._visible = true;
         _root.pickedItem = keyNum;
         _root.giveTarget = cBoater;
         _root.popup("givecard.swf");
         cBoater.giveFunction = function()
         {
            _root.closePopup();
            char.avatar.deleteItem(keyNum);
            _root.manualSay(cBoater, "Thanks, friend! I can’t\nwait to get some rest.");
            cBoater.sayFunction = function()
            {
               _root.manualSay(cBoater, "Feel free to use my\nboat anytime you’d like.");
               cBoater.sayFunction = function()
               {
                  cBoater.clickClipTarget(boaterTarget);
                  cBoater.reachedTargetFunction = function()
                  {
                     cBoater._visible = false;
                     setupBoatDoor();
                     _root.takeClick._visible = false;
                  };
                  delete cBoater.sayFunction;
               };
            };
         };
      }
      else
      {
         _root.manualSay(char, "There's no reason\nto use the key here.");
      }
   }
   else
   {
      _root.manualSay(char, "There's no reason\nto use the key here.");
   }
}
function useViolin()
{
   if(char.avatar.checkEvent("ghost_sawCrone"))
   {
      _root.manualSay(char, "Now is not a good time\nto play the violin.");
   }
   else
   {
      _root.takeClick._visible = true;
      var wait = 0;
      panChar = panTarget;
      panTarget.onEnterFrame = function()
      {
         wait++;
         if(wait > 45)
         {
            _root.takeClick._visible = false;
            _root.popup("Ghost/violin.swf", true);
            _root.closePopupFunction = function()
            {
               panChar = char;
               delete _root.closePopupFunction;
            };
            delete panTarget.onEnterFrame;
         }
      };
   }
}
function finishViolin()
{
   delete _root.closePopupFunction;
   panChar = panTarget;
   _root.takeClick._visible = true;
   var wait = 0;
   this.onEnterFrame = function()
   {
      window.nextFrame();
      wait++;
      if(wait > 80)
      {
         wait = 0;
         panChar = char;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 45)
            {
               _root.manualSay(char, "Something’s going on up\nthere. I need to get a\nbetter look.");
               char.sayFunction = function()
               {
                  char.avatar.completeEvent("ghost_playedViolin");
                  cTentGuy.talkyText = "I think I saw something\na bit ago... she's real!";
                  useViolin = function()
                  {
                     _root.manualSay(char, "I already played.\nNow I need to get a better\nlook at that window.");
                  };
                  _root.takeClick._visible = false;
                  delete char.sayFunction;
               };
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function useBinoculars()
{
   _root.popup("Ghost/BinocularsCroneHouse.swf", true, true);
}
function finishBinoculars()
{
   char.avatar.completeEvent("ghost_sawCrone");
   cellarDoor._visible = true;
   croneFrontDoor._visible = true;
   _root.closePopup();
   _root.takeClick._visible = true;
   _root.manualSay(char, "I can’t believe it.\nA real ghost!");
   char.sayFunction = function()
   {
      _root.manualSay(char, "She seems to want me\nto come to her.\nDo I dare?");
      char.sayFunction = function()
      {
         _root.takeClick._visible = false;
      };
   };
}
function setupBoatDoor()
{
   boatDoor._visible = true;
}
baseGround = 2150;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ghost Dwellings";
roomNo = 554;
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
var cTentGuy = char1;
var cMagistrate = char2;
var cLodger = char3;
var cBoater = char4;
croneFrontDoor.onRollOver = _root.useArrow;
croneFrontDoor.onRelease = function()
{
   _root.manualSay(char, "The front door is boarded up.\nMaybe there's another way in.");
};
