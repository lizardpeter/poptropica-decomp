function init()
{
   if(char.avatar.checkEvent("rtv_wonIsland"))
   {
      setWon();
   }
   else if(char.avatar.checkEvent("rtv_lostIsland"))
   {
      setRejected();
   }
   else if(char.avatar.checkItem(151) || char.avatar.checkEvent("rtv_usedStamp"))
   {
      setGotStamp();
   }
   else
   {
      setStart();
   }
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "Finally! It took you guys\nforever to get here!";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      char1.interaction = "chat";
      char1.onPress();
      if(char.avatar.FunBrain_so.data.rtv_savedItemFrame)
      {
         char.avatar.itemFrame = char.avatar.FunBrain_so.data.rtv_savedItemFrame;
      }
      else
      {
         char.avatar.itemFrame = 1;
      }
      char.avatar.savePartsToSO();
      char.avatar.loadPart("item", char.avatar.itemFrame);
      char1.avatar.itemFrame = "papaPetes";
      char1.avatar.loadPart("item", "papaPetes");
   };
   char1.q1 = "Actually, I'm not\nreally the pizza guy...\nI just wanted to meet you!";
   char1.a1 = "Not another autograph seeker!\nI've been stuck in this motel\nfor three years trying to\nhide out from you people!";
   char1.q2 = "Can you tell me how\nto get on the show?";
   char1.a2 = "That's a bad idea...\ndo you really want to live\nthe nightmare I'm living?";
   char1.q3 = "I could really use\nthat grand prize.";
   char1.a3 = "Money and fame aren't all they're\ncracked up to be. But if you really\nwant to do this, use this stamp\nto mail in your application.";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char.avatar.getItem(151);
         _root.pickedItem = 151;
         _root.popup("getcard.swf");
         setGotStamp();
      };
   };
}
function setGotStamp()
{
   char1.interaction = "phrase";
   char1.talkyText = "Good luck kid.";
}
function setRejected()
{
   char1.interaction = "phrase";
   char1.talkyText = "Now you know what\nit's like to be me.";
}
function setWon()
{
   char1.interaction = "phrase";
   char1.talkyText = "Wow... you really did it!\nCan I have your autograph?";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16505690, 0, "casual", 2, "buckyLucas", 1, "buckyLucas", "buckyLucas", "buckyLucas", 1, 1, "buckyLucas", "buckyLucas");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 430;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Motel Room";
roomNo = 240;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(1);
