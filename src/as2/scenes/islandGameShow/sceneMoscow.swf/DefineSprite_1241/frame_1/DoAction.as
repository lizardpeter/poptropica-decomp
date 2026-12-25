function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3]);
   _root.loadSceneChars(2);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 6492947, "0x0x999999", "squint", 1, 1, "GSrGuard", 1, "GSrGuardx", 1, 1, 1, 1, 1);
   char1._xscale = char1._yscale = char1.charScale = 175;
   sharedContent.setFloatingHands(char1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "norm", 13806194, 0, "squint", 1, 1, "GSbrainHost", 1, "GSbrainHost", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.convertToBitmap(helicopter.vectorArt, true);
   panControl = new PanControl(this);
   masterMind = new MasterMind(this);
   if(char.avatar.checkEvent("gameshow_didMoscow"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thanks for your help!";
      char2._visible = true;
      helicopter._visible = true;
      helicopter.blade._visible = false;
   }
   else
   {
      char1.interaction = "chat";
      char1.q1 = "You look worried.";
      char1.a1 = "My boss can't land on the roof until\nI signal the all-clear!";
      char1.q2 = "So what's the problem?";
      char1.a2 = "I got hit in the head by an icicle.\nI can't remember the code!";
      char1.q3 = "Can I help?";
      char1.a3 = "I'd recognize the code if I saw it.\nTry to guess the code and I’ll tell you\nwhether you've got it right.";
      char1.askFunction3 = function()
      {
         _root.takeClick._visible = true;
      };
      char1.chatFunction3 = startMasterMind;
      char2._visible = false;
      helicopter._visible = false;
   }
   if(char.avatar.checkItem(brainiacsTicketNum))
   {
      if(char.avatar.checkEvent("gameshow_wonBrainiacs") == true)
      {
         char2.interaction = "phrase";
         char2.talkyText = "You really are a brainiac!";
      }
      else
      {
         char2.interaction = "phrase";
         char2.talkyText = "Use the ticket to compete in\nthe Brainiacs gameshow!";
      }
   }
   else
   {
      char2.interaction = "phrase";
      char2.talkyText = "Impressive work, for a human. I'll\nsee you on Brainiacs!";
      char2.sayFunction = getBrainiacsTicket;
   }
}
function init2()
{
}
function startMasterMind()
{
   _root.popup("GameShow/masterMindInstructions.swf", true, true, true);
   _root.takeClick._visible = false;
   masterMind.startGame();
   char1.interaction = "phrase";
   char1.talkyText = "Click the windows to change your\nguess of the code. Then turn\nthe handle to see if its correct.";
}
function getBrainiacsTicket()
{
   char.avatar.getItem(brainiacsTicketNum);
   _root.pickedItem = brainiacsTicketNum;
   _root.popup("getcard.swf");
   char2.interaction = "phrase";
   char2.talkyText = "Use the ticket to compete in\nthe Brainiacs gameshow!";
   char2.sayFunction = null;
}
function useBrainiacsTicket()
{
   char.loadScene("Brainiacs");
}
function doMasterMindWin()
{
   delete masterMind;
   helicopter._visible = true;
   helicopter.by = helicopter._y;
   helicopter.vy = 0;
   helicopter.ay = 0;
   helicopter._y -= 600;
   char.avatar.completeEvent("gameshow_didMoscow");
   char1.interaction = "phrase";
   char1.talkyText = "Thanks for your help!";
   delete char1.sayFunction;
   panChar = char2;
   helicopter.onEnterFrame = function()
   {
      this.ay = (this.by - this._y) / 20;
      if(this.ay > 2)
      {
         this.ay = 2;
      }
      this.vy += this.ay;
      this.vy *= 0.7;
      this._y += this.vy;
      if(this._y > this.by - 1)
      {
         panChar = char;
         _root.takeClick._visible = false;
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 10)
            {
               delete this.onEnterFrame;
               this._y = this.by;
               this.blade._visible = false;
               char2._visible = true;
            }
         };
      }
   };
}
baseGround = 2268;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 523;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var masterMind;
var panControl;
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
