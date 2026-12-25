function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(4);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 13806194, 4404779, "casual", 358, "wwdeputy", 1, "pgmc", "pgmc", "pgmc", 1, "ppopgirl1", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, 1, 16441545, 7489323, "casual", 1, 1, "pgfan01", 1, "pgfan01", "pgfan01", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, 1, 16703704, 14403126, "open", 22, 1, 1, "pgfan02", "pgfan02", "astroalien4", "astrochance", "pgmegaphone", "pgfan02", 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, 1, 14999738, 14403126, 3, 408, "pgfan03", "pgfan03", "pgfan02", "pgfan03", "pgfan03", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   sharedContent.loadPoptropolis();
}
function tribeChanged()
{
   sharedContent.poptropolis.tribeChanged();
   char1.talkyText = "Ah, our representative from\n" + sharedContent.poptropolis.getPlayer().getTribe().getName() + ". You’re late!";
}
function init()
{
   var _loc2_ = false;
   sharedContent.makeWaterDrops();
   setFansStart();
   if(char.avatar.checkEvent("tribal_startedGames"))
   {
      char1._visible = false;
   }
   else if(char.avatar.checkEvent("tribal_talkedToMC"))
   {
      setStarted();
   }
   else
   {
      _loc2_ = true;
   }
   if(!char.avatar.checkEvent("tribal_selectedTribe"))
   {
      char._x = 255;
      char._y = 1020;
      _root.camera._x = 0;
      _root.takeClick._visible = true;
      _root.popup("Tribal/openingCutScene.swf");
   }
   else if(_loc2_ == true)
   {
      setIntroduction();
   }
   setEarthquake();
}
function init2()
{
}
function finishOpeningCutScene()
{
   _root.closePopupFunction = function()
   {
      char.avatar.completeEvent("tribal_selectedTribe");
      delete _root.closePopupFunction;
      if(!char.avatar.checkItem(jerseyNum))
      {
         _root.pickedItem = jerseyNum;
         char.avatar.getItem(jerseyNum);
         _root.popup("getcard.swf");
      }
      setIntroduction();
   };
   _root.popup("Tribal/selectTribe.swf", true, false, true);
   _root.takeClick._visible = false;
}
function setFansStart()
{
   char2.interaction = "phrase";
   char2.talkyText = "I couldn't believe my eyes--\nthe city of Poptropolis rose\nright up from the sea!";
   char3.interaction = "phrase";
   char3.talkyText = "My parents and grandparents\nnever got to see the\nPoptropolis Games, but I do!";
   char4.interaction = "phrase";
   char4.talkyText = "Once and for all, we'll find\nout which of the Poptropica\ntribes is the best!";
}
function setIntroduction()
{
   createEmptyMovieClip("char1Checker", getNextHighestDepth());
   char1Checker.onEnterFrame = function()
   {
      if(char._x > char1._x)
      {
         char1.onPress();
      }
   };
   char1.interaction = "phrase";
   char1.talkyText = "Ah, our representative from\n" + sharedContent.poptropolis.getPlayer().getTribe().getName() + ". You’re late!";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      delete this.targetFunction;
      _root.takeClick._visible = false;
      this.interaction = "chat";
      this.onPress();
   };
   char1.q1 = "Late? For what?";
   char1.a1 = "For the games, of course! The\nPoptropolis Games occur but\nonce every 100 years. We\nmustn’t keep the fans waiting.";
   char1.q2 = "What are the\nPoptropolis Games?";
   char1.a2 = "You don’t know? All the tribes of Poptropica\nsend a champion to compete in a series\nof sporting events. Win, and you’ll be a\nhero of your tribe for all time!";
   char1.q3 = "What happens if I lose?";
   char1.a3 = "Not much--just eternal shame and\ndishonor. So, are you ready?";
   char1.askFunction3 = function()
   {
      delete this.askFunction3;
      char.avatar.completeEvent("tribal_talkedToMC");
      setStarted();
      _root.takeClick._visible = true;
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char1.onPress();
         _root.takeClick._visible = false;
      };
   };
}
function setStarted()
{
   delete char1Checker.onEnterFrame;
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "I’m ready!";
   char1.a2 = "Splendid! Head to the\nColiseum to begin.";
   char1.q3 = "Not yet.";
   char1.a3 = "Hmph. Well, don’t dilly-dally.\nWe’ve got to get going!";
   char1.askFunction2 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction2 = function()
   {
      char1.clickClipTarget(char1Target);
      char1.reachedTargetFunction = function()
      {
         char1._visible = false;
         _root.takeClick._visible = false;
         char.clickClipTarget(rightExit);
         rightExit.onRelease = function()
         {
            char.clickClipTarget(this);
         };
      };
   };
   rightExit.onRelease = function()
   {
      _root.takeClick._visible = true;
      panChar = char1;
      char1._xscale = -char1.charScale;
      char._xscale = char.charScale;
      _root.manualSay(char1, "I'll meet you there.");
      char1.sayFunction = function()
      {
         char1.clickClipTarget(char1Target2);
         char1.reachedTargetFunction = function()
         {
            char.clickClipTarget(rightExit);
         };
      };
   };
}
function setEarthquake()
{
   createEmptyMovieClip("sceneShaker", getNextHighestDepth());
   sceneShaker.t = 0;
   sceneShaker.mag = 0;
   sceneShaker.wait = 0;
   sceneShaker.onEnterFrame = function()
   {
      if(pausedGame)
      {
         return;
      }
      this.wait++;
      if(this.wait > 155)
      {
         this.t += 0.02;
         this.mag = 6 * Math.sin(this.t);
         _x = this.mag * Math.sin(this.t * 15);
         _y = this.mag * Math.sin(this.t * 40);
         if(this.t > 3.141592653589793)
         {
            this.wait = -155;
            this.t = 0;
            _x = 0;
            _y = 0;
         }
      }
   };
}
function makeWave()
{
   gameWidth = 640;
   gameHeight = 480;
   camera = _root.camera;
   lastCameraX = camera._x;
   lastCameraY = camera._y;
   fog = _root.createEmptyMovieClip("ghostFog" + i, _root.gameMenuDepth + 300 + i);
   fog.waveSize = 550;
   fog.numWaves = Math.ceil(gameWidth / fog.waveSize) + 1;
   for(j = 0; j < fog.numWaves; j++)
   {
      fogWave = fog.createEmptyMovieClip("fogWave" + j, j);
      fogWave.loadMovie("scenes/islandTribal/assets/wave.swf");
      fogWave._x = fog.waveSize * j;
      fogWave._y = 500;
      fogWave._yscale = 100 - (i - 1) * 40;
   }
   fog.cacheAsBitmap = true;
   fog.vx = -10;
   fog.onEnterFrame = moveWave;
}
function moveWave()
{
   cameraDelX = camera._x - lastCameraX;
   cameraDelY = camera._y - lastCameraY;
   this._x += this.vx + cameraDelX;
   if(this._x < -fog.waveSize - 50)
   {
      this._x += fog.waveSize;
   }
   else if(this._x > 0)
   {
      this._x -= fog.waveSize;
   }
   this._y = Math.min(downLimit, baseGround) - gameHeight + camera._y;
   lastCameraX = camera._x;
   lastCameraY = camera._y;
}
baseGround = 1700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 640;
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
makeWave();
