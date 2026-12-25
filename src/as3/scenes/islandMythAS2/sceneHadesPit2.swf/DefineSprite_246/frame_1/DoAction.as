function init()
{
   setCharon();
}
function init2()
{
}
function setCharon()
{
   char1.interaction = "chat";
   char1.q1 = "Who are you?";
   char1.a1 = "I am Charon,\nferryman of the underworld.";
   char1.q2 = "Can I cross\nthis, uh, river?";
   char1.a2 = "I will ferry you across\nthe divide, but it is\na dangerous journey.";
   char1.q3 = "I'm ready. Let's go.";
   char1.a3 = "As you wish...";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      char.loadScene("Styx", 259, 360);
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16777215, 13421772, "squint", "prisoner4", "charon", 1, "charon", "charon", "charon", 1, "charon", 1, "charon");
   char1.avatar.nextFrame();
   char1.checkHits = true;
   char1.ground = baseGround;
   _root.nextFrame();
}
baseGround = 1600;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hades Pit 2";
roomNo = 278;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(1);
