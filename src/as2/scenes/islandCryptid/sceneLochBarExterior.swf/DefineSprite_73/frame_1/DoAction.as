function init()
{
   setSign();
}
function init2()
{
}
function setSign()
{
   sign.onRollOver = _root.useArrow;
   sign.onRelease = function()
   {
      _root.manualSay(char, "The first dish pleaseth all?");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(500, 500, 0, 0, "specific", 1, "undefined", 16506827, 16724736, "casual", 15, "scottishMan", "scottishMan", 9, "scottishMan", "scottishMan", 1, 1, "scottishMan", 1);
   char1.interaction = "none";
   char1.targetFunction = generateSaying;
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function generateSaying()
{
   switch(Math.floor(Math.random() * 3) + 1)
   {
      case 1:
         _root.manualSay(char1, "He was a bold man\nwho first ate a Haggis.");
         break;
      case 2:
         _root.manualSay(char1, "After dinner sit a while,\nafter supper walk a mile.");
         break;
      case 3:
         _root.manualSay(char1, "Learn young, learn fair;\nlearn old, learn more.");
         break;
   }
}
baseGround = 1205;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Loch Bar Exterior";
roomNo = 368;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
