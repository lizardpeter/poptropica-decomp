function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 15122500, "open", "wwAnnie", "freckles", 1, "Gtour", "Gtour", "HunterGiveUp", 1, "pamphlets", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 14601384, 6710886, "casual", "Gcrone", "MTHbasho", "MTnyReporter", "MTtownie02", "SS", "SS", 1, "cane02", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 6184576, 0, "squint", "Gboater", 1, "Gcloaked", "Gboater", "Gcloaked", "Gcloaked", "Gcloaked", "rose", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16441545, 3021583, "open", "Glodger", "MTHscaredSumo", 1, "Glodger", "Glodger", "Glodger", 1, "briefcase01", 1, 1);
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   pamphlet._visible = false;
   char1._visible = false;
   char2._visible = false;
   char3._visible = false;
   char4._visible = false;
   if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      sharedContent.turnToNight();
   }
   if(char.avatar.checkEvent("ghost_chasingCloakedFigure"))
   {
      stumpLid.nextFrame();
   }
   else if(char.avatar.checkEvent("ghost_exitedCatacombs"))
   {
      stumpLid.nextFrame();
      char3._visible = true;
      char._x = stumpExit._x;
      char._y = stumpExit._y;
      exitingCatacombs = true;
   }
   else
   {
      stumpExit._visible = false;
   }
   if(!char.avatar.checkEvent("ghost_locatedSilasMoon"))
   {
      setLodger();
   }
   else if(!char.avatar.checkEvent("ghost_toldSilasMoon"))
   {
      setLodgerFinal();
   }
   if(!char.avatar.checkItem(pamphletNum))
   {
      setGetPamphlet();
   }
   setMazeExits();
}
function init2()
{
   if(exitingCatacombs)
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 30)
         {
            delete onEnterFrame;
            char._xscale = -char.charScale;
            _root.manualSay(char, "Someone's coming! I'd better\nnot let him see me.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               char.clickClipTarget(hideTarget);
               hideTarget.targetFunction = function()
               {
                  char._xscale = -char.charScale;
                  char.action("duck");
                  wait = 0;
                  onEnterFrame = function()
                  {
                     wait++;
                     if(wait > 30)
                     {
                        delete onEnterFrame;
                        showCloakedFigure();
                     }
                  };
               };
            };
         }
      };
   }
}
function setGetPamphlet()
{
   char4._visible = false;
   onEnterFrame = function()
   {
      if(char._x < magistrateTarget._x)
      {
         delete onEnterFrame;
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char.clickClipTarget(pamphletTarget);
         pamphletTarget.targetFunction = function()
         {
            char1._visible = true;
            char1.phantom(25);
            char1.curGlow = char1.filters[0];
            char._xscale = -char.charScale;
            char.action("pop");
            _root.manualSay(char, "What was that sound!?");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               char._xscale = char.charScale;
               startTourGuide();
            };
         };
      }
   };
}
function startTourGuide()
{
   char.action("tremble");
   savedPanMax = _root.panMax;
   _root.panMax = 20;
   panChar = char1;
   tourGuideTarget.onEnterFrame = function()
   {
      if(char1._alpha < 100)
      {
         char1._alpha += 2;
         char1.curGlow.alpha = 1 - char1._alpha / 100;
         char1.filters = [char1.curGlow];
      }
      else
      {
         char1.unPhantom();
         delete this.onEnterFrame;
      }
   };
   char1.clickClipTarget(tourGuideTarget);
   char1.reachedTargetFunction = function()
   {
      char.charState = null;
      char.avatar.gotoAndPlay("stand");
      _root.manualSay(char1, "The sun is setting, and soon it\nwill be the witching hour. Why not\nallow me to be your guide to some\nof our town’s most haunted sites?");
      char1.sayFunction = function()
      {
         _root.manualSay(char, "Are there really ghosts\nin Hemlock Harbor?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char1, "There are indeed. Hmm...the fog\nseems to be diminishing.");
            fadeFog();
            char1.sayFunction = function()
            {
               char1.avatar.mouthFrame = "distressedMom";
               char1.action("tremble");
            };
         };
      };
   };
}
function fadeFog()
{
   createEmptyMovieClip("fogFader", getNextHighestDepth());
   fogFader.onEnterFrame = function()
   {
      _root.ghostFog1.offsetY += 1;
      _root.ghostFog2.offsetY += 1;
      if(_root.ghostFog1.offsetY > 50)
      {
         delete this.onEnterFrame;
         showMagistrate();
      }
   };
}
function showMagistrate()
{
   char1.action("grief");
   char2._visible = true;
   char2.clickClipTarget(magistrateTarget);
   char2.reachedTargetFunction = function()
   {
      char.action("grief");
      char._xscale = -char.charScale;
      panChar = char;
      _root.manualSay(char1, "Yikes! I need to\nbe on my way before\nI get in trouble.");
      char1.sayFunction = function()
      {
         char1.clickTarget(-100, char1._y);
         char1.canRun = true;
         char1.maxSpeed = char1.runMaxSpeed;
         panChar = char;
         showPamphlet();
      };
   };
   char2.interaction = "phrase";
   char2.talkyText = "*Sigh* There was a time when Hemlock Harbor\nwas a peaceful village, before this\nflock of ghost-hunting imbeciles turned\nit into a cheap tourist destination.";
}
function showPamphlet()
{
   pamphlet._visible = true;
   pamphlet.play();
}
function getPamphlet()
{
   pamphlet._visible = false;
   char.avatar.getItem(pamphletNum);
   _root.pickedItem = pamphletNum;
   _root.popup("getcard.swf");
   getFunction = function()
   {
      delete getFunction;
      _root.panMax = savedPanMax;
      char2.onPress();
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         char2.talkyText = "If you have no business in\nthese woods, I suggest you\nfind lodging for the night.";
         _root.takeClick._visible = false;
         char2.onPress();
         char4._visible = true;
      };
   };
}
function showCloakedFigure()
{
   panChar = char3;
   char3._visible = true;
   char3.clickClipTarget(cloakedTarget);
   char3.reachedTargetFunction = function()
   {
      _root.manualSay(char3, "Aaaa...aaaa...");
      char3.action("spit");
      char3.sayFunction = function()
      {
         _root.manualSay(char3, "Achoo!");
         char3.action("spitStart");
         this.sayFunction = function()
         {
            panChar = char;
            char3.onPress();
            char3.interaction = "statement";
            char.talkyText = "Ghosts don't sneeze!\nWho are you?!";
            char3.targetFunction = function()
            {
               char3.action("tremble");
            };
            char.sayFunction = function()
            {
               delete this.sayFunction;
               char3.checkHits = true;
               char3.clickClipTarget(stumpPlatform);
               char3.reachedTargetFunction = dropIntoStump;
               char.avatar.completeEvent("ghost_chasingCloakedFigure");
            };
         };
      };
   };
}
function dropIntoStump()
{
   char3.setMask(stumpMask);
   char3.action("falling");
   char3.vSpeed = 0;
   char3.onEnterFrame = function()
   {
      this.vSpeed += gravity;
      this._y += this.vSpeed;
      if(this._y > downLimit)
      {
         delete this.onEnterFrame;
         char.clickClipTarget(stumpExit);
         _root.manualSay(char, "Get back here!");
         stumpExit.desc = ["GraveLotA", 320, 380];
      }
   };
}
function setMazeExits()
{
   gateExit.targetFunction = function()
   {
      char.avatar.FunBrain_so.data.ghostMazeLoc = 3;
      char.exitRoom(gateExit);
   };
   stumpExit.targetFunction = function()
   {
      char.avatar.FunBrain_so.data.ghostMazeLoc = 2;
      char.exitRoom(stumpExit);
   };
}
function setLodger()
{
   char4._visible = true;
   char4.interaction = "chat";
   char4.q2 = "Is something wrong?";
   char4.a2 = "I've been searching the cemetery\nfor days trying to find where my uncle,\nSilas Moon, is buried.";
   char4.q3 = "Can I help?";
   char4.a3 = "Maybe the location is recorded\nsomewhere in the town archives\nat the Hemlock Herald.";
   char4.askFunction3 = function()
   {
      char.avatar.completeEvent("ghost_spokeToLodger");
   };
   char4.chatFunction3 = function()
   {
      _root.manualSay(char4, "If you help me, you can\nhave my room at the inn.");
   };
}
function setLodgerFinal()
{
   char4._visible = true;
   char4.interaction = "phrase";
   char4.talkyText = "Any luck finding information\nabout my uncle?";
   char4.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete char4.targetFunction;
   };
   char4.sayFunction = function()
   {
      _root.manualSay(char, "Lot C, Plot 84.");
      char.sayFunction = function()
      {
         _root.manualSay(char4, "Thanks, I just want to\npay my respects and get out\nof this scary town.");
         char4.sayFunction = function()
         {
            _root.manualSay(char4, "Here’s my key.");
            char4.sayFunction = function()
            {
               char.avatar.completeEvent("ghost_toldSilasMoon");
               char.avatar.getItem(keyNum);
               _root.pickedItem = keyNum;
               _root.popup("getcard.swf");
               char4.clickClipTarget(pamphletTarget);
               char4.reachedTargetFunction = function()
               {
                  char4._visible = false;
                  _root.takeClick._visible = false;
               };
            };
         };
         delete char.sayFunction;
      };
   };
}
function addTwinkle(px, py, scale) /*: 5 4 3 2 */
{
   twinkle = bd.attachMovie("StarTwinkle", "twinkle" + bd.getNextHighestDepth(), bd.getNextHighestDepth());
   twinkle._x = px * _root.bdScale;
   twinkle._y = py * _root.bdScale;
   twinkle._xscale = twinkle._yscale = scale * _root.bdScale;
   twinkle.t = Math.random() * 6;
   twinkle.onEnterFrame = moveTwinkle;
}
function moveTwinkle()
{
   this.t += 0.1;
   this._rotation += 3;
   this._alpha = 200 * Math.sin(this.t) - 100;
}
baseGround = 810;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Foggy Forest";
roomNo = 549;
fogOffsetY = -100;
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
_root.loadSceneChars(4);
