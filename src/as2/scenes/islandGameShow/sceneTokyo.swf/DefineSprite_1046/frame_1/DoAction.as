function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3, char4, char5]);
   _root.loadSceneChars(5);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 4342359, "0x0x999999", "squint", 1, 1, 1, 1, "GSrJcop", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = 150;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char2.avatar.nextFrame();
   char2._alpha = 0;
   char3.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 2499891, "0x0x999999", "squint", 1, 1, 1, 1, "GSrJbot01", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 2499891, "0x0x999999", "squint", 1, 1, 1, 1, "GSrJbot02", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 4915457, 10066329, "squint", 1, 1, 1, 1, "GSrJbot03", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   tv._visible = false;
   delete char2.onRollOver;
   delete char2.onPress;
   char1.interaction = "phrase";
   char3.interaction = "phrase";
   char4.interaction = "phrase";
   char5.interaction = "phrase";
   if(char.avatar.checkEvent("gameshow_fixedCircuit"))
   {
      bgVector.gotoAndStop(2);
      _root.makeBackground();
      circuitRoomExit._visible = false;
      tv._visible = true;
      if(char.avatar.checkEvent("gameshow_passedYoshi"))
      {
         char1.talkyText = "I wouldn't have bet\nyou could do it.";
         char3.talkyText = "I can't believe you won!";
         char4.talkyText = "I like anyone who\ncan amuse Mr. Yoshi!";
         char5.talkyText = "Well done.";
      }
      else
      {
         char1.talkyText = "Good thing you fixed\nthe power. Things could have\ngotten ugly.";
         char3.talkyText = "You saved the day!";
         char4.talkyText = "Electrical Wizard, you saved\nthe day and must save the day again\nby amusing Mr. Yoshi!";
         char5.talkyText = "Play! You must play!";
      }
   }
   else
   {
      char1.talkyText = "If you think you can\nrestore the electrical power,\nyou’d better do it.";
      char1.targetFunction = function()
      {
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "These bots can get pretty\nrowdy if they don’t get to\nwatch Mr. Yoshi.");
            delete this.sayFunction;
         };
      };
      char3.talkyText = "This isn’t fair! The\nTV screen isn’t working!";
      char4.talkyText = "The live broadcast of Mr. Yoshi’s\nSuper Terrific Challenge is going to\nstart. We must not miss it!";
      char5.talkyText = "Where is Mr. Yoshi?";
      circuitRoomExit.onRelease = function()
      {
         char.clickClipTarget(circuitRoomExit);
         circuitRoomExit.targetFunction = function()
         {
            _root.popup("GameShow/circuitPuzzle.swf", true, true);
         };
      };
   }
}
function init2()
{
}
function playYoshiTV() /*: 7 */
{
   _root.takeClick._visible = true;
   caurina.transitions.Tweener.addTween(panTarget, {_x: 2190, _y: 774, time: 0.5, transition: "easeInOutSine"});
   tv._visible = true;
   char2.talkHeight = 350;
   _root.manualSay(char2, "Citizens of Tokyo, Mr. Yoshi\nis in need of amusement and needs a\ncontestant for tonight’s show!");
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "If you can please our city’s favorite\ncelebrity with your antics, come\nto the television studio immediately!");
      char2.sayFunction = function()
      {
         panChar = char;
         _root.manualSay(char4, "Electrical Wizard, you saved\nthe day and must save the day again\nby amusing Mr. Yoshi!");
         char4.sayFunction = function()
         {
            _root.pickedItem = yoshiTicketNum;
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
            circuitRoomExit._visible = false;
            char1.talkyText = "Good thing you fixed\nthe power. Things could have\ngotten ugly.";
            char3.talkyText = "You saved the day!";
            char4.talkyText = "Electrical Wizard, you saved\nthe day and must save the day again\nby amusing Mr. Yoshi!";
            char5.talkyText = "Play! You must play!";
            delete this.sayFunction;
         };
      };
   };
}
function useYoshiTicket()
{
   char.loadScene("YoshiGameShow", 1244, 1306, "GameShow");
}
function winCircuitBreakerGame() /*: 7 */
{
   _root.takeClick._visible = true;
   char.avatar.completeEvent("gameshow_fixedCircuit");
   char.avatar.completeEvent("gameshow_gotYoshiTicket");
   char.avatar.getItem(yoshiTicketNum);
   char.clickClipTarget(circuitRoomExit);
   circuitRoomExit.targetFunction = function()
   {
      char._xscale = 100;
   };
   bgVector.gotoAndStop(2);
   delete circuitBreakerExit.onRelease;
   _root.makeBackground();
   panChar = panTarget;
   _root.closePopup();
   char4._xscale = -100;
   caurina.transitions.Tweener.addTween(panTarget, {_x: char4._x, _y: char4._y, time: 0.5, transition: "easeInOutSine"});
   _root.manualSay(char4, "You saved the day!");
   char4.sayFunction = function() /*: 7 */
   {
      char1._xscale = 150;
      char._xscale = -100;
      caurina.transitions.Tweener.addTween(panTarget, {_x: char1._x, _y: char1._y, time: 0.5, transition: "easeInOutSine"});
      _root.manualSay(char1, "Good thing you fixed\nthe power. Things could have\ngotten ugly.");
      char1.sayFunction = function()
      {
         setupAfterCircuitTalks();
         playYoshiTV();
         delete this.sayFunction;
      };
      delete this.sayFunction;
   };
}
function loseCircuitBreakerGame()
{
   _root.closePopup();
   _root.takeClick._visible = true;
   _root.manualSay(char, "Woah, maybe I'll try\nthat again later.");
   char.sayFunction = function()
   {
      _root.takeClick._visible = false;
      delete this.sayFunction;
   };
}
function setupAfterCircuitTalks()
{
   char1.talkyText = "Good thing you fixed\nthe power. Things could have\ngotten ugly.";
   char3.talkyText = "I really really love\nMr. Yoshi! Thank you.";
   char4.talkyText = "You saved the day!";
   char5.talkyText = "Thank you so much for\nbringing back Mr. Yoshi.";
}
function loadPopup(p)
{
   _root.popup(p, true, true);
}
function doorsOnRollOver()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
}
baseGround = 1508;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Tokyo";
roomNo = 517;
var newsScreen = tv2.newsScreen;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
char2 = tv.bg.char2;
dinerDoor.onRollOver = doorsOnRollOver;
dinerDoor.onRelease = function()
{
   _root.manualSay(char, "There’s no time to eat!");
};
clothesDoor.onRollOver = doorsOnRollOver;
clothesDoor.onRelease = function()
{
   _root.manualSay(char, "I don’t need new\nclothes right now.");
};
marketDoor.onRollOver = doorsOnRollOver;
marketDoor.onRelease = function()
{
   _root.manualSay(char, "Fish oil? No thank you.");
};
cafeDoor.onRollOver = doorsOnRollOver;
cafeDoor.onRelease = function()
{
   _root.manualSay(char, "There's no time for coffee!");
};
