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
   if(char.avatar.checkItem(ACCESSKEY_NUM))
   {
      startAlarm();
   }
   else
   {
      setKey();
   }
}
function init2()
{
}
function startAlarm()
{
   alarm._visible = true;
   eye._visible = true;
   alarm.t = 0;
   alarm.onEnterFrame = function()
   {
      this.t += 0.2;
      this._alpha = 100 * Math.sin(this.t);
   };
   accessKey._visible = false;
   accessKeyHit.onRollOver = _root.useArrow;
   accessKeyHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   accessKeyHit.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.takeClick._visible = true;
      _root.manualSay(char, "Uh... maybe I should\nreturn the key.");
      char.sayFunction = function()
      {
         char.avatar.deleteItem(ACCESSKEY_NUM);
         setKey();
         _root.takeClick._visible = false;
      };
   };
}
function hideKey()
{
   accessKey._visible = false;
   accessKeyHit._visible = false;
}
function setKey()
{
   accessKey._visible = true;
   alarm._visible = false;
   eye._visible = false;
   accessKeyHit.onRollOver = _root.useArrow;
   accessKeyHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   accessKeyHit.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.takeClick._visible = true;
      _root.manualSay(char, "I don't think he'll\nmiss this key.");
      char.sayFunction = function()
      {
         accessKey._visible = false;
         char.avatar.getItem(ACCESSKEY_NUM);
         _root.pickedItem = ACCESSKEY_NUM;
         _root.popup("getcard.swf");
      };
      getFunction = function()
      {
         delete getFunction;
         startAlarm();
         _root.manualSay(char, "Uh oh. Looks like I set\noff some kind of alarm!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 444;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Maintenance Closet";
roomNo = 333;
hasItems = false;
ACCESSKEY_NUM = 210;
_root.makeBackground();
_root.loadSceneChars(0);
