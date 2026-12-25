function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16441545, 10066329, "open", "fisherman", "beardMed3", "GSfactoryWorker", 1, "conWorker1", "conWorker1", 1, 1, 1, "conWorker1");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 5409172, 10066329, "squint", "subGuide", 1, "GSrAthlet02", 1, 1, "GSrAthlet02", 1, 1, "GSrAthlet02", 1);
   char2.avatar.nextFrame();
   char2.foreigner = true;
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 14908172, 10066329, "squint", "subGuide", 1, "GSrPopc", "GSrPopc", "MTferris", "GSrPopc", 1, 1, "GsrPopc", 1);
   char3.avatar.nextFrame();
   char3.foreigner = true;
   _root.nextFrame();
}
function init()
{
   _root.convertToBitmap(minaret, false);
   if(char.avatar.checkItem(scaredyTicketNum))
   {
      setGotTicket();
   }
   else
   {
      setOperator();
   }
   if(char.avatar.checkEvent("gameshow_wonScaredy"))
   {
      setWonGame();
   }
   else
   {
      setRobots();
   }
}
function init2()
{
}
function useScaredyTicket()
{
   char.loadScene("ScaredyPantsIntro", 92, 447);
}
function setOperator()
{
   char1.interaction = "chat";
   char1.q2 = "What's going on?";
   char1.a2 = "I'm in big trouble! I was in charge\nof rebuilding the minarets of\nthe Hagia Sophia, but I accidentally\nput one in the wrong spot.";
   char1.q3 = "Can I help?";
   char1.a3 = "I hope so. The second minaret is supposed\nto be on the fourth pedestal, not\nthe second. Can you figure out how\nto move it before my boss kills me?";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = startGame;
}
function startGame()
{
   _root.takeClick._visible = false;
   _root.popup("GameShow/minarets.swf", true, true);
}
function winGame()
{
   setGotTicket();
   _root.takeClick._visible = true;
   _root.manualSay(char1, "Wow, I was really scared of what my\nboss would do to me. You didn't seem\nfrightened at all. Why don't you take my\nticket to compete on Scaredy Pants?");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 10)
      {
         delete onEnterFrame;
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            char.avatar.getItem(scaredyTicketNum);
            _root.pickedItem = scaredyTicketNum;
            _root.popup("getcard.swf");
         };
      }
   };
}
function loseGame()
{
   _root.manualSay(char1, "Oh boy. I guess today's not\nthe day to ask for that raise.\nLet me know if you want to try again.");
   char1.interaction = "chat";
   char1.q2 = "Let me try again.";
   char1.a2 = "Great!";
   char1.q3 = "Sorry. I can't help you.";
   char1.a3 = "I'm in big trouble!";
   char1.chatFunction2 = startGame;
   delete char1.askFunction3;
   char1.chatFunction3 = function()
   {
      char1.action("grief");
   };
}
function setGotTicket()
{
   minaret._visible = false;
   minaretHit1.id = minaretHit2.id = null;
   char1.interaction = "phrase";
   char1.talkyText = "Thanks... and good luck!";
}
function setRobots()
{
   char2.interaction = "phrase";
   char2.talkyText = "Beat it, human.";
   char3.interaction = "phrase";
   char3.talkyText = "I can't wait to hear the\nresults from the latest\nScaredy Pants game show!";
}
function setWonGame()
{
   char2.interaction = "phrase";
   char2.talkyText = "You just got lucky.";
   char3.interaction = "phrase";
   char3.talkyText = "Wow, I can't\nbelieve you won!";
}
baseGround = 1394;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Istanbul";
roomNo = 521;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.loadSceneChars(3);
