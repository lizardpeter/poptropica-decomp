function init()
{
   if(char.avatar.checkItem(168) || char.avatar.checkEvent("myth_usedWater"))
   {
      starfish._visible = false;
      starfish.id = null;
   }
}
function init2()
{
   if(!char.avatar.checkEvent("myth_visitedMuseum"))
   {
      onEnterFrame = checkPos;
   }
}
function checkPos()
{
   if(char._x > 264)
   {
      delete onEnterFrame;
      step1();
   }
}
function step1()
{
   char.avatar.completeEvent("myth_visitedMuseum");
   _root.takeClick._visible = true;
   panChar = pan1;
   _root.manualSay(voice1, "Come, brothers, we must\ndefeat the Titans!");
   voice1.sayFunction = step2;
}
function step2()
{
   panChar = pan2;
   _root.manualSay(voice2, "Aaaaaaaaaaa\naaaaaaaaaah!");
   voice2.sayFunction = step3;
}
function step3()
{
   panChar = pan3;
   panChar = voice3;
   _root.manualSay(voice3, "I rule the Underworld!");
   voice3.sayFunction = step4;
}
function step4()
{
   panChar = pan4;
   _root.manualSay(voice4, "I rule the Seas!");
   voice4.sayFunction = step5;
}
function step5()
{
   panChar = pan5;
   _root.manualSay(voice5, "I rule the Heavens!\nAll must bow before me!");
   voice5.sayFunction = step6;
}
function step6()
{
   panChar = pan3;
   _root.manualSay(voice3, "I will never bow\nto you, brother.");
   voice3.sayFunction = step7;
}
function step7()
{
   panChar = pan4;
   _root.manualSay(voice4, "Nor I.");
   voice4.sayFunction = step8;
}
function step8()
{
   panChar = pan5;
   _root.manualSay(voice5, "Perhaps not now...\nbut one day.");
   voice5.sayFunction = step9;
}
function step9()
{
   panChar = char;
   _root.takeClick._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1060;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4420;
upLimit = 0;
downLimit = 1112;
roomName = "Olympus Museum";
roomNo = 270;
hasItems = false;
btnStart.onRollOver = _root.useArrow;
btnStart.onRelease = function()
{
   char.clickClipTarget(this);
};
btnStart.targetFunction = function()
{
   delete onEnterFrame;
   step1();
};
_root.makeBackground();
_root.loadSceneChars(0);
