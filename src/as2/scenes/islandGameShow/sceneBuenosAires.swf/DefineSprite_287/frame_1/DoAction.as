function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2]);
   _root.loadSceneChars(3);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, "undefined", 1846070, 10066329, "squint", 1, 1, 1, 1, "GSrWeight", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, "undefined", 1846070, 10066329, "squint", 1, 1, "GSrAngry", 1, "GSrAngry", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, "norm", 13806194, 5586989, "squint", 14, 1, "GSempHat", "dinerCook", 1, 2, 1, "tongs", "dinerCook", 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1.talkHeight = 200;
   char1.interaction = "phrase";
   char2.interaction = "phrase";
   char3.interaction = "phrase";
   char1._xscale = 250;
   char1._yscale = 250;
   if(char.avatar.checkEvent("gameshow_fixedBAPower"))
   {
      setupPowerOn();
   }
   else
   {
      setupInitialState();
   }
   this.onEnterFrame = onEF;
}
function init2()
{
}
function onEF()
{
   if(char1._xscale == 100 || char1._xscale == -100)
   {
      char1._xscale *= 2.5;
   }
}
function setupInitialState()
{
   gp._alpha = 0;
   char1.talkyText = "I wanted to go to the gym\ntoday, but it’s closed due\nto 'time-keeping confusion.'";
   char2.talkyText = "What a mess! Everyone’s running late\nbecause the clock on the Torre Monumental\nis broken. My masseuse never even showed\nup for my 3:00 appointment!";
   char3.talkyText = "I wish someone would fix\nthe clock! My boss told me\nthat he’ll fire me if I show up\nlate to work again. ";
   powerRings.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   powerRings.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(p1);
      p1.targetFunction = function()
      {
         panChar = clockPan;
         var wait = 0;
         clockPan.onEnterFrame = function()
         {
            wait++;
            if(wait > 90)
            {
               panChar = char;
               _root.manualSay(char, "The clock isn't working...");
               char.sayFunction = function()
               {
                  _root.manualSay(char, "If I could turn these rings,\nI might be able to get the power\nback on!");
                  char.sayFunction = function()
                  {
                     _root.manualSay(char, "They look pretty heavy.\nI don't think I'm strong enough!");
                     char.sayFunction = function()
                     {
                        if(char1._x < char._x)
                        {
                           char1._xscale = -250;
                           char._xscale = 100;
                        }
                        else
                        {
                           char1._xscale = 250;
                           char._xscale = -100;
                        }
                        panChar = char1;
                        _root.manualSay(char1, "I can help you with those.\nI'm not doing anything else.");
                        char1.sayFunction = function()
                        {
                           panChar = char;
                           _root.popup("GameShow/BAPowerGame.swf", true, true);
                           delete this.sayFunction;
                        };
                        delete this.sayFunction;
                     };
                  };
               };
               delete clockPan.onEnterFrame;
            }
         };
      };
   };
}
function setupPowerOn()
{
   gp._alpha = 100;
   rings.gotoAndStop(2);
   powerRings._visible = false;
   if(char.avatar.checkEvent("gameshow_wonKerplunk"))
   {
      char1.talkyText = "Wow, I can't believe a little\nguy like you could win Kerplunk!";
      char2.talkyText = "What? Do you want\na medal for winning\na game show?";
      char3.talkyText = "First the clock\nand then Kerplunk.\nYou're amazing!";
   }
   else
   {
      char1.talkyText = "Phew! That was quite a workout.";
      char2.talkyText = "Maybe now something will get\ndone around here for a change.";
      char3.talkyText = "The clock is fixed? Great!";
   }
}
function winPowerGame()
{
   setupPowerOn();
   _root.closePopup();
   _root.popupClose.btnClose._visible = true;
   char.avatar.completeEvent("gameshow_fixedBAPower");
   panChar = char1;
   _root.manualSay(char1, "Phew! That was quite a workout.\nI’m supposed to appear on Kerplunk this\nafternoon but don’t think I have the energy.");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Interested in taking my place?");
      char1.sayFunction = function()
      {
         panChar = char;
         _root.manualSay(char, "Sure!");
         char.sayFunction = function()
         {
            char.avatar.getItem(kerplunkTicketNum);
            _root.pickedItem = kerplunkTicketNum;
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
            delete char.sayFunction;
         };
         delete char1.sayFunction;
      };
   };
}
function quitPowerGame()
{
   panChar = char;
   _root.takeClick._visible = false;
   _root.manualSay(char, "Maybe I'll try that\nagain later.");
}
function useKerplunkTicket()
{
   char.loadScene("KerplunkC1", 268, 1710, "GameShow");
}
baseGround = 2102;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Buenos Aires";
roomNo = 525;
var newsScreen = tv.newsScreen;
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
