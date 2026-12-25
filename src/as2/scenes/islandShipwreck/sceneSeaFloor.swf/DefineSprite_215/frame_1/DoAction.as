function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   setSub();
   setBrokenDoor();
   setExit();
}
function init2()
{
   if(char._x > 4600)
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(startTarget);
      startTarget.targetFunction = function()
      {
         _root.takeClick._visible = false;
         _root.manualSay(char, "I'll need to find a\nway into the ship to\nstop those oil leaks.");
      };
   }
}
function setSub()
{
   char._visible = false;
   sub.onEnterFrame = function()
   {
      this._x = char._x;
      this._y = char._y - 85;
      this._rotation += (-char.vSpeed + char.speed - this._rotation) / 4;
      if(Math.random() < 0.5)
      {
         sharedContent.makeBubble(this._x + 180, this._y - Math.random() * 50);
      }
   };
}
function setBrokenDoor()
{
   brokenDoor.onRollOver = _root.useArrow;
   brokenDoor.onRelease = function()
   {
      char.clickClipTarget(this);
      _root.manualSay(char, "The handle is broken. I'll\nneed to find another way in.");
   };
}
function setExit()
{
   exitPlatform.id = null;
   exitHit.onPress = function()
   {
      exitPlatform.id = "hit";
   };
}
baseGround = 2050;
gravity = 0.7;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = -300;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Shipwreck Sea Floor";
roomNo = 583;
diving = true;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackground();
_root.makeForeground();
fg.mc1_0._x += 1;
_root.loadSceneChars(0);
