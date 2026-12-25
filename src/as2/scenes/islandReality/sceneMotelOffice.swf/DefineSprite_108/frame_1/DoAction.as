function init()
{
   setClicks();
   setStart();
}
function init2()
{
}
function setClicks()
{
   news.onRollOver = phone.onRollOver = _root.useArrow;
   news.onRelease = phone.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   news.targetFunction = function()
   {
      _root.popup("Reality/newspaper.swf", true);
   };
   phone.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("Reality/phone.swf", true);
   };
   if(!char.avatar.checkItem(PEN_NUM))
   {
      pens.onRollOver = _root.useArrow;
      pens.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      pens.targetFunction = function()
      {
         _root.pickedItem = PEN_NUM;
         char.avatar.getItem(PEN_NUM);
         _root.popup("getcard.swf");
         this._visible = false;
      };
   }
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "You want a room?";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      char1.interaction = "chat";
      char1.onPress();
   };
   char1.q1 = "";
   char1.q2 = "No, just passing through.";
   char1.a2 = "You're not one of those Bucky Lucas\nmemorabilia seekers, are you? His\nstuff's already been picked over.";
   char1.q3 = "Nope, not interested.";
   char1.a3 = "I started charging people\na thousand dollars a night\nafter Bucky Lucas stayed here.\nI haven't had any takers.";
}
function validCall()
{
   if(char.avatar.checkEvent("rtv_orderedPizza"))
   {
      _root.manualSay(char, "I already made an order.\nNo point in calling again.");
   }
   else
   {
      _root.takeClick._visible = true;
      char2.interaction = "phrase";
      char2.talkyText = "Papa Pete's Pizza.\nWhat's your order?";
      char2.q1 = "The motel office.";
      char2.a1 = "No way, you stiffed me\non a tip last week!!!";
      char2.q2 = "Motel room 4B";
      char2.a2 = "OK, we'll send a\ndriver right over.";
      char2.q3 = "Motel room 6B";
      char2.a3 = "Nobody's been in\nthat room for years!";
      char2.onPress();
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char, "Um... small plain pizza.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char2, "Where do you want\nthat delivered?");
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               char2.interaction = "chat";
               char2.onPress();
               _root.takeClick._visible = false;
               char.askFunction2 = function()
               {
                  delete this.askFunction2;
                  char.avatar.completeEvent("rtv_orderedPizza");
               };
            };
         };
      };
   }
}
function invalidCall()
{
   char2.interaction = "phrase";
   char2.talkyText = "We're sorry, that is not\na valid number. Please\nhang up and try again.";
   char2.onPress();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 10066329, "open", "fisherman", "mustache2", 7, 44, "motelOwner", "leo", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char2.charScale = 120;
   char2._visible = false;
   _root.nextFrame();
}
baseGround = 434;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Motel Office";
roomNo = 240;
hasItems = false;
PEN_NUM = 152;
_root.makeBackground();
_root.loadSceneChars(2);
