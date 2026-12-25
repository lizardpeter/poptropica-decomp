function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 16441545, 16106581, "open", 386, 1, "wktwn01", "wktwn01", "wktwn01", 13, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 9531729, 0, "open", 19, 1, 1, "wktwn02", "wktwn02", "frenchpol1", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 16441545, 5323563, "open", 2, 1, "wktwn03", 10, "wktwn03", "gsrathlet02", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   _root.blankNPC(char5);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char5);
   ticket._visible = false;
   char1._visible = false;
   gateExit._visible = false;
   if(char.avatar.checkItem(goldenTicketNum))
   {
      setGate();
   }
   else if(char.avatar.checkEvent("charlie_ticketBlewAway"))
   {
      ticketBlewAway();
   }
   else if(char.avatar.checkEvent("charlie_escapedCrowd"))
   {
      setTowniesWaiting();
   }
   else if(char.avatar.checkEvent("charlie_metCharlie") || char.avatar.checkItem(silverCoinNum) || char.avatar.checkEvent("charlie_foundCoin"))
   {
      setTowniesStart();
   }
   else
   {
      setCharlieStart();
      setTowniesStart();
   }
}
function init2()
{
   if(towniesWaiting)
   {
      startTowniesWaiting();
   }
}
function setCharlieStart()
{
   char1._visible = true;
   char1._xscale *= -1;
   char1.interaction = "phrase";
   char1.talkyText = "I'd do anything\nfor a Wonka bar!";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      char1.avatar.mouthFrame = "mtTwain";
      char1.avatar.head.mouth.gotoAndStop("mtTwain");
      char1.avatar.head.eyes.pupils.gotoAndStop("down");
      waitClip.wait = 0;
      waitClip.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 45)
         {
            delete this.onEnterFrame;
            _root.manualSay(char1, "But I haven't\ngot any money.");
            char1.sayFunction = function()
            {
               char1.avatar.head._rotation = -5;
               char1.maxSpeed = 3;
               char1.targetX = -100;
               delete char1.onPress;
               delete char1.onRollOver;
               _root.takeClick._visible = false;
               waitClip.onEnterFrame = function()
               {
                  char1.avatar.head.eyes.pupils.gotoAndStop("down");
                  delete this.onEnterFrame;
               };
               char.avatar.completeEvent("charlie_metCharlie");
            };
         }
      };
   };
}
function setTowniesStart()
{
   char2.interaction = char3.interaction = char4.interaction = "phrase";
   char2.talkyText = "Some lucky kids will get to\ngo in Wonka's Factory tomorrow.\nI can't wait to see them in person.";
   char3.talkyText = "Four people have already\nfound a Golden Ticket,\nbut there's still one left!";
   char4.talkyText = "I spent all my lunch\nmoney on candy bars,\nand I still didn't win!";
}
function setTowniesWaiting()
{
   towniesWaiting = true;
   char._x = 4800;
   char._y = baseGround;
   _root.camera._x = -char._x;
   char2.interaction = char3.interaction = char4.interaction = "phrase";
   char2.talkyText = "Move! I can't see!";
   char3.talkyText = "Shh, something's happening!";
   char4.talkyText = "Where is he?";
}
function startTowniesWaiting()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(startTowniesTarget);
   startTowniesTarget.targetFunction = function()
   {
      panChar = char4;
      char4._xscale = char4.charScale;
      _root.manualSay(char4, char4.talkyText);
      char4.sayFunction = function()
      {
         panChar = char2;
         char2._xscale = -char2.charScale;
         _root.manualSay(char2, char2.talkyText);
         char2.sayFunction = function()
         {
            panChar = char3;
            char3._xscale = -char3.charScale;
            _root.manualSay(char3, char3.talkyText);
            char3.sayFunction = showTicket;
         };
      };
   };
}
function showTicket()
{
   panChar = ticket;
   ticket.setMask(ticketMask);
   ticket._visible = true;
   ticket.bx = 3528;
   ticket.radius = ticket._x - ticket.bx;
   ticket.t = 0;
   ticket.onEnterFrame = dropTicket;
}
function dropTicket()
{
   this.t += 0.1;
   this.bx += -1;
   this._x = this.bx + this.radius * Math.cos(this.t);
   this._y += 2;
   this._rotation = (this.bx - this._x) / 6;
   if(this.t > 11.938052083641214)
   {
      delete this.onEnterFrame;
      _root.manualSay(char3, "Look, there's another\nticket! A sixth ticket!");
      char3._xscale = -char3.charScale;
      char4._xscale = char4.charScale;
      char2._xscale = -char2.charScale;
      char3.avatar.hand1._x = -60;
      char3.avatar.hand1._y = -10;
      char3.sayFunction = function()
      {
         startCrowdClamor();
         delete char2.sayFunction;
         delete char3.sayFunction;
         delete char4.sayFunction;
      };
   }
}
function startCrowdClamor()
{
   for(i = 2; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar.avatar.hand1._x = -60;
      curChar.avatar.hand1._y = -10;
      curChar.avatar.hand2._x = -80;
      curChar.avatar.hand2._y = -15;
      curChar.maxSpeed = curChar.runMaxSpeed;
      curChar.Static = true;
   }
   ticket.vx = 0;
   ticket.vy = 0;
   ticket.t = 0;
   ticket.onEnterFrame = flyTicket;
   ticket.setMask(null);
}
function flyTicket()
{
   this.t += 0.2;
   this.vx += -1.2 - 3 * Math.cos(this.t * 0.3);
   this.vy += -0.1 - 3 * Math.sin(this.t);
   this.vx *= 0.85;
   this.vy *= 0.85;
   this._x += this.vx;
   this._y += this.vy;
   this.radians = Math.atan2(this.vy, this.vx);
   this._rotation = 180 * this.radians / 3.141592653589793;
   for(i = 2; i <= 4; i++)
   {
      if(Math.random() < 0.2)
      {
         curChar = this._parent["char" + i];
         curChar.clickTarget(ticket._x + Math.random() * 100 - 50, Math.min(ticket._y + 200, baseGround));
      }
   }
   useTargetControl = true;
   char.clickTarget(this._x + 400, baseGround);
   if(this._x < -50)
   {
      delete this.onEnterFrame;
      char.avatar.completeEvent("charlie_ticketBlewAway");
      _root.takeClick._visible = false;
      panChar = char;
      for(i = 2; i <= 4; i++)
      {
         curChar = this._parent["char" + i];
         curChar.avatar.hand1._x = 30;
         curChar.avatar.hand1._y = 35;
         curChar.avatar.hand2._x = -20;
         curChar.avatar.hand2._y = 35;
      }
      ticketBlewAway();
   }
}
function ticketBlewAway()
{
   for(i = 2; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar.Static = true;
      curChar.targetX = (i - 1) * 100;
      curChar.targetY = baseGround;
      curChar.interaction = "phrase";
      if(curChar._x > 400)
      {
         curChar._x = 400;
      }
   }
   char2.talkyText = "Almost had it!";
   char3.talkyText = "It's long gone now.";
   char4.talkyText = "Nobody will be able\nto get it now!";
}
function setGate()
{
   gate.onEnterFrame = function()
   {
      if(Math.abs(char._x - this._x) < 200)
      {
         delete this.onEnterFrame;
         this.play();
         gateExit._visible = true;
      }
   };
   char2.interaction = char3.interaction = char4.interaction = "phrase";
   char2.talkyText = "I can't believe you\nfound that ticket!";
   char3.talkyText = "I'd give anything for\na golden ticket!";
   char4.talkyText = "I have the worst luck.";
   char3._x = char3.targetX = 3250;
   char3.Static = true;
   char3._xscale = -char3.charScale;
}
baseGround = 2084;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 717;
isOutdoor = true;
createEmptyMovieClip("waitClip", getNextHighestDepth());
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
