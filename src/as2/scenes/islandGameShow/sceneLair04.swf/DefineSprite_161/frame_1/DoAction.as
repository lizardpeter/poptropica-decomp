function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5987163, "squint", "astroGuard1", "magician", "nateG", "MTeiffel", "SS", "SS", 1, 1, "labCoat", 1);
   char1.avatar.nextFrame();
   char1._visible = false;
   _root.nextFrame();
}
function init()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank you! Now we can\nstart working towards\na brighter future.";
}
function init2()
{
   if(!char.avatar.checkItem(medalNum))
   {
      holmes.init();
      homes.mouthOffsetY = -5;
      panChar = holmesTarget;
      _root.takeClick._visible = true;
      _root.manualSay(holmes, "Stay back!");
      holmes.sayFunction = function()
      {
         holmes.mouthOffsetY = 50;
         _root.manualSay(holmes, "I'm warning you!");
         holmes.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char;
            _root.takeClick._visible = false;
         };
      };
   }
   else
   {
      char1._visible = true;
      char1._x = char1.targetX = holmesTarget._x + 100;
      holmes.init();
   }
}
function useThumbDrive()
{
   if(!char.avatar.checkItem(medalNum))
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(holmesTarget);
      holmesTarget.targetFunction = function()
      {
         char._xscale = char.charScale;
         _root.manualSay(char, "Time for a little... upgrade.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = thumbDriveNum;
            _root.giveTarget = holmes;
            _root.popup("givecard.swf");
            holmes.giveFunction = function()
            {
               scrambleHolmes();
            };
         };
      };
   }
   else
   {
      _root.manualSay(char, "I already uploaded the code.");
   }
}
function scrambleHolmes()
{
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 15)
      {
         wait = 0;
         holmes.init();
         holmes.mouthOffsetY *= -1;
      }
   };
   _root.manualSay(holmes, "What's gong on!?");
   holmes.sayFunction = function()
   {
      _root.manualSay(holmes, "Stop... ayee ayee\n*beep beep beep*");
      holmes.sayFunction = function()
      {
         _root.manualSay(holmes, "@#*&@(^)#(@ (@#$&@)\n(^*#$& !&!()@#($*)%_^*");
         holmes.sayFunction = function()
         {
            _root.manualSay(holmes, "Mary had a little lamb...");
            holmes.sayFunction = function()
            {
               holmes._visible = false;
               wait = 0;
               onEnterFrame = waitForFix;
               char.action("think");
            };
         };
      };
   };
}
function waitForFix()
{
   wait++;
   if(wait > 90)
   {
      delete onEnterFrame;
      holmes.init();
      holmes.mouthOffsetY = -70;
      char.action("pop");
      char._xscale = -char.charScale;
      _root.manualSay(holmes, "Your intelligence is quite\nimpressive. Perhaps computers and\nhumans were meant to work together.");
      holmes.sayFunction = function()
      {
         _root.manualSay(holmes, "Would you like to play\na game of tic-tac-toe?");
         holmes.sayFunction = function()
         {
            _root.manualSay(char, "That sounds like fun, Holmes.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               char._xscale = char.charScale;
               panChar = char1;
               char1._visible = true;
               char1.clickTarget(char._x - 150, baseGround);
               _root.manualSay(char1, "Nice to have you\nback, Holmes.");
               char1.sayFunction = function()
               {
                  _root.manualSay(char1, "I can't thank you enough for\nyour help. Now we can look\nforward to a brighter future.");
                  char1.sayFunction = function()
                  {
                     _root.manualSay(char1, "Now I've got lots of work to do\n but please take this small\nreward before you leave.");
                     char1.sayFunction = function()
                     {
                        delete this.sayFunction;
                        char.avatar.getItem(medalNum);
                        _root.pickedItem = medalNum;
                        _root.popup("congrats.swf");
                        _root.takeClick._visible = false;
                        panChar = char;
                     };
                  };
               };
            };
         };
      };
   }
}
baseGround = 510;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Holmes Lair 4";
roomNo = 514;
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
_root.loadSceneChars(1);
