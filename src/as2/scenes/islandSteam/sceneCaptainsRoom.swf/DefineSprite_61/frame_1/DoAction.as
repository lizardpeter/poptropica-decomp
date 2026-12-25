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
   if(char.avatar.checkItem(BRIDGEKEY_NUM))
   {
      bridgeKey._visible = false;
      bridgeKey.id = null;
   }
   if(char.avatar.checkItem(ARM_NUM))
   {
      arm._visible = false;
      arm.id = null;
   }
   setNote();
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
   sprocket.q2 = "Do you know\nwho lived here?";
   sprocket.a2 = "Captain Ziggs.";
   sprocket.q3 = "Can you show me\nCaptain Ziggs?";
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
function setNote()
{
   note.onRollOver = _root.useArrow;
   note.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   note.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.manualSay(char, "The note says,\n''Raised drawbridge to keep\nthose things at bay. -Ziggs''");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 10066329, "squint", "astroKing", 1, "steamCaptain", "steamCaptain", "steamCaptain", "steamCaptain", 1, 1, "steamCaptain", "steamCaptain");
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
baseGround = 560;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Captains Room";
roomNo = 329;
hasItems = false;
BRIDGEKEY_NUM = 207;
ARM_NUM = 208;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
