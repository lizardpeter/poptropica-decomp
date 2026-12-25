function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 10066329, "casual", "ooh", "beardMed1", "old", "lewis", "hobo", "wwPhoto", 1, "mallet", "clerk", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
}
function init2()
{
   if(!char.avatar.checkEvent("ghost_spokenToEngraver") && !char.avatar.checkEvent("ghost_shownRingToEngraver"))
   {
      Char1Phrase();
   }
   else if(!char.avatar.checkEvent("ghost_shownRingToEngraver"))
   {
      Char1Chat();
   }
   else
   {
      Char1Chat2();
   }
}
function Char1Phrase()
{
   char1.interaction = "phrase";
   char1.talkyText = "Oh! I wasn't expecting a\ncustomer so late in the day.";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "Is it some engraving\nyou need done?");
      _root.camera.scene.char1.sayFunction = function()
      {
         _root.manualSay(char, "No, I'm just\nhaving a look around.");
         _root.camera.scene.char.sayFunction = function()
         {
            _root.manualSay(char1, "If there's any work\nI can do for you,\njust come back.");
            _root.camera.scene.char1.sayFunction = function()
            {
               _root.manualSay(char1, "I engrave all sorts of things,\nnot just headstones.");
               _root.camera.scene.char1.sayFunction = function()
               {
                  delete _root.camera.scene.char1.sayFunction;
                  delete _root.camera.scene.char.sayFunction;
                  delete _root.camera.scene.char1.targetFunction;
                  char.avatar.completeEvent("ghost_spokenToEngraver");
                  _root.takeClick._visible = false;
                  Char1Chat();
               };
            };
         };
      };
   };
}
function useRing()
{
   if(!char.avatar.checkEvent("ghost_shownRingToEngraver"))
   {
      Char1Phrase2();
      char1.onPress();
   }
}
function Char1Phrase2()
{
   char1.interaction = "phrase";
   char1.talkyText = "I remember this piece.\nIt wasn't enough to sway\nFiona's heart.";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "At least Mr. Flatbottom has had\nhis job to occupy him.");
      _root.camera.scene.char1.sayFunction = function()
      {
         _root.manualSay(char, "What is his job?");
         _root.camera.scene.char.sayFunction = function()
         {
            _root.manualSay(char1, "If you want the whole story,\ngo to the newspaper archives\nand look up August 18, 1929.");
            delete _root.camera.scene.char1.sayFunction;
            delete _root.camera.scene.char.sayFunction;
            delete _root.camera.scene.char1.targetFunction;
            _root.takeClick._visible = false;
            _root.camera.scene.char.avatar.completeEvent("ghost_shownRingToEngraver");
            Char1Chat2();
         };
      };
   };
}
function Char1Chat()
{
   _root.camera.scene.char1.interaction = "chat";
   _root.camera.scene.char1.q1 = "What else can you engrave?";
   _root.camera.scene.char1.a1 = "Oh, just about anything!\nEven jewelry such as rings.";
   _root.camera.scene.char1.q2 = "How long have you been\nengraving headstones?";
   _root.camera.scene.char1.a2 = "Well let's see here,\nhmm...\n I don't think I remember!";
   _root.camera.scene.char1.q3 = "Have you seen any\nghosts around here?";
   _root.camera.scene.char1.a3 = "I am usually quite busy in my shop\nbut that feller out there with\nthe tin foil hat insists that he hears them.";
}
function Char1Chat2()
{
   _root.camera.scene.char1.interaction = "chat";
   _root.camera.scene.char1.q1 = "What was that date again?";
   _root.camera.scene.char1.a1 = "August 18, 1929.\nLook that up in the\nnewspaper archives.";
   _root.camera.scene.char1.q2 = "How long have you been\nengraving headstones?";
   _root.camera.scene.char1.a2 = "Well let's see here,\nhmm...\n I don't think I remember!";
   _root.camera.scene.char1.q3 = "Have you seen any\nghosts around here?";
   _root.camera.scene.char1.a3 = "I am usually quite busy in my shop\nbut that feller out there with\nthe tin foil hat insists that he hears them.";
}
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
baseGround = 477;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
