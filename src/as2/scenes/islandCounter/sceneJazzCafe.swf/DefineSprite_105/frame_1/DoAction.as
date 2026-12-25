function init()
{
   if(char.avatar.checkItem(CARD_NUM))
   {
      setDefault();
   }
   else if(char.avatar.checkEvent("cf_showedScreenPrint"))
   {
      setChase();
   }
   else
   {
      setDefault();
   }
}
function setDefault()
{
   char2._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Welcome to the cafe.";
   interrogate = function()
   {
      char1.talkyText = "Sorry, can't help you.";
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char1.talkyText = "Welcome to the cafe.";
      };
      char1.onPress();
   };
}
function setChase()
{
   char1.interaction = "phrase";
   char1.talkyText = "There's a suspicious-looking\nguy near the stage.";
   char2.interaction = "statement";
   char.talkyText = "Thief!!! You framed me!";
   char2.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char.sayFunction = function()
   {
      char2.targetX = 2200;
      char2.targetHor = true;
      char2.maxSpeed = 24;
      _root.manualSay(char, "Stop! Thief!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char1.talkyText = "Quick! After him!";
         char.avatar.FunBrain_so.data.cf_chasingThief = true;
         frontDoor.onRelease = function()
         {
            _root.manualSay(char, "I should follow\nthe thief!");
         };
      };
   };
   interrogate = function()
   {
      char1.onPress();
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, null, 16506827, 16430648, "open", 11, 1, 1, "mime2", "Sears1", 8, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 440;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "All That Jazz Cafe";
roomNo = 212;
hasItems = false;
CARD_NUM = 139;
_root.makeBackground();
_root.loadSceneChars(2);
