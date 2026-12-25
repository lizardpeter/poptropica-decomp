function init()
{
   if(char.avatar.FunBrain_so.data.cf_chasingThief)
   {
      setChase();
      return;
   }
   else
   {
      scooter._visible = false;
   }
   if(char.avatar.checkEvent("cf_completedTunnelTour"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "You're welcome to go\nback through the tunnel.";
      openTunnelDoor();
   }
   else if(char.avatar.checkEvent("cf_usedTunnelTicket"))
   {
      setWelcomeDialogue();
   }
   else
   {
      setStart();
   }
   if(!char.avatar.checkItem(TICKETS_NUM) && !char.avatar.checkItem(TICKET_NUM) && !char.avatar.checkEvent("cf_usedTunnelTicket"))
   {
      setTrash();
   }
   createEmptyMovieClip("mimeTimer2", getNextHighestDepth());
   mimeTimer2.actionNames = ["walk", "run", "push", "laugh", "cry", "proud", "stomp", "grief", "wave", "think", "drink2"];
   mimeTimer2.onEnterFrame = function()
   {
      if(Math.random() * 60 < 1)
      {
         actionName = this.actionNames[Math.floor(Math.random() * this.actionNames.length)];
         char2.action(actionName);
      }
   };
   createEmptyMovieClip("mimeTimer3", getNextHighestDepth());
   mimeTimer3.actionNames = ["walk", "run", "push", "laugh", "cry", "proud", "stomp", "grief", "wave", "think", "drink2"];
   mimeTimer3.onEnterFrame = function()
   {
      if(Math.random() * 60 < 1)
      {
         actionName = this.actionNames[Math.floor(Math.random() * this.actionNames.length)];
         char3.action(actionName);
      }
   };
   char4.interaction = "phrase";
   char4.talkyText = "I'm up here\nbecause mimes really\ngive me the creeps!";
}
function useTickets()
{
   _root.manualSay(char, "These don't belong to\nme. I should return\nthem to their owner.");
}
function useTicket()
{
   char1.interaction = "phrase";
   char1.talkyText = "<font color='#777777'>Bonjour</font>! Would you\nlike to take the tour?";
   _root.takeClick._visible = true;
   char1.onPress();
   char1.sayFunction = function()
   {
      _root.pickedItem = TICKET_NUM;
      _root.giveTarget = this;
      _root.popup("givecard.swf");
      this.giveFunction = function()
      {
         _root.takeClick._visible = false;
         setWelcomeDialogue();
         char.avatar.completeEvent("cf_usedTunnelTicket");
         char.avatar.deleteItem(TICKET_NUM);
         char1.onPress();
      };
      delete this.sayFunction;
   };
}
function setStart()
{
   char1.interaction = "chat";
   char1.q1 = "What is this?";
   char1.a1 = "We offer tours of the island's\nancient tunnel system.";
   char1.q2 = "Where does the tunnel go?";
   char1.a2 = "Underneath the museum\nand out to the docks.";
   char1.q3 = "Can I take the tour?";
   char1.a3 = "Sorry, no can do.\nTickets are all sold out.";
   closeTunnelDoor();
}
function setTrash()
{
   trash.onRollOver = _root.useArrow;
   trash.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   trash.targetFunction = function()
   {
      _root.popup("counter/trash.swf", true);
   };
}
function getTickets()
{
   char.avatar.getItem(TICKETS_NUM);
   trash._visible = false;
   _root.pickedItem = TICKETS_NUM;
   _root.popup("getcard.swf");
}
function setWelcomeDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "When you're ready\nto start the tour,\njust walk right in.";
   openTunnelDoor();
}
function closeTunnelDoor()
{
   closedDoor._visible = true;
   closedDoor.onRollOver = _root.useArrow;
   closedDoor.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   closedDoor.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char1, "You'll need to show me a\nticket to enter the tunnels.");
   };
}
function openTunnelDoor()
{
   closedDoor._visible = false;
}
function setChase()
{
   init2 = function()
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      _root.manualSay(char, "He's getting away\non a scooter!\nI've got to catch him!");
      char.sayFunction = function()
      {
         char.clickClipTarget(scooter);
      };
      scooter.targetFunction = function()
      {
         char.loadScene("Moped", 320, 500);
      };
   };
}
function interrogate()
{
   _root.takeClick._visible = true;
   if(char._x < 1300)
   {
      mimeNum = 2;
   }
   else
   {
      mimeNum = 3;
   }
   mime = this["char" + mimeNum];
   mimeTimer = this["mimeTimer" + mimeNum];
   mime.interaction = "statement";
   char.talkyText = "Do you know where\nI can find this man?";
   mime.onPress();
   mime.targetFunction = function()
   {
      delete this.targetFunction;
      delete mimeTimer.onEnterFrame;
      this.avatar.gotoAndPlay("stand");
   };
   char.sayFunction = function()
   {
      if(!char.avatar.checkEvent("cf_showedScreenPrint"))
      {
         char.avatar.completeEvent("cf_showedScreenPrint");
      }
      delete this.sayFunction;
      _root.takeClick._visible = false;
      mime.interaction = "none";
      mimeTimer.actionNames = ["sing", "guitar"];
      mimeTimer.mime = mime;
      mime.charState = "stand";
      mimeTimer.onEnterFrame = function()
      {
         if(this.mime.charState == "stand")
         {
            actionName = this.actionNames[Math.floor(Math.random() * this.actionNames.length)];
            this.mime.action(actionName);
         }
         if(Math.random() < 0.1)
         {
            note = attachMovie("Note", "note" + getNextHighestDepth(), getNextHighestDepth());
            note._x = this.mime._x - this.mime._xscale / 3;
            note._y = this.mime._y - 50;
            note.vx = -this.mime._xscale / 30 + Math.random() * 4 - 2;
            note.vy = 0;
            note.onEnterFrame = moveNote;
         }
      };
   };
}
function moveNote()
{
   this.vy -= 0.5;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 10;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 9790261, 2693906, "open", 18, "tourGuide", 1, "tourGuide", "tourGuide", "tourGuide", 1, 1, "tourGuide", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16506827, 7159843, "open", "mime", "mime", 1, "mime2", "mime", "SS", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char2.interaction = "none";
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 16506827, 7159843, "open", "rat", "mime", 1, "mime1", "mime", "SS", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.interaction = "none";
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 12885336, 5390365, "open", "pClown1", "pClown1", "pClown1", "pClown1", "pClown1", "pClown1", 1, 1, "pClown1", 1);
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1424;
gravity = 1.5;
leftLimit = -650;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = -100;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Down Town";
roomNo = 212;
hasItems = false;
TICKETS_NUM = 142;
TICKET_NUM = 131;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(4);
