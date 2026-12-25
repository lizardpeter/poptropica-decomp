function init()
{
   if(char.avatar.checkItem(KEY_NUM))
   {
      char2._visible = false;
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay2();
   }
   else
   {
      char2._visible = false;
   }
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Hello.";
   char1.a2 = "Welcome to Bobo's Clown Store,\nthe happiest place in town.";
   char1.q3 = "Can I please\nhave a balloon?";
   char1.a3 = "Sure, help yourself!\nHave a super happy day.";
}
function setDay2()
{
   char2.interaction = "chat";
   char2.q1 = "What's the matter?\nAnd, uh, why are you\nin the Clown Store?";
   char2.a1 = "The Scream was stolen and\nit's my fault! I'm here\ntrying to cheer myself up.";
   char2.q2 = "Did you see\nwhat happened?";
   char2.a2 = "No. I was so tired...\nSo I stepped out of the\nroom for one moment.";
   char2.q3 = "What time did you\nleave your post?";
   char2.a3 = "I don't remember.\nCheck my timecard.";
   char2.askFunction3 = function()
   {
      delete this.askFunction3;
      _root.takeClick._visible = true;
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         if(!char.avatar.checkItem(TIMECARD_NUM))
         {
            char.avatar.getItem(TIMECARD_NUM);
            _root.pickedItem = TIMECARD_NUM;
            _root.popup("getcard.swf");
         }
         _root.takeClick._visible = false;
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 16506822, 16430648, "open", 10, 1, 1, 43, 1, "girlSkirt4", 1, 1, "Sears2", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16572869, 14713904, "open", 14, "sideburns", 1, "lawyer", "securityGuard1", "securityGuard1", 1, 1, "securityGuard1", "securityGuard1");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 470;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Clown Store";
roomNo = 212;
hasItems = false;
var lastBalloon;
KEY_NUM = 136;
TIMECARD_NUM = 134;
for(i = 1; i <= 5; i++)
{
   this["b" + i].balloonFrame = i;
}
_root.makeBackground();
_root.loadSceneChars(2);
