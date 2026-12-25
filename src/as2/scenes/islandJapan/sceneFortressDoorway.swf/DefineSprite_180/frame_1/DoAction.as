function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 0, "open", "MTHfemWar", "MTHFemWar", 1, "MTHfemWar", "MTHfemWar", "MTHfemWar", "MTHfemWar", "MTHfemWar", "MTHfemWar", "MTHfemWar");
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   shogunPoster1.onRelease = shogunPoster2.onRelease = function()
   {
      zoomArea = this;
      _root.popup("Japan/zoomIn.swf", true);
   };
   if(char.avatar.checkEvent("japan_ninjaTrained"))
   {
      setCliffExit();
      cliffFace._visible = false;
   }
   else if(char.avatar.checkEvent("japan_finalTraining"))
   {
      cliffExit._visible = false;
      cliffFace.onRollOver = _root.useArrow;
      cliffFace.onRelease = function()
      {
         _root.manualSay(char, "Basho said to return to\nhim for my final training.");
      };
   }
   else
   {
      cliffExit._visible = false;
      cliffFace.onRollOver = _root.useArrow;
      cliffFace.onRelease = function()
      {
         _root.manualSay(char, "I'd need claws like\na mountain lion's to\nclimb that!");
      };
   }
   if(char.avatar.checkEvent("japan_ninjaTrained"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Good luck --\nyou'll need it!";
   }
   else
   {
      char1.interaction = "chat";
      char1.q1 = "What are you\ndoing here?";
      char1.a1 = "I heard someone yelling\nfor help from the fortress.\nI can’t find a way in.";
      char1.q2 = "There must be\na way in.";
      char1.a2 = "They say the legendary\nninja master once climbed the\ncliff face to break into the\nfortress.";
      char1.q3 = "Ninja master! Where\ncan I find him?";
      char1.a3 = "No one’s seen the ninja\nmaster for many years...";
   }
   if(char.avatar.checkItem(parchmentNum))
   {
      parchment._visible = false;
   }
   else
   {
      parchment._visible = false;
      parchment.funcName = "itemHit";
      parchment.item = parchmentNum;
      parchment.id = "hit";
      parchment.onEnterFrame = parchmentEF;
   }
   fortressDoor.onRollOver = _root.useArrow;
   fortressDoor.onRelease = function()
   {
      _root.manualSay(char, "I'm not getting through\nthat door.");
   };
}
function init2()
{
}
function setCliffExit()
{
   if(char.avatar.checkEvent("japan_WonDragonBattle"))
   {
      cliffExit.targetFunction = function()
      {
         _root.manualSay(char, "My work here is finished.");
      };
   }
   else if(char.avatar.checkEvent("japan_startedLevel2"))
   {
      cliffExit.targetFunction = function()
      {
         _root.popup("Japan/levelSelect.swf", true);
      };
   }
}
function parchmentEF()
{
   if(char._x > 1550)
   {
      this._visible = true;
      this.play();
      delete this.onEnterFrame;
   }
}
baseGround = 1602;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fortress Doorway";
roomNo = 453;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
