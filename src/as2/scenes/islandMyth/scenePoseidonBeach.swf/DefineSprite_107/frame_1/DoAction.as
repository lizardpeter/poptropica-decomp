function init()
{
   char.setMask(charMask);
   setGirls();
   if(char.avatar.checkItem(164))
   {
      setTriton2();
   }
   else
   {
      setTriton();
   }
   setAphrodite();
   if(char.avatar.checkItem(MIRROR_NUM))
   {
      completeAphrodite();
   }
}
function init2()
{
}
function setGirls()
{
   char2.interaction = "phrase";
   char3.interaction = "phrase";
   char2.talkyText = "It's a great day\nto soak up the sun!";
   char3.talkyText = "I heard that Zeus wants\nto rule the seas, too.";
   char3.sayFunction = function()
   {
      _root.manualSay(char2, "LOL! Poseidon would\nnever let that happen!");
   };
}
function setTriton()
{
   char1.interaction = "chat";
   char1.q1 = "You must be\nthe lifeguard.";
   char1.a1 = "Stay away from that\nunderwater cave, dude!";
   char1.q2 = "Underwater cave?";
   char1.a2 = "A totally gnarly\nmonster lives there.";
   char1.q3 = "Thanks for the advice.";
   char1.a3 = "No prob. I'm Triton.\nMy old man is the\nking of this place.";
}
function setTriton2()
{
   char1.interaction = "phrase";
   char1.talkyText = "Hey, dude, sweet waves today.";
}
function setAphrodite()
{
   char4.interaction = "chat";
   char4.q1 = "Hello.";
   char4.a1 = "Are you the mortal who\nmy smarty-pants sister\nAthena is helping?";
   char4.q2 = "Yup. That's me";
   char4.a2 = "Hmph. Well, I can\nhelp mortals too.";
   char4.q3 = "I can use all the\nhelp I can get.";
   char4.a3 = "Since Athena thinks you're\nso smart, pass this test and\nI will give you a useful gift.";
   char4.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char4.chatFunction3 = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Myth/hangman.swf", true);
   };
}
function doGameWin()
{
   _root.popupBack.btnClose.onRelease();
   getMirror();
}
function doGameLose()
{
   _root.popupBack.btnClose.onRelease();
   _root.manualSay(char4, "Looks like you're not\nso smart after all.");
}
function getMirror()
{
   _root.takeClick._visible = true;
   _root.manualSay(char4, "Wow, I'm impressed.\nHere's your gift...");
   char4.sayFunction = function()
   {
      _root.manualSay(char4, "This mirror can take\nyou to the realms\nof the major gods.");
      char4.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.getItem(MIRROR_NUM);
         _root.pickedItem = MIRROR_NUM;
         _root.popup("getcard.swf");
         _root.takeClick._visible = false;
         completeAphrodite();
      };
   };
}
function completeAphrodite()
{
   char4.avatar.itemFrame = 1;
   char4.avatar.loadPart("item", 1);
   char4.interaction = "phrase";
   char4.talkyText = "I bet Athena didn't\ngive you anything as\nawesome as that!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 12119528, 2189176, "squint", "teethGrin1", "sponsorTinkerbell", "triton", "realityTeen", "bare", "triton", 1, "triton", "triton", "triton");
   char1._xscale = char1._yscale = char1.charScale = 130;
   char1._xscale *= -1;
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 16362007, "squint", "mythBeach1", "sponsorCWMB2", "mythBeach1", "mythBeach1", "mythBeach1", "mythBeach1", 1, 1, 1, "mythBeach1");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 15121533, 4470824, "squint", "mythBeach2", "bangs4", "mythBeach2", "mythBeach2", "mythBeach2", "mythBeach2", 1, 1, 1, "mythBeach2");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 16634148, "squint", "aphrodite", "aphrodite", 1, "aphrodite", "aphrodite", "aphrodite", "aphrodite", "aphroMirror", "aphrodite", "aphrodite");
   char4._xscale = char4._yscale = char4.charScale = 130;
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Poseidon Beach";
roomNo = 281;
hasItems = false;
MIRROR_NUM = 172;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(4);
