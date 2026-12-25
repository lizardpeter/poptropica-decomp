function init()
{
   card._visible = false;
   scooter._visible = false;
   scooter2._visible = false;
   boat._visible = false;
   boatWater._visible = false;
   boatHit.id = null;
   rock._visible = false;
   char.setMask(charMask);
   if(char.avatar.FunBrain_so.data.cf_chasingThief)
   {
      char.avatar.FunBrain_so.data.cf_chasingThief = false;
      setChase();
   }
   else if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay3();
      closeTunnelDoor();
   }
   else if(char.avatar.checkEvent("cf_turnedNight"))
   {
      setNight();
   }
   else if(char.avatar.checkEvent("cf_completedTunnelTour"))
   {
      setDay2();
      closeTunnelDoor();
   }
   else
   {
      setDay1();
      closeTunnelDoor();
   }
   _root.makeBackdrop();
   _root.makeBackground();
   char1.interaction = "phrase";
   char1.talkyText = "Argh, all day.\nFish, fish, fish.";
}
function setDay1()
{
   char2._visible = false;
}
function setDay2()
{
   if(char._x < char2._x)
   {
      init2 = function()
      {
         _root.takeClick._visible = true;
         _root.manualSay(char2, "Psst. Come here.");
         char2.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
         };
      };
   }
   char2.interaction = "chat";
   char2.q1 = "Who are you?";
   char2.a1 = "Somebody who knows too much.\nThe Scream is going to be stolen!";
   char2.q2 = "Can I help?";
   char2.a2 = "Apply for a job at\nthe Museum and catch\nthe thief in the act.";
   char2.q3 = "OK, but how?";
   char2.a3 = "Get the job, then meet me\nback here when night falls.\nHurry, you're our only hope!";
   char2.targetFunction = function()
   {
      delete this.targetFunction;
      char.avatar.completeEvent("cf_givenMission");
   };
}
function setNight()
{
   bdVector.nextFrame();
   bgVector.nextFrame();
   char1._visible = false;
   char2.interaction = "phrase";
   char2.targetFunction = function()
   {
      char2.talkyText = "It's time! The thief\nis going to strike\ntonight. Get moving!";
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char2, "I've opened up the\ntunnel exit for you!");
      };
   };
}
function setDay3()
{
   char1.interaction = "phrase";
   char1.talkyText = "Argh, all day.\nFish, fish, fish.";
   char2._visible = false;
}
function closeTunnelDoor()
{
   tunnelDoor.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   tunnelDoor.targetFunction = function()
   {
      _root.manualSay(char, "The tunnel exit is locked.");
   };
}
function interrogate()
{
   if(char1._visible)
   {
      char1.interaction = "phrase";
      char1.talkyText = "Hmm... I'd ask the mimes.\nThey see a lot of people.";
      char1.onPress();
   }
   else
   {
      _root.manualSay(char, "No one around.");
   }
}
function setChase()
{
   panChar = char2;
   char1._visible = false;
   char._visible = false;
   scooter2._visible = true;
   rock._visible = true;
   boatHit.id = "hit";
   boat._visible = true;
   boatWater._visible = true;
   char2._x = scooter2._x;
   char2._y = char2.ground = scooter2._y;
   char2.maxSpeed = 24;
   init2 = function()
   {
      _root.takeClick._visible = true;
      char2.checkHits = true;
      char2.clickTarget(boat._x, boat._y);
      onEnterFrame = function()
      {
         scooter2._x = char2._x;
         scooter2._y = char2._y;
         char2.avatar.gotoAndStop("ride");
         char2.avatar._y = -65;
         char2.avatar.head.eyes.pupils.gotoAndStop(2);
         scooter2._rotation += (-char2.vSpeed - scooter2._rotation) / 4;
         char2._rotation = scooter2._rotation;
         scooter2.w1._rotation = scooter2.w2._rotation += char2.speed;
         if(char2.currentHit == boatHit)
         {
            moveBoat();
         }
         if(!char2.jumped && char2._x < 2200)
         {
            char2.jumped = true;
            char2.vSpeed = -28;
         }
      };
   };
}
function moveBoat()
{
   char2.targetHor = false;
   char2.targetVer = false;
   boat.vx = 0;
   onEnterFrame = function()
   {
      if(char2.sitting)
      {
         boat.vx -= 0.5;
         boat._x += boat.vx;
         boat._rotation = -boat.vx;
         boatHit._x = boat._x;
         boatHit._rotation = boat._rotation;
         char2._x = boat._x;
         if(boat._x < -1000)
         {
            delete onEnterFrame;
            getCard();
         }
      }
      else if(char2._x <= boatHit._x)
      {
         delete char2.onEnterFrame;
         char2._xscale = char.charScale;
         char2.avatar.gotoAndStop("ride");
         char2.sitting = true;
      }
      scooter2._y += 8;
      scooter2._x -= 6;
   };
}
function getCard()
{
   char._visible = true;
   card._visible = true;
   scooter._visible = true;
   scooter2._visible = false;
   boatHit.id = null;
   boat._visible = false;
   boatWater._visible = false;
   char2._visible = false;
   panChar = char;
   char._x = scooter._x;
   char.currentHit = null;
   char._y = char.ground = scooter._y;
   char._xscale = char.charScale;
   _root.manualSay(char, "Drats! He got away!");
   char.sayFunction = function()
   {
      char.clickClipTarget(card);
   };
   card.targetFunction = function()
   {
      _root.manualSay(char, "But it looks like\nhe dropped something.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.action("place");
         placeFunction = function()
         {
            delete placeFunction;
            card._visible = false;
            _root.pickedItem = CARD_NUM;
            char.avatar.getItem(CARD_NUM);
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16506823, 16777215, "squint", "fisherman2", "fisherman2", "edworker2", "frenchman", "FLpirate2", "edison", 1, 1, "fisherman2", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1600;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Docks";
roomNo = 215;
hasItems = false;
CARD_NUM = 139;
_root.loadSceneChars(2);
