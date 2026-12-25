function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(150, 150, 0, 0, "specific", 0, "norm", 13806194, 4470824, "squint", 11, "wwCasinoPatron2", 1, "wwCasinoPatron2", "wwCasinoPatron2", "wwCasinoPatron2", 1, 1, "wwCasinoPatron2", 1);
   char1.interaction = "phrase";
   char1.avatar.nextFrame();
   char2.createNPC(110, 110, 0, 0, "specific", 1, "undefined", 16639670, 5196616, "casual", "wwGambler", 1, "wwGambler", "wwGambler", "wwGambler", "wwGambler", 1, 1, 1, "wwGambler");
   char2.interaction = "none";
   char2.targetFunction = challengeSlapJackPlayer;
   char2.avatar.nextFrame();
   char3.createNPC(120, 120, 0, 0, "specific", 0, "undefined", 16703704, 0, "squint", "wwBanditGirl", "snootyLady", "wwBanditGirl", 1, "wwBanditGirl", "wwBanditGirl", 1, 1, "wwBanditGirl", "wwBanditGirl");
   char3.interaction = "phrase";
   char3.avatar.nextFrame();
   char4.createNPC(150, 150, 0, 0, "specific", 1, "undefined", 13806194, 4470824, "open", "wwProspector", 1, "wwProspector", "wwPospector", "wwProspector", "wwProspector", 1, 1, 1, 1);
   char4.interaction = "none";
   char4.targetFunction = startProspectorConversation;
   char4.avatar.nextFrame();
   setVariableTalkyText();
   _root.nextFrame();
}
function setVariableTalkyText()
{
   if(char.avatar.checkItem(goldMapNum))
   {
      char1.talkyText = "Your Slap jack skills\nare incredible!";
      char3.talkyText = "You really cleaned up\nat Slap Jack - could\nI borrow some money?";
   }
   else
   {
      char1.talkyText = "I'm about to go\nupstairs to play Slap Jack.\nYou should join me!";
      char3.talkyText = "After I get more money,\nit's back to the\nSlap Jack table!";
   }
}
function challengeSlapJackPlayer()
{
   _root.takeClick._visible = true;
   char2.Static = true;
   char2.sayFunction = beginSlapJackPause;
   if(char.avatar.checkItem(goldMapNum))
   {
      _root.manualSay(char2, "You wanna play again\nfor fun? You bet\nI want a rematch!");
   }
   else
   {
      _root.manualSay(char2, "Ready for a game\nof Slap Jack? Great!\nLet's play!");
   }
}
function beginSlapJackPause()
{
   delete char2.sayFunction;
   pauseTime = 0;
   onEnterFrame = waitToLaunchSlapJack;
}
function waitToLaunchSlapJack()
{
   if(pauseTime < 15)
   {
      pauseTime++;
   }
   else
   {
      delete onEnterFrame;
      launchSlapJack();
   }
}
function launchSlapJack()
{
   delete char2.sayFunction;
   _root.pointer._visible = false;
   _root.popup("West/slapJack.swf", true, false);
   _root.takeClick._visible = false;
}
function playerWon()
{
   gameResult = WON_GAME;
   cleanupSlapJack();
}
function playerLostBig()
{
   gameResult = LOST_GAME_BIG;
   cleanupSlapJack();
}
function playerLostBarely()
{
   gameResult = LOST_GAME_BARELY;
   cleanupSlapJack();
}
function playerAborted()
{
   gameResult = ABORTED_GAME;
   cleanupSlapJack();
}
function cleanupSlapJack()
{
   _root.takeClick._visible = true;
   if(_root.camera.scene.common)
   {
      if(_root.server)
      {
         _root.server.call("changeStatus", null, "none");
      }
   }
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
   _root.popupBack._visible = false;
   _root.popupClose._visible = false;
   if(_root.closePopupFunction)
   {
      _root.closePopupFunction();
   }
   _root.pointer._visible = true;
   pauseTime = 0;
   onEnterFrame = waitToProcessGameResult;
}
function waitToProcessGameResult()
{
   if(pauseTime < 15)
   {
      pauseTime++;
   }
   else
   {
      delete onEnterFrame;
      processGameResult();
   }
}
function processGameResult()
{
   switch(gameResult)
   {
      case ABORTED_GAME:
         char2.sayFunction = exitSlapJack;
         _root.manualSay(char2, "Too much pressure, huh? Come\nback when you are ready\nfor some real slapping action.");
         break;
      case LOST_GAME_BIG:
         char2.sayFunction = exitSlapJack;
         _root.manualSay(char2, "Wow, your slapping skills\nneed some work. Come back\nfor another round soon.");
         break;
      case LOST_GAME_BARELY:
         char2.sayFunction = exitSlapJack;
         _root.manualSay(char2, "Oh, so close! That was\na good game. You should\ncome back for a rematch!");
         break;
      case WON_GAME:
         if(char.avatar.checkItem(goldMapNum))
         {
            char2.sayFunction = exitSlapJack;
            _root.manualSay(char2, "Wow, you won again!\nWhat luck!");
         }
         else
         {
            slapJackWinConversationStep = 0;
            char2.sayFunction = runSlapJackWinConversation;
            runSlapJackWinConversation();
         }
         break;
   }
}
function runSlapJackWinConversation()
{
   switch(slapJackWinConversationStep)
   {
      case 0:
         _root.manualSay(char2, "I'm sorry, I can’t\nafford to pay up.");
         break;
      case 1:
         _root.manualSay(char2, "But take this map.\nIf you can decipher it,\nit'll lead you to gold.");
         break;
      case 2:
         char.avatar.getItem(goldMapNum);
         getFunction = runSlapJackWinConversation;
         _root.pickedItem = goldMapNum;
         _root.popup("getcard.swf");
         break;
      case 3:
         delete getFunction;
         setVariableTalkyText();
         exitSlapJack();
         break;
   }
   slapJackWinConversationStep++;
}
function exitSlapJack()
{
   delete char2.sayFunction;
   char2.Static = false;
   _root.takeClick._visible = false;
}
function startProspectorConversation()
{
   _root.takeClick._visible = true;
   prospectorConversationStep = 0;
   char.sayFunction = char4.sayFunction = runProspectorConversation;
   runProspectorConversation();
}
function runProspectorConversation()
{
   switch(prospectorConversationStep)
   {
      case 0:
         _root.manualSay(char, "Do you own this\nestablishment?");
         break;
      case 1:
         _root.manualSay(char4, "Sure do. Struck\nit rich prospectin' - but\nthis here casino...");
         break;
      case 2:
         _root.manualSay(char4, "... makes my old goldmine look\nlike a gosh-darned landfill,\nI'm bringing in so much money!");
         break;
      case 3:
         delete char.sayFunction;
         delete char4.sayFunction;
         _root.takeClick._visible = false;
         break;
   }
   prospectorConversationStep++;
}
baseGround = 1076;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "CasinoInterior";
roomNo = 402;
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
var gameResult;
var ABORTED_GAME = 0;
var LOST_GAME_BIG = 1;
var LOST_GAME_BARELY = 2;
var WON_GAME = 3;
var slapJackWinConversationStep;
var prospectorConversationStep;
var pauseTime;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
