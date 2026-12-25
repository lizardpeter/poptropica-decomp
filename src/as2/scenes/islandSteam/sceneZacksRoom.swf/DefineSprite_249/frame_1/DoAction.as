function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket", getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   if(char.avatar.checkEvent("steam_pipesDone"))
   {
      winPipes();
   }
   else
   {
      setLadder();
   }
}
function init2()
{
}
function initSprocketTalk()
{
   char1.interaction = "costume";
   char1.isMasked = true;
   char1.swapDepths(getNextHighestDepth());
   sprocket.interaction = "chat";
   sprocket.q1 = "";
   sprocket.q2 = "Where are we?";
   sprocket.a2 = "Oh my! This is\nwhere Zack lived!";
   sprocket.q3 = "Can you show\nme Zack again?";
   sprocket.a3 = "Ok.";
   sprocket.chatFunction3 = function()
   {
      sprocket.hologramCharacter(char1, char.dir);
      sprocket.onRelease = function()
      {
         delete this.onRelease;
         sprocket.stopHologram(char1);
      };
   };
   if(char._y > 1400)
   {
      char._xscale = -char.charScale;
      _root.takeClick._visible = true;
      wait = 0;
      onEnterFrame = function()
      {
         if(_root.sceneIsVisible)
         {
            wait++;
            if(wait > 30)
            {
               delete onEnterFrame;
               sprocket.onPress();
               _root.takeClick._visible = false;
            }
         }
      };
   }
}
function setLadder()
{
   switchLadderPlatforms(null);
   pipesHit.onRollOver = _root.useArrow;
   pipesHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pipesHit.targetFunction = function()
   {
      _root.hideSay(char);
      _root.popup("SteamWorks/SteamPipes.swf", true, true);
   };
}
function winPipes()
{
   delete pipesHit.onRollOver;
   delete pipesHit.onRelease;
   easeClip(ladder, ladder._x, 1130, 0.05);
   ladder.easeCompleteFunction = function()
   {
      switchLadderPlatforms("hit");
   };
   bgVector.nextFrame();
   _root.makeBackground();
   char.avatar.completeEvent("steam_pipesDone");
   _root.popupClose.btnClose.onRelease();
}
function losePipes()
{
   _root.manualSay(char, "I'll need to work\nfaster to create a\npathway for the steam.");
   _root.popupClose.btnClose.onRelease();
}
function switchLadderPlatforms(idValue)
{
   for(i = 1; i <= 4; i++)
   {
      ladderHit = this["ladderHit" + i];
      ladderHit.id = idValue;
      if(char.currentHit == ladderHit)
      {
         char.currentHit = null;
         char.ground = baseGround;
      }
   }
}
function easeClip(clip, goalX, goalY, velocity) /*: 6 2 4 3 5 */
{
   clip.t = 0;
   clip.dx = goalX - clip._x;
   clip.dy = goalY - clip._y;
   clip.bx = clip._x + clip.dx / 2;
   clip.by = clip._y + clip.dy / 2;
   clip.v = velocity;
   clip.onEnterFrame = function()
   {
      this.t += this.v;
      if(this.t >= 3.141592653589793)
      {
         this.t = 3.141592653589793;
         delete this.onEnterFrame;
         this.easeCompleteFunction();
      }
      this._y = this.by + -0.5 * this.dy * Math.cos(this.t);
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15162414, "open", "steamZach", "freckles", 1, "steamZach1", "steamZach", "steamCaptain", 1, 1, 1, "steamZach");
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
baseGround = 1560;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Zacks Room";
roomNo = 336;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
