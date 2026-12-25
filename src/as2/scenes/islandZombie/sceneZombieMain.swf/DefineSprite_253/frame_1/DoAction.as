function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(6);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, 1, 13806194, 4536617, "open", 76, 1, 1, "mime2", "distressedmom", 14, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 7489323, "open", 62, "pmunster", "policeman", "lc_slayton", "policeman", "policeman", 1, 1, 1, "policeman");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 0, "squint", 10, "townie8", "policeman", "sponsorcityboy", "policeman", "policeman", 1, 1, 1, "policeman");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16639926, 10066329, "squint", 14, "sponsor_je", 1, "haroldmews", "shadycop", "policeman", 1, 1, 1, "policeman");
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   char5.createNPC(0, 0, 0, 0, "specific", 1, 1, 7686703, 10066329, "casual", 73, "grandpa", "policeman", "lc_slayton", "policeman", "policeman", 1, 1, 1, "policeman");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   _root.blankNPC(char6);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char6);
   if(char.avatar.checkItem(medallionNum))
   {
      setWon();
   }
   else
   {
      setDefaultDialogue();
   }
   if(!char.avatar.checkEvent("zombie_givenQuest"))
   {
      setGetQuest();
   }
   if(!char.avatar.checkItem(notebookNum) || !char.avatar.checkItem(flashlightNum))
   {
      setGetItems();
   }
   setPoliceLights();
}
function init2()
{
}
function setWon()
{
   char1.interaction = "phrase";
   char1.talkyText = "Now I'll never be able to get\nmy husband to eat his fruit!";
   char2.interaction = "phrase";
   char2.talkyText = "Amazing work in there!";
   char3.interaction = "phrase";
   char3.talkyText = "Way to use your brains!";
   char4.interaction = "phrase";
   char4.talkyText = "You've really got\nguts, kid. Well done!";
   char5.interaction = "phrase";
   char5.talkyText = "Good work. Now who's going\nto clean up this mess?";
}
function setDefaultDialogue()
{
   char1.interaction = "phrase";
   char1.talkyText = "My husband couldn’t get out\nbefore they closed the tunnels!\nI hope he’s okay...";
   char2.interaction = "phrase";
   char2.talkyText = "I heard there are hundreds of zombies\non the other side of the tunnel,\nbut I don't plan on finding out!";
   char3.interaction = "phrase";
   char3.talkyText = "Use your brains in there.";
   char4.interaction = "chat";
   char4.q1 = "What do you know\nabout these zombies?";
   char4.a1 = "Dr. Romero was working on a cure,\nbut we’ve lost touch with him.\nHe had been sending us video\nupdates from his phone.";
   char4.q2 = "What can I do?";
   char4.a2 = "You can find Dr. Romero – or, if you\ncan’t find him, find his cell phone.\nIt has all his research on it.";
   char4.q3 = "Anything else I\nneed to know?";
   char4.a3 = "Use that clue notebook to take note\nof anything that might help. I’ve\nwritten down Dr. Romero’s address\nand phone number for you.";
   char5.interaction = "phrase";
   char5.talkyText = "Zombies, man... I’m\ntoo old for this–";
}
function setGetQuest()
{
   char4._x = char4.targetX = -50;
   char3.talkyText = "No one allowed through.\nThe island is under quarantine\ndue to the zombie outbreak.";
   char5.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete this.targetFunction;
   };
   char5.sayFunction = function()
   {
      delete this.sayFunction;
      char4.clickClipTarget(char4Target);
   };
   char4.reachedTargetFunction = function()
   {
      startQuestDialogue();
   };
}
function startQuestDialogue()
{
   char._xscale = char.charScale;
   char2._xscale = char2.charScale;
   char3._xscale = char3.charScale;
   char5._xscale = char5.charScale;
   panChar = char4;
   _root.manualSay(char4, "I’ve got a police force full of cowards!\nIs there no one here brave enough\nto tangle with a few zombies!?");
   char4.sayFunction = function()
   {
      _root.manualSay(char5, "I’m three days from retirement!");
      char5.sayFunction = function()
      {
         delete char5.sayFunction;
         _root.manualSay(char4, "Well, what about you?\nHave you got the guts?");
         char4.sayFunction = function()
         {
            delete char4.sayFunction;
            panChar = char;
            _root.manualSay(char, "Who? Me?");
            char.sayFunction = function()
            {
               delete char.sayFunction;
               _root.takeClick._visible = false;
               char4.onPress();
            };
         };
      };
   };
}
function setGetItems()
{
   tunnelExit.onRelease = function()
   {
      _root.manualSay(char, "Perhaps I should get\nmore information before\ngoing in there.");
   };
   char4.a3 = "Use this clue notebook to take note\nof anything that might help. I’ve\nwritten down Dr. Romero’s address\nand phone number for you.";
   char4.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      char4.sayFunction = function()
      {
         _root.manualSay(char4, "You'll also need this flashlight.");
         char4.sayFunction = function()
         {
            _root.pickedItem = notebookNum;
            _root.popup("getcard.swf");
            getFunction = function()
            {
               delete getFunction;
               _root.pickedItem = flashlightNum;
               _root.popup("getcard.swf");
               delete char4.askFunction3;
               delete char4.sayFunction;
               char.avatar.completeEvent("zombie_givenQuest");
               char.avatar.getItem(notebookNum);
               char.avatar.getItem(flashlightNum);
               tunnelExit.onRelease = function()
               {
                  char.clickClipTarget(this);
               };
               _root.takeClick._visible = false;
               setDefaultDialogue();
               getFunction = function()
               {
                  delete getFunction;
                  _root.popup("Zombie/intro.swf");
               };
            };
         };
      };
   };
}
function setPoliceLights()
{
   darkOverlay.policeLights.t = 0;
   darkOverlay.policeLights.onEnterFrame = function()
   {
      this.t += 0.2;
      this._xscale = 100 * Math.sin(this.t);
      darkOverlay.stopLight._visible = this._xscale > 0;
      darkOverlay.spotlight._rotation = 60 * Math.sin(this.t / 8);
   };
}
baseGround = 1408;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 738;
notebookNum = 706;
pamphletNum = 707;
mapNum = 708;
flashlightNum = 709;
carKeysNum = 710;
subwayPassNum = 711;
energyBoostNum = 712;
boltCuttersNum = 713;
lightBulbNum = 714;
cameraNum = 715;
keycardNum = 716;
cellPhoneNum = 717;
coffeeNum = 718;
blueberriesNum = 719;
medicalGunNum = 720;
superAntidote = 721;
medallionNum = 1032;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
