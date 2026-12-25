function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setDoor();
   setCandyBalls();
}
function init2()
{
}
function setDoor()
{
   destinationNum = char.avatar.FunBrain_so.data.charlie_mazeDestination;
   if(!destinationNum)
   {
      destinationNum = 1;
   }
   doorArt.gotoAndStop(destinationNum);
   _root.convertToBitmap(doorArt, false);
   switch(destinationNum)
   {
      case 1:
         exit.desc = ["ChocolateRoom", 390, 1320];
         break;
      case 2:
         exit.desc = ["TVRoom", 2694, 812];
         break;
      case 3:
         exit.desc = ["InventingRoom", 206, 1387];
         break;
      case 4:
         exit.desc = ["NutRoom", 2530, 490];
         break;
      default:
         exit.desc = ["ChocolateRoom", 390, 1320];
   }
}
function setCandyBalls()
{
   candyBalls.candyBalls1.onEnterFrame = function()
   {
      this._rotation += 8;
   };
   candyBalls.candyBalls2.onEnterFrame = function()
   {
      this._rotation += 5;
   };
}
baseGround = 436;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Maze End";
roomNo = 721;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
