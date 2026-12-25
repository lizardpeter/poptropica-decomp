function init()
{
   if(char.avatar.checkItem(1010))
   {
      setFinal();
   }
   else if(char.avatar.checkEvent("cf_beatBoss"))
   {
      setCop();
   }
   else if(char.avatar.checkItem(TICKET_NUM) || char.avatar.checkEvent("cf_usedTunnelTicket"))
   {
      setGame();
   }
   else if(char.avatar.checkEvent("cf_gaveBalloon"))
   {
      setStart();
   }
   else
   {
      setGame();
   }
   if(char.avatar.checkItem(PAGE_NUM))
   {
      page._visible = false;
   }
   else
   {
      page.onRollOver = _root.useArrow;
      page.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      page.targetFunction = function()
      {
         char._xscale = -char.charScale;
         _root.takeClick._visible = true;
         _root.manualSay(char, "There's a loose page\nin this dictionary.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = PAGE_NUM;
            _root.popup("getcard.swf");
            char.avatar.getItem(PAGE_NUM);
            _root.takeClick._visible = false;
            page._visible = false;
         };
      };
   }
}
function init2()
{
}
function useTickets()
{
   if(char.avatar.checkEvent("cf_gaveBalloon"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "My tickets? Thank you!\nHere, you can take\none for yourself.";
      _root.takeClick._visible = true;
      char1.onPress();
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.getItem(TICKET_NUM);
         char.avatar.deleteItem(TICKETS_NUM);
         _root.pickedItem = TICKET_NUM;
         _root.popup("getcard.swf");
         _root.takeClick._visible = false;
         setWinDialogue();
      };
   }
   else
   {
      _root.manualSay(char, "They might belong to her,\nbut she's hypnotized by\nthat game right now.");
   }
}
function setGame()
{
   char2._visible = false;
   char1.action("type");
   char1.interaction = "phrase";
   char1.talkyText = "Can't talk.\nPlaying game.\nHigh score.\nMust beat.\nCan't stop.";
   char1.sayFunction = function()
   {
      this.action("type");
      _root.manualSay(char, "Um... Ok, have\nfun with that.");
   };
}
function setStart()
{
   newsCast._visible = true;
   tvHit._visible = false;
   char2._visible = false;
   char1._x = char1.targetX += 150;
   char1.interaction = "chat";
   char1.q1 = "Hey, did you\nbeat your game?";
   char1.a1 = "No, I took a break to watch\nthe news. This balloon\nboy is crazy! How could\nsomething like this happen!?";
   char1.q2 = "I know. I wish there was\nsomething I could do...";
   char1.a2 = "Hey, not your problem!\nBut there is something\nyou can do for me!";
   char1.q3 = "Ok, what is it?";
   char1.a3 = "I was going to tour the tunnel\nbut I lost my tickets. If you\nfind them, you can have one!";
}
function setWinDialogue()
{
   char2._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Enjoy the tour. My guidebook\nsays this is a must-see!";
   char1.avatar.mouthFrame = 5;
   char1.avatar.setParts();
}
function setCop()
{
   tileExit._visible = true;
   tiles._visible = true;
   char1._visible = false;
   char2.interaction = "phrase";
   char2.talkyText = "Meet me at the museum,\nthere's something I\nwant you to see.";
   if(char._x < char2._x)
   {
      init2 = function()
      {
         _root.takeClick._visible = true;
         _root.manualSay(char2, "Clever. This is where\nthe Black Widow accessed\nher secret hideout.");
         char2.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            char2.onPress();
         };
      };
   }
}
function setFinal()
{
   tileExit._visible = true;
   tiles._visible = true;
   char1._visible = false;
   char2._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16506822, 16430648, "squint", "fisherman", "beardHippie", 1, "tourist", "tourist", "tourist", 1, 1, "camera", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16709858, 13421772, "squint", "curator", "bangs1", "curator", "curator", "curator", "curator", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 426;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Web Browser Cafe";
roomNo = 210;
hasItems = false;
tileExit._visible = false;
tiles._visible = false;
newsCast._visible = false;
TICKETS_NUM = 142;
TICKET_NUM = 131;
PAGE_NUM = 138;
comp1.onRollOver = comp2.onRollOver = _root.useArrow;
comp1.onRelease = comp2.onRelease = function()
{
   char.clickClipTarget(this);
};
comp1.targetFunction = comp2.targetFunction = function()
{
   _root.popup("counter/pong.swf", true);
   _root.pointer.gotoAndStop("target");
};
_root.makeBackground();
_root.loadSceneChars(2);
