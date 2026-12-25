function init()
{
   if(char.avatar.checkItem(NOSERING_NUM))
   {
      setComplete();
      char1.avatar.head.facial.ring._visible = false;
   }
   else if(char.avatar.checkEvent("myth_completedLabyrinth"))
   {
      setWon();
      winning = true;
   }
   else
   {
      setStart();
   }
}
function init2()
{
   if(winning)
   {
      char1.onPress();
   }
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "";
   char1.q2 = "Who are you?";
   char1.a2 = "I am the Minotaur, and\nthis is my labyrinth.";
   char1.q3 = "Uh... can I please\nhave the ring\nin your nose?";
   char1.a3 = "I only grant favors to\nthose who can find the\nway through my labyrinth.";
   if(char._x > 650)
   {
      onEnterFrame = function()
      {
         if(char._x < 650)
         {
            delete onEnterFrame;
            char1.onPress();
         }
      };
   }
}
function setWon()
{
   char1.interaction = "chat";
   char1.q1 = "I completed the labyrinth!";
   char1.a1 = "I can't believe\nyou're still alive.";
   char1.q2 = "So... can I have\nthe ring now?";
   char1.a2 = "It is yours.";
   char1.q3 = "This ring is one of\nthe sacred items I\nneed to give to Zeus.";
   char1.a3 = "Zeus can't be\ntrusted. Be careful.";
   char1.askFunction2 = function()
   {
      _root.takeClick._visible = true;
      delete this.askFunction2;
   };
   char1.chatFunction2 = function()
   {
      _root.takeClick._visible = false;
      delete this.chatFunction2;
      char1.avatar.head.facial.ring._visible = false;
      _root.pickedItem = NOSERING_NUM;
      char.avatar.getItem(NOSERING_NUM);
      _root.popup("getcard.swf");
   };
}
function setComplete()
{
   char1.interaction = "phrase";
   char1.talkyText = "Mortals get on my\nnerves. Go away or\nI just may eat you.";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 8084542, 16777215, "squint", "prisoner3", "minotaur", "minotaur", "minotaur", "minotaur", 1, 1, "minotaur", "minotaur", "minotaur");
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 200;
   char1._xscale *= -1;
   char1.avatar.meanEyes();
   _root.nextFrame();
}
baseGround = 524;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Labyrinth Main Room";
roomNo = 274;
hasItems = false;
NOSERING_NUM = 163;
_root.makeBackground();
_root.loadSceneChars(1);
