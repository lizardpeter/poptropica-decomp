function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 10699556, 2, 76, "astroprincess", "boardwalk_sunglassesgirls", "SVfm", "SVrn01", "SVrn01", 1, "megaphone02", 1, "SVrn01");
   char1.avatar.nextFrame();
   char2.isMasked = true;
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 16639670, 16777215, "open", 254, "zeus", "lawyer", "wwpospector", "sponsorcityboy", "wwgambler", 1, 1, "labcoat", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   delete char2.onPress;
   delete char2.onRollOver;
   doCharTalk();
   if(!char.avatar.checkEvent("villain_usedRadio"))
   {
      scangraph._visible = false;
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      cnt = 0;
      panChar = char2;
      _root.manualSay(char2, "...won’t take more than a day.\nI’ll pay double your usual wages!");
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char1, "For the last time, doctor,\nwe’re already working night\nand day out here. I don’t\nhave any manpower to spare!");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            char2._visible = false;
            scangraph._visible = true;
            _root.manualSay(char1, "Sigh...");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               char.avatar.completeEvent("villain_usedRadio");
               _root.takeClick._visible = false;
               panChar = char;
               doCharChat();
            };
         };
      };
   }
   else if(!char.avatar.checkEvent("villain_foremanChat"))
   {
      char2._visible = false;
      doCharChat();
   }
   else
   {
      char2._visible = false;
      doCharTalk();
   }
}
function init2()
{
}
function doCharChat()
{
   char1.interaction = "chat";
   char1.q1 = "What’s going on?";
   char1.a1 = "It’s that Dr. Jupiter. He’s\nbegging me to send him workers\nfrom my rig again. The last ones\nwho went out never came back!";
   char1.q2 = "Can I help?";
   char1.a2 = "Maybe. Could you fly out there\nand take a look? Then report\nback with what you find.";
   char1.q3 = "You can count on me!";
   char1.a3 = "I’ll have our chopper give you\na lift. The pilot will meet you\noutside. Just promise me to be\ncareful, and come back right away.";
   char1.chatFunction3 = function()
   {
      _root.takeClick._visible = true;
      delete this.chatFunction3;
      delete this.sayFunction;
      char.avatar.completeEvent("villain_foremanChat");
      doCharTalk();
   };
}
function doCharTalk()
{
   char1.interaction = "phrase";
   char1.talkyText = "Promise me you’ll be careful.";
   _root.takeClick._visible = false;
}
baseGround = 460;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Oil Control Room";
roomNo = 689;
_root.makeBackground();
_root.loadSceneChars(2);
