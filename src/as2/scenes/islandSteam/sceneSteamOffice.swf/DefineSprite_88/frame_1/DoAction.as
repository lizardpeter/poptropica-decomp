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
   setPhoto();
   setNote();
}
function init2()
{
}
function initSprocketTalk()
{
   sprocketTalks = true;
   char1.interaction = "costume";
   char1.isMasked = true;
   char1.swapDepths(getNextHighestDepth());
   sprocket.interaction = "chat";
   sprocket.q1 = "";
   sprocket.q2 = "What is this place?";
   sprocket.a2 = "It's Mayor Crumb's office.";
   sprocket.q3 = "Can you show me\nMayor Crumb?";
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
   onEnterFrame = function()
   {
      if(char._x > 500)
      {
         delete onEnterFrame;
         sprocket.onPress();
      }
   };
}
function setPhoto()
{
   photo.onRollOver = _root.useArrow;
   photo.onRelease = function()
   {
      _root.manualSay(char, "One of those two\nmust be Mayor Crumb.");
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
      _root.manualSay(char, "The letter reads,\n''The Captain's courage has bought\nus some time. He said to remember\nthis number: 0516''");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 13806194, 4470824, "squint", 19, "bangs4", 1, "steamMayor", "steamMayor", "steamMayor", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
baseGround = 726;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mayors Office";
roomNo = 322;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(1);
