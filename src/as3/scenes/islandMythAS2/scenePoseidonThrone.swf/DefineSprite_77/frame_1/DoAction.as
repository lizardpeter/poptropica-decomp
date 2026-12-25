function init()
{
   char.setMask(charMask);
   if(char.avatar.checkItem(1012))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thanks to you, our\nworld is safe again.";
      char1.avatar.item._visible = false;
   }
   else if(char.avatar.checkItem(TRIDENT_NUM))
   {
      setStart();
      char1.avatar.item._visible = false;
   }
   else
   {
      setStart();
      setGetTrident();
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "You must be Poseidon.";
   char1.a1 = "I know why you have\ncome. My brother Zeus\nis mad with power.";
   char1.q2 = "Can you stop him?";
   char1.a2 = "I cannot leave the sea. But\nI will give you my trident.";
   char1.q3 = "Thanks! What do\nI do with it?";
   char1.a3 = "You will know when\nthe time comes.";
}
function setGetTrident()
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
      char1.avatar.item._visible = false;
      char.avatar.getItem(TRIDENT_NUM);
      _root.pickedItem = TRIDENT_NUM;
      _root.popup("getcard.swf");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 12119528, 2189176, "squint", "rat", "poseidon", 1, "poseidon", "bare", "poseidon", 1, "poseidon", "poseidon", "poseidon");
   char1._xscale = char1._yscale = char1.charScale = 170;
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Poseidon Throne";
roomNo = 284;
hasItems = false;
TRIDENT_NUM = 174;
_root.makeBackground();
_root.loadSceneChars(1);
