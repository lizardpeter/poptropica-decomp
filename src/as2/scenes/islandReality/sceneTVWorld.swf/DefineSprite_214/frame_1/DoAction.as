function init()
{
   setStart();
}
function init2()
{
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "Hello.";
   char1.a1 = "How about buying a giant-screen\nTV to watch tomorrow's premiere\nof Reality TV Island?";
   char1.q2 = "Sorry, I don't\nhave any money.";
   char1.a2 = "That's OK!\nNobody does around here!\nYou can buy it on credit!!!";
   char1.q3 = "Actually, that doesn't sound\nlike such a good idea.";
   char1.a3 = "Maybe you're right. I delivered\na TV to Bucky Lucas when he\nstayed at our motel, and he skipped\ntown without paying me back!";
   char2.interaction = "phrase";
   char2.talkyText = "I'm gonna order pizza tomorrow night.\nI heard Bucky Lucas loved pizza!";
   char3.interaction = "phrase";
   char3.talkyText = "Maybe there's something\nelse on. Try changing\nthe channel!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 4470824, "open", 15, "goat7", "tvSalesman", "bald", "tvSalesman", "SS", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(100, 100, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "random", undefined, "both");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   _root.nextFrame();
}
baseGround = 805;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "TV World";
roomNo = 240;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(3);
