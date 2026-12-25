function init()
{
   setClicks();
   if(char.avatar.checkItem(CARD_NUM))
   {
      setFinal();
   }
   else if(char.avatar.checkItem(SCREENPRINT_NUM))
   {
      setScreenPrintDialogue();
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setVideo();
   }
   else
   {
      setDay1();
   }
}
function setClicks()
{
   monitor.onRollOver = _root.useArrow;
   monitor.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   monitor.targetFunction = function()
   {
      _root.manualSay(char, "This must be the main video feed\nfrom the surveillance cameras.");
   };
}
function setDay1()
{
   char2._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Hi. You must be\nthe new employee.";
}
function setVideo()
{
   char1.interaction = "phrase";
   char1.talkyText = "The other security guard\nmight know something. If\nonly we knew where he went!";
   char2.interaction = "phrase";
   char2.talkyText = "We need to check the security\nfootage. Try to find out what\ntime the painting was stolen.";
   monitor.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "I think I'll check\nthe security footage\nfrom last night.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.popup("counter/monitor.swf", true);
      };
   };
   if(char.avatar.checkItem(TIMECARD_NUM))
   {
      char1.talkyText = "That timecard should\ntell you when the\nguard was out.";
   }
}
function completeScreenPrint()
{
   char.avatar.getItem(SCREENPRINT_NUM);
   _root.pickedItem = SCREENPRINT_NUM;
   _root.popup("getcard.swf");
   getFunction = function()
   {
      delete getFunction;
      setScreenPrintDialogue();
      _root.takeClick._visible = true;
      _root.manualSay(char, "I should show this screen\nprint to the investigator.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char2.onPress();
      };
   };
}
function interrogate()
{
   if(char2._visible)
   {
      char2.onPress();
   }
}
function setScreenPrintDialogue()
{
   monitor._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "You might want to show\nthat screen print\nto the investigator.";
   char2.interaction = "chat";
   char2.q1 = "Do you recognize this man?";
   char2.a1 = "Never seen him.";
   char2.q2 = "Do you know where\nto find him?";
   char2.a2 = "No idea.";
   char2.q3 = "What should I do?";
   char2.a3 = "Perhaps if you show\nthat picture to the\npeople in town...";
}
function setFinal()
{
   monitor._visible = false;
   timecards._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Keep up the good work.";
   char2._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 13739369, 2693912, "squint", 19, 1, 1, "Sears1", "securityGuard1", "securityGuard1", 1, 1, "securityGuard1", "securityGuard1");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16506823, 0, "squint", "blackWidow", "blackWidow1", 1, "blackWidow1", "blackWidow1", "SS", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 415;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Security Office";
roomNo = 211;
hasItems = false;
TIMECARD_NUM = 134;
SCREENPRINT_NUM = 135;
CARD_NUM = 139;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
