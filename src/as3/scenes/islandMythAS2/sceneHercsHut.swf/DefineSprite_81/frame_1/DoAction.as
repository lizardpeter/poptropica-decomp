function init()
{
   setGirls();
   if(char.avatar.checkEvent("myth_openedGate"))
   {
      char1._visible = false;
   }
   else if(char.avatar.checkEvent("myth_gotHercules"))
   {
      setHerc4();
   }
   else if(char.avatar.checkEvent("myth_lostItems"))
   {
      setHerc3();
   }
   else if(char.avatar.checkEvent("myth_talkedToAthena"))
   {
      setHerc2();
   }
   else
   {
      setHerc1();
   }
}
function init2()
{
}
function setHerc1()
{
   char1.interaction = "phrase";
   char1.talkyText = "Autographed Photos\nOnly 10 Drachmas!";
   char1.sayFunction = function()
   {
      _root.manualSay(char, "No thanks.");
   };
}
function setHerc2()
{
   char1.interaction = "chat";
   char1.q1 = "Excuse me.";
   char1.a1 = "Do you want an autograph?";
   char1.q2 = "Your sister Athena\nsaid you could help me.";
   char1.a2 = "Sure. I'll cut you a\ndeal. Only nine drachmas\nfor an autograph.";
   char1.q3 = "I don't need an autograph.\nI need your help. I'm on\na mission from Zeus.";
   char1.a3 = "Sorry, kid. I need a\nbetter reason than that\nto leave this comfy spot.";
}
function setHerc3()
{
   char1.interaction = "chat";
   char1.q1 = "Please help me!";
   char1.a1 = "You again?";
   char1.q2 = "You have to help me.\nYour father wants to\nrule all of Poptropica.";
   char1.a2 = "Tempting. But I really\ndon't feel like\nwalking right now.";
   if(char.avatar.checkItem(MIRROR_NUM))
   {
      char1.q3 = "You don't have to. Aphrodite\ngave me a mirror. We can\nteleport where we need to go.";
      char1.a3 = "Hmm. Autograph sales\nhave been slow lately.\nLet's do it!";
      char1.askFunction3 = function()
      {
         _root.takeClick._visible = true;
      };
      char1.chatFunction3 = function()
      {
         _root.takeClick._visible = false;
         char.avatar.FunBrain_so.data.transportingHercules = true;
         char.avatar.completeEvent("myth_gotHercules");
         _root.popup("Myth/mirror.swf", true);
      };
   }
   else
   {
      char1.q3 = "If I can find a\nway to transport us,\nwill you come?";
      char1.a3 = "Sure, whatever.";
   }
}
function setHerc4()
{
   char1.interaction = "phrase";
   char1.talkyText = "Where to next?";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char.avatar.FunBrain_so.data.transportingHercules = true;
   };
   char1.sayFunction = function()
   {
      char.avatar.FunBrain_so.data.transportingHercules = true;
      _root.takeClick._visible = false;
      _root.popup("Myth/mirror.swf", true);
   };
}
function setGirls()
{
   char2.interaction = "phrase";
   char2.talkyText = "OMZ! Did you hear?\nZeus is like, soooo\njealous of his brothers.";
   char2.sayFunction = function()
   {
      _root.manualSay(char3, "LOL! That's probably\nbecause Poseidon has\na better beard!");
   };
   char3.interaction = "phrase";
   char3.talkyText = "The pomegranate punch\nis to die for!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 15121533, 4470824, "squint", "hercules", "hercules", 1, "hercules", "bare", 1, 1, 1, "hercules", "hercules");
   char1.avatar.nextFrame();
   char1.charScale = char1._xscale = char1._yscale = 130;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 15121533, 4470824, "squint", "mythTeen1", "mythTeen1", 1, "mythTeen1", "mythTeen1", "mythTeen1", "mythTeen1", 1, 1, "mythTeen1");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 16441545, 15764267, "squint", "mythTeen2", "mythTeen2", 1, "mythTeen2", "mythTeen2", "mythTeen2", "mythTeen2", 1, 1, "mythTeen2");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   _root.nextFrame();
}
baseGround = 480;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2138;
upLimit = 0;
downLimit = 535;
roomName = "Hercs Hut";
roomNo = 270;
hasItems = false;
WATER_NUM = 168;
MIRROR_NUM = 172;
_root.makeBackground();
_root.loadSceneChars(3);
