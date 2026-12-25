function startup()
{
   _root.makeBackground();
   _root.makeBackdrop();
   _root.loadSceneChars(2);
   setupMembershipBillBoard();
}
function setupMembershipBillBoard()
{
   _root.trackCampaign("DrHare", "BillboardImpressions");
   clickURL.onRelease = function()
   {
      _root.trackCampaign("DrHare", "ClickToSponsor", "ToyBillboard");
      getURL("http://dev.poptropica.com/toys/dr-hare/dr-hare-toy.html", "_blank");
   };
   clickURL.onRollOver = _root.useArrow;
}
function setupDoor()
{
   glassDoor.onRollOver = _root.useArrow;
   glassDoor.onRelease = function()
   {
      char.clickClipTarget(suitTarget);
   };
   suitTarget.targetFunction = function()
   {
      if(_root.iface.haveCards)
      {
         openDoor();
      }
      else
      {
         _root.manualSay(char, "It looks like I need\n3 colored key cards.");
      }
   };
}
function init()
{
   _root.createEmptyMovieClip("iface", _root.popupDepth - 3);
   gLoader = new MovieClipLoader();
   gLoader.addListener(gListener);
   gListener.onLoadInit = function(_mc)
   {
      setupIFace();
   };
   gLoader.loadClip("popups/DrHare/DrHare_iface.swf", _root.iface);
}
function setupIFace()
{
   setupDoor();
   trace("setup iface!");
   if(_root.iface.haveCards)
   {
      char1.interaction = "phrase";
      char1.talkyText = "Use the cards to\naccess the suit!";
      btnDoor._visible = false;
      char2.onPress = function()
      {
         if(_root.useWardrobe)
         {
            char2.accessCharOutfit();
         }
      };
   }
   else
   {
      char1.interaction = "chat";
      char1.q1 = "What is this place?";
      char1.a1 = "One of Dr. Hare's secret labs!";
      char1.q2 = "Why are you here?";
      char1.a2 = "I was one of Dr. Hare's\n mind-slaves, but I escaped!";
      char1.q3 = "What is going on here?";
      char1.a3 = "Dr. Hare has built a mini-rabbot suit\nfor his evil plans! We have to\ntake it in order to stop him,\nbut it is locked up.";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.sayFunction = null;
            _root.manualSay(char1, "We need three key cards from the\n other room to unlock it!\nWatch out for Dr Hare's\nhenchmen and security alarms!");
         };
      };
      delete char2.onRelease;
      delete char2.onPress;
      delete char2.onRollOver;
   }
   delete char2.onEnterFrame;
   char2.avatar.stop();
}
function init2()
{
}
function openDoor()
{
   _root.takeClick._visible = true;
   glassDoor.onEnterFrame = function()
   {
      if(glassDoor._alpha > 0)
      {
         glassDoor._alpha -= 5;
      }
      else
      {
         delete this.onEnterFrame;
         delete this.onRollOver;
         delete this.onRelease;
         _root.iface.removeCards();
         panChar = char1;
         _root.manualSay(char1, "Thank you very much for\nhelping us. You can Costumize\nthe suit as a reward!");
         char1.sayFunction = function()
         {
            char1.interaction = "phrase";
            char1.talkyText = "Thank you for your help!";
            panChar = char;
            char.avatar.gotoAndPlay("celebrate");
            _root.takeClick._visible = false;
            char1.sayFunction = null;
         };
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "norm", 13806194, 0, 2, "shark", 1, "pDrHare_Scientist", 6, "SS", "SS", 1, "pDrHare_Scientist", "pDrHare_Scientist", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, "0xsquint", 2, 1, 1, "pRabbot", 1, 1, 1, 1, 1, "pRabbot", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
   char1.onPress = char1.accessCharOutfit;
}
var baseGround = 1431;
var gravity = 1.5;
var leftLimit = 0;
var rightLimit = 2800;
var upLimit = 0;
var downLimit = 1450;
var roomName = "Dr Hare Interior";
var roomNo = 0;
var hasItems = false;
var gLoader;
var gListener = new Object();
startup();
