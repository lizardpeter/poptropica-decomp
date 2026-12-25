function setDelay(amount)
{
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > amount)
      {
         delete onEnterFrame;
         nextFunction();
      }
   };
}
function makeGretchen()
{
   screen.npc.avatar.createSpecificParts(0, "undefined", 16506827, 13792656, "casual", "gretchen", "gretchen", "gretchen", "Gretchen", "gretchen", 1, 1, 1, 1, 1);
   screen.npc.avatar.meanEyes();
   screen.npc.avatar.setParts();
}
function makeMews()
{
   screen.npc.avatar.createSpecificParts(1, "undefined", 16506827, 13421772, "casual", "shadyCop", "haroldMews", "haroldMews", 1, "haroldMews", "haroldMews", 1, 1, 1, 1);
   screen.npc.avatar.setParts();
}
function stage1()
{
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   _root.manualSay(char, "Mr. Mews, I've spotted the Bigfoot!\nIt's gone into a cave!");
   char.sayFunction = function()
   {
      screen.screenFlash.play();
      makeGretchen();
      nextFunction = stage2;
      setDelay(30);
   };
}
function stage2()
{
   _root.manualSay(screen.npc, "Thanks for the info! It's a good thing\nI bugged your helicopter's comm system.\nNow I can capture Bigfoot myself!");
   screen.npc.sayFunction = function()
   {
      screen.screenFlash.play();
      makeMews();
      nextFunction = stage3;
      setDelay(30);
   };
}
function stage3()
{
   _root.manualSay(screen.npc, "Gretchen, why are you doing this?\nCan't you be satisfied with my\nmillion dollar reward?");
   screen.npc.sayFunction = function()
   {
      screen.screenFlash.play();
      makeGretchen();
      nextFunction = stage4;
      setDelay(30);
   };
}
function stage4()
{
   _root.manualSay(screen.npc, "Ha! I don't need your measly million.\nI'll make hundreds of millions when I\ncharge people all over the world for\na glimpse of the flea-bitten beast!");
   screen.npc.sayFunction = function()
   {
      screen.screenFlash.play();
      makeMews();
      nextFunction = stage5;
      setDelay(30);
   };
}
function stage5()
{
   _root.manualSay(screen.npc, "My friend, please stop\nGretchen before she gets\naway with Bigfoot!");
   screen.npc.sayFunction = function()
   {
      screen.screenFlash.play();
      screen.npc._visible = false;
      nextFunction = closePopup;
      setDelay(30);
   };
}
function closePopup()
{
   _root.camera.scene.finishComm();
   _root.popupBack.btnClose.onRelease();
}
screen.npc.coordinates.x = 0;
screen.npc.coordinates.y = 0;
screen.npc.localToGlobal(screen.npc.coordinates);
screen.npc.coordinates.x -= 30;
screen.npc.talkHeight = 200;
screen.screenFlash.play();
nextFunction = stage1;
setDelay(30);
