function init()
{
   if(char.avatar.checkItem(1012))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thank you, young hero.\nYou have restored the\nbalance of power.";
      char1.avatar.hair.active_obj._visible = false;
   }
   else if(char.avatar.checkItem(CROWN_NUM))
   {
      setStart();
      char1.avatar.hair.active_obj._visible = false;
   }
   else
   {
      setStart();
      setGetCrown();
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "You must be Hades.";
   char1.a1 = "I know why you have come.\nMy brother Zeus is very dangerous.";
   char1.q2 = "Can you stop him?";
   char1.a2 = "I can't leave the Underworld.\nBut I will give you my crown.";
   char1.q3 = "Thanks! What do\nI do with it?";
   char1.a3 = "You will know when\nthe time comes.";
}
function setGetCrown()
{
   char1.askFunction2 = function()
   {
      delete this.askFunction2;
      _root.takeClick._visible = true;
   };
   char1.chatFunction2 = function()
   {
      delete this.chatFunction2;
      _root.takeClick._visible = false;
      char1.avatar.hair.active_obj._visible = false;
      char.avatar.getItem(CROWN_NUM);
      _root.pickedItem = CROWN_NUM;
      _root.popup("getcard.swf");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16777215, 0, "squint", "hades", "hades", 1, "hades", "hades", "hades", "hades", "hades", 1, "hades");
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 170;
   _root.nextFrame();
}
baseGround = 514;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hades Throne";
roomNo = 280;
hasItems = false;
CROWN_NUM = 173;
_root.makeBackground();
_root.loadSceneChars(1);
