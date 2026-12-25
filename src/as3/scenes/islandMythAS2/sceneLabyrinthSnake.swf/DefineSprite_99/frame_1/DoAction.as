function init()
{
   if(char.avatar.checkEvent("myth_completedLabyrinth"))
   {
      wall._visible = false;
      wallHit.id = null;
   }
   else
   {
      setSnakes();
   }
   overlay.onEnterFrame = function()
   {
      this._x = panChar._x;
      this._y = panChar._y - 50;
   };
}
function init2()
{
}
function setSnakes()
{
   wall.setMask(wallMask);
   snakeHit.onRollOver = _root.useArrow;
   snakeHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   snakeHit.targetFunction = function()
   {
      _root.popup("Myth/snakes.swf", true, true);
   };
}
function openWall()
{
   char.avatar.completeEvent("myth_completedLabyrinth");
   _root.popupClose.btnClose.onRelease();
   _root.takeClick._visible = true;
   panChar = wallPan;
   delete snakeHit.onRollOver;
   delete snakeHit.onRelease;
   bx = _x;
   wall.onEnterFrame = function()
   {
      wallHit._y -= 4;
      this._y -= 4;
      _x = bx + Math.random() * 2 - 1;
      if(this._y <= -178)
      {
         delete this.onEnterFrame;
         _x = bx;
         panChar = char;
         _root.takeClick._visible = false;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 574;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Labyrinth Snake Room";
roomNo = 275;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(0);
