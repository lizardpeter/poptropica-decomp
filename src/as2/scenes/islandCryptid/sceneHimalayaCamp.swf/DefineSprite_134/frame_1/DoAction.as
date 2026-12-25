function init()
{
   if(char.avatar.checkEvent("cryptid_hiredSherpa") == false)
   {
      char1.interaction = "chat";
      char1.q1 = "";
      char1.q2 = "Who are you?";
      char1.a2 = "I'm a mountain guide.";
      char1.q3 = "Can you guide me to\nthe top of the mountain?";
      char1.a3 = "Of course. I'm a Sherpa.\nThat's what we do!";
      char1.askFunction3 = function()
      {
         _root.takeClick._visible = true;
      };
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.loadScene("HimalayaClimb");
         };
         _root.manualSay(char1, "Let's get going.");
         char.avatar.completeEvent("cryptid_hiredSherpa");
      };
      ropeExit.angle = 90;
      ropeExit.scale = 100;
      ropeExit.labelText = "GO UP";
      ropeExit.onRelease = function()
      {
         _root.manualSay(char, "I can't climb the mountain\nwithout a guide.");
      };
   }
   else if(char.avatar.checkEvent("cryptid_didClimb") == false)
   {
      char1._x = 970;
      char1._y = 300;
      char1.interaction = "phrase";
      char1.talkyText = "When you're ready to go\nI'll follow you up.";
      ropeExit.desc = ["HimalayaClimb", 2640, 1880];
      ropeExit.angle = 90;
      ropeExit.scale = 100;
      ropeExit.labelText = "GO UP";
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "It was good climbing with you.";
      ropeExit.desc = ["HimalayaTemple", 207, 2400];
      ropeExit.angle = 90;
      ropeExit.scale = 100;
      ropeExit.labelText = "GO UP";
   }
}
function init2()
{
   char2.interaction = "chat";
   char2.q1 = "";
   char2.q2 = "Who are you?";
   char2.a2 = "I used to be a guide on these mountains.";
   char2.q3 = "Can you guide me to\nthe top of the mountain?";
   char2.a3 = "Sorry, my climbing days are over.";
   char3.interaction = "chat";
   char3.q1 = "";
   char3.q2 = "Who are you?";
   char3.a2 = "I'm the camp cook.";
   char3.q3 = "Can you guide me to\nthe top of the mountain?";
   char3.a3 = "Can't you see I'm cooking dinner?";
   char4.interaction = "chat";
   char4.q1 = "";
   char4.q2 = "Are you looking for evidence\nfor Harold Mews?";
   char4.a2 = "Yes, I'm trying to get to the top of\nthat mountain. There is proof of the Yeti's\nexistence in the monastery there.";
   char4.q3 = "Can't you just climb up?";
   char4.a3 = "My guide told me I was\nslowing him down. I'll rest here\nand try for the summit tomorrow.";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 1, null, 13806194, 0, 1, "youngSherpa", "youngSherpa", "youngSherpa", "bartenderPub", "youngSherpa", "sponsorCityBoy", "youngSherpa", "youngSherpa", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 200, 0, 0, "specific", 1, null, 13806194, 0, 1, "oldSherpa", "oldSherpa", "oldSherpa", 1, "oldSherpa", "oldSherpa", 1, "sponsor_KarateKid", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 200, 0, 0, "specific", 1, null, 13806194, "0x0x0", "squint", "fisherman2", "sponsor_MrHan", 1, "CampCook", "sponsorNannyMcPhee", "sponsorTSBRjess", 1, "fryingPan", "sponsorMargo", 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 15382937, 10853239, "casual", "sponsor_KK_Bully03", "scuffMarks", "balloonPilate02", 1, "balloonPilot02", "balloonPilot02", 1, 1, 1, "balloonPilate02");
   char4.avatar.nextFrame();
   helicopter.loadMovie("scenes/islandCryptid/assets/helicopter.swf");
}
baseGround = 2370;
gravity = 1.5;
leftLimit = 0;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = 0;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Himalaya Base Camp";
roomNo = 369;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
