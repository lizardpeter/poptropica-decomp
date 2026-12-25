function init()
{
   textCut.swapDepths(getNextHighestDepth());
   if(char.avatar.checkItem(KEY_NUM))
   {
      setDay1();
   }
   else if(char.avatar.checkItem(TIMECARD_NUM))
   {
      setDay1();
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay2();
   }
   else if(char.avatar.checkEvent("cf_turnedNight"))
   {
      setInterrogation();
   }
   else
   {
      setDay1();
   }
}
function setDay1()
{
   fg._visible = false;
   char2._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Can I help you?";
   char1.sayFunction = function()
   {
      _root.manualSay(char, "Uh, no. I\ndon't think so.");
   };
}
function setInterrogation()
{
   char1._visible = false;
   textCut._visible = true;
   init2 = function()
   {
      _root.takeClick._visible = true;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 90)
         {
            textCut._alpha -= 1;
            if(textCut._alpha <= 0)
            {
               textCut._visible = false;
               delete onEnterFrame;
               _root.manualSay(char2, "Time to come out.\nI've unlocked the door.");
               char2.sayFunction = function()
               {
                  char2.sayFunction = function()
                  {
                     delete this.sayFunction;
                     setChat();
                     _root.takeClick._visible = false;
                     _root.popup("counter/polygraph.swf", true, false, true);
                  };
                  fg._visible = false;
                  char2.onPress();
               };
            }
         }
      };
      char2.interaction = "phrase";
      char2.talkyText = "Hope you had a good sleep,\nbecause now you're going to\nanswer some questions for us.";
   };
}
function completeInterrogation()
{
   char.avatar.completeEvent("cf_turnedDay");
   _root.manualSay(char2, "I'm glad you passed\nthe lie detector.\nI knew you were innocent.");
}
function setChat()
{
   char2.interaction = "chat";
   char2.q1 = "You did!? How\ndid you know?";
   char2.a1 = "Because the painting was stolen\nlast night-after we arrested you!";
   char2.q2 = "Someone asked me to\nprotect the painting.\nMaybe I was set up!";
   char2.a2 = "What? By who?";
   char2.q3 = "I don't know.\nA strange man.";
   char2.a3 = "We need to check the security\nfootage. Meet me at the\nMuseum Security Office.";
   char2.sayFunction = function()
   {
      char2.onPress();
   };
   char2.chatFunction3 = function()
   {
      delete this.sayFunction;
      setDay2();
   };
}
function setDay2()
{
   fg._visible = false;
   char1._visible = false;
   char2.interaction = "phrase";
   char2.talkyText = "We need to check the security\nfootage. Meet me at the\nMuseum Security Office.";
   char2.sayFunction = function()
   {
      _root.manualSay(char, "Sure!");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16506827, 4796957, "open", "rat", "mustache2", "frenchPol1", 44, "frenchPol1", "frenchPol1", 1, 1, 1, "securityGuard1");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16506823, 0, "squint", "blackWidow", "blackWidow1", 1, "blackWidow1", "blackWidow1", "SS", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 416;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Police Station";
roomNo = 212;
hasItems = false;
textCut._visible = false;
KEY_NUM = 136;
TIMECARD_NUM = 134;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
