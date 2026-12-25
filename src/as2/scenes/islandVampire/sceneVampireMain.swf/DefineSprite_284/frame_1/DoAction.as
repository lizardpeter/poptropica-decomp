function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 7489066, "squint", 19, "VCkatyasMom", 1, 1, "VCkatyasMom", "VCkatyasMom", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, "undefined", 16441545, 10066329, "squint", 14, "scuffMarks", "VCvillager3", 1, "VCvillager3", "SRmom", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16777215, 0, "squint", "astroGuard1", "gothGirl", 1, "VCgothBoy", "VCgothBoy", 3, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16777215, 0, "squint", 19, "gothGirl", 1, "VCgothGirl", "VCgothGirl", "VCgothGirl", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 4470824, "squint", "wwAnnie", "sponsorCWMB2", 1, 43, "VCcashier", "VCcashier", 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char5.isMasked = true;
   char5.setMask(cashierMask);
   char6.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 10066329, "squint", "VCvillager1", "sponsor_JE", "VCvillager1", 1, "VCvillager1", "VCvillager1", 1, "sponsorNannyMcPhee", 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16703704, 5257770, "squint", "astroKing", "wwMarshal", 1, "VCvillager2", "VCvillage2", "SRmom", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   _root.blankNPC(char8);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char8);
   if(char.avatar.checkItem(medalNum))
   {
      setWon();
   }
   else
   {
      setStart();
   }
   setCinemaClick();
   setBulbs();
   setClock();
   if(char.avatar.checkEvent("vampire_shotCannon0"))
   {
      setCannonHole();
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      commonExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      cliffExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      blimpExit.onRelease = function()
      {
         _root.popup("travelmap.swf");
      };
   }
}
function init2()
{
   setWaitForLightning();
}
function setWaitForLightning()
{
   createEmptyMovieClip("lightningWait", getNextHighestDepth());
   lightningWait.onEnterFrame = function()
   {
      if(char._x > 1800)
      {
         delete this.onEnterFrame;
         char.speed = 0;
         char.mouseFollow = false;
         char.airControl = false;
         char.vSpeed = -7;
         sharedContent.startLightning();
         doRandomLightning = true;
      }
   };
}
function setStart()
{
   if(!char.avatar.checkEvent("vampire_talkedToMother"))
   {
      char1.targetFunction = function()
      {
         delete this.targetFunction;
         delete char1Checker.onEnterFrame;
         _root.takeClick._visible = true;
         showingIntro = true;
         char.avatar.completeEvent("vampire_talkedToMother");
      };
      createEmptyMovieClip("char1Checker", getNextHighestDepth());
      char1Checker.onEnterFrame = function()
      {
         if(char._x > char1._x + 100)
         {
            char1.onPress();
            _root.takeClick._visible = true;
         }
      };
   }
   char1.interaction = "phrase";
   char1.talkyText = "My darling Katya is missing!\nOh, she and her boyfriend\nare nowhere to be found.";
   char1.sayFunction = function()
   {
      if(showingIntro)
      {
         showingIntro = false;
         char1.sayFunction = sayYouWillHelp;
         _root.takeClick._visible = false;
         _root.popup("Vampire/intro.swf");
         _root.closePopupFunction = function()
         {
            delete _root.closePopupFunction;
            sayYouWillHelp();
         };
      }
      else
      {
         sayYouWillHelp();
      }
   };
   createEmptyMovieClip("char1CryChecker", getNextHighestDepth());
   char1CryChecker.onEnterFrame = function()
   {
      if(!char1.engaged && char1.charState != "action")
      {
         if(Math.random() < 0.3)
         {
            char1.action("grief");
         }
         else
         {
            char1.action("cry");
         }
      }
   };
   char2.interaction = "chat";
   char2.q2 = "What's going on?";
   char2.a2 = "You haven’t seen Katya and\nChristopher, have you?";
   char2.q3 = "I’m afraid not.\nWho are they?";
   char2.a3 = "Two teenage lovebirds.\nThey’ve gone missing.";
   char3.interaction = "phrase";
   char3.talkyText = "I guess I should probably be\nlooking for Katya and\nChristopher, but I really want\nto see this movie again.";
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char3, "I'm waiting for\nthe next showing.");
   };
   char3.action("think");
   char4.interaction = "phrase";
   char4.talkyText = "I wish my boyfriend was a\nvampire. They’re so romantic!";
   char5.interaction = "phrase";
   char5.talkyText = "These kids love this\nvampire stuff. Ticket\nsales have been great!";
   char5.onPress = function()
   {
      char.clickClipTarget(char5Target);
   };
   char5Target.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char5, char5.talkyText);
   };
   char6.interaction = "phrase";
   char6.talkyText = "Katya and Christopher are\njust crazy about vampires.\nI suspect they’ve gone to Bram’s\ncastle to see one in person.";
   char6.sayFunction = function()
   {
      sharedContent.startLightning();
   };
   char7.interaction = "phrase";
   char7.talkyText = "Those dumb kids know they’re\nnot allowed anywhere near\nBram’s castle, but I guess their\ncuriosity got the best of them.";
}
function sayYouWillHelp()
{
   _root.manualSay(char, "I'm here to help.\nI'll see if I can\nfind your daughter.");
}
function setCinemaClick()
{
   cinemaClick.onRollOver = _root.useArrow;
   cinemaClick.onRelease = function()
   {
      _root.manualSay(char, "I don't have time\nto watch a movie.\nI need to find Katya!");
   };
   if(char.avatar.checkItem(medalNum))
   {
      cinemaClick.onRelease = function()
      {
         _root.manualSay(char, "I've had enough\nof vampires, thanks.");
      };
   }
}
function setBulbs()
{
   for(i = 0; i <= 23; i++)
   {
      bulb = this["bulb" + i];
      bulb.t = i;
      bulb.onEnterFrame = animateBulb;
   }
}
function animateBulb()
{
   this.t += 1;
   if(this.t > 5)
   {
      this.t -= 5;
      this.play();
   }
}
function setClock()
{
   var _loc1_ = new Date();
   minutes = _loc1_.getMinutes();
   hours = _loc1_.getHours() + minutes / 60;
   minuteHand._rotation = 360 * (minutes / 60);
   hourHand._rotation = 360 * (hours / 12);
}
function setWon()
{
   char1.interaction = "phrase";
   char1.talkyText = "Katya is safe thanks to you!";
   char2.interaction = "phrase";
   char2.talkyText = "Thanks for helping our village.";
   char3.interaction = "phrase";
   char3.talkyText = "When is this show\ngoing to start!?";
   char3.action("think");
   char4.interaction = "phrase";
   char4.talkyText = "I wish my boyfriend was a\nvampire. They’re so romantic!";
   char5.interaction = "phrase";
   char5.talkyText = "These kids love this\nvampire stuff. Ticket\nsales have been great!";
   char5.onPress = function()
   {
      char.clickClipTarget(char5Target);
   };
   char5Target.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char5, char5.talkyText);
   };
   char6.interaction = "phrase";
   char6.talkyText = "We'll never have to worry\nabout Count Bram again!";
   char7.interaction = "phrase";
   char7.talkyText = "Count Bram is gone, but\nI'm sure those kids will find\nother ways to get into trouble.";
}
function setCannonHole()
{
   bgVector.nextFrame();
   _root.makeBackground();
   char7.interaction = "phrase";
   char7.talkyText = "Look at that! Someone\nshot a cannonball right\nthrough my roof!";
}
baseGround = 1230;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 605;
doRandomLightning = false;
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
