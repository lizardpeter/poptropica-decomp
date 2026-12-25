function loadHorses(char_cnt)
{
   if(train._visible && char.avatar.checkEvent("west_fixedClock"))
   {
      train.loadMovie("scenes/islandWest/assets/train.swf");
   }
   else
   {
      train._visible = false;
   }
   var numHorses = char_cnt;
   var Horses = new Array();
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = undefined;
   for(var _loc2_ = 1; _loc2_ <= numHorses; _loc2_++)
   {
      _loc3_ = this["horse" + _loc2_];
      Horses.push(_loc3_);
      _loc4_.loadClip("scenes/islandWest/assets/horse.swf", _loc3_);
   }
   this.createEmptyMovieClip("horseLoadCheck", getNextHighestDepth());
   horseLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < Horses.length; _loc2_++)
      {
         if(Horses[_loc2_].loadingFinished)
         {
            Horses[_loc2_].createNPC(0, 0, 0, 0);
            Horses[_loc2_].avatar.nextFrame();
            Horses[_loc2_].char._visible = false;
            Horses[_loc2_].nextFrame();
            Horses[_loc2_] = null;
            numHorses--;
         }
      }
      if(numHorses == 0 && (train.loadingFinished || !train._visible))
      {
         delete this.onEnterFrame;
         loadHorse();
      }
   };
}
function loadHorse()
{
   char.isChar = true;
   delete char.onPress;
   delete char.onRollOver;
   this.cookie = char.avatar.FunBrain_so.data;
   if(!cookie.userData)
   {
      cookie.userData = new Object();
   }
   if(!cookie.userData.horseData)
   {
      cookie.userData.horseData = new Object();
      cookie.userData.horseData.inHorse = false;
      cookie.userData.horseData.horseScene = "WestMain";
      cookie.userData.horseData.horseX = 4820;
      cookie.userData.horseData.horseY = 1238;
   }
   if(cookie.userData.horseData.inHorse)
   {
      horse._x = cookie[_root.desc + "xPos"];
      horse._y = cookie[_root.desc + "yPos"];
   }
   else if(cookie.userData.horseData.horseScene == _root.desc)
   {
      horse._x = cookie.userData.horseData.horseX;
      horse._y = cookie.userData.horseData.horseY;
   }
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("scenes/islandWest/assets/horse.swf", horse);
   horseLoadCheck.onEnterFrame = function()
   {
      if(horse.loadingFinished)
      {
         delete this.onEnterFrame;
         initHorse();
      }
   };
}
function initHorse()
{
   initHorses();
   horse.createBackPlayer();
   horse.avatar.nextFrame();
   horse.char._visible = false;
   delete horse.onRollOver;
   delete horse.onPress;
   if(cookie.userData.horseData.inHorse)
   {
      savedInit = init;
      init = function()
      {
         savedInit();
         horse._xscale = horse.charScale * cookie.dir;
         horse.avatar.enterHorse();
      };
   }
   else if(cookie.userData.horseData.horseScene != _root.desc)
   {
      horse._visible = false;
      horsePlatform.id = null;
   }
   _root.nextFrame();
}
function callHorse()
{
   _root.takeClick._visible = true;
   char.avatar.loadPart("item", "wwWhistle");
   char.action("sing");
   horseLoadCheck.onEnterFrame = function()
   {
      if(char.charState != "action")
      {
         delete this.onEnterFrame;
         char.avatar.loadPart("item", char.avatar.itemFrame);
         _root.takeClick._visible = false;
         horse._visible = true;
         horsePlatform.id = "hit";
         horse.clickClipTarget(player);
         player.clickClipTarget(horse);
         cookie.userData.horseData.horseScene = _root.desc;
         cookie.userData.horseData.horseX = Math.round(horse._x);
         cookie.userData.horseData.horseY = Math.round(horse._y);
      }
   };
}
function redefineSendSceneVisit()
{
   savedSendSceneVisit = _root.sendSceneVisit;
   _root.sendSceneVisit = function()
   {
      if(horse._visible)
      {
         cookie.userData.horseData.horseScene = _root.desc;
         cookie.userData.horseData.horseX = Math.round(horse._x);
         cookie.userData.horseData.horseY = Math.round(horse._y);
         char.avatar.setUserField("horseData", cookie.userData.horseData);
      }
      savedSendSceneVisit();
   };
}
function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function adPrep()
{
   adRemoveHit1._xscale -= 200;
   adRemoveHit2._xscale -= 100;
   adRemoveHit1._x -= 100;
   adRemoveHit2._x -= 50;
}
function init()
{
   _root.checkNPCFriend(char5);
   setStart();
   setExits();
   setPoster();
   setTownExits();
   if(char.avatar.checkItem(portraitNum) || char.avatar.checkItem(peaGunNum))
   {
      setHavePhoto();
   }
   else if(char.avatar.checkItem(badgeNum))
   {
      setGetPhoto();
   }
   else
   {
      setNeedPhoto();
   }
   if(char.avatar.checkEvent("west_gotLetter"))
   {
      horse1._visible = false;
   }
   else
   {
      setPonyStart();
   }
   if(char.avatar.checkEvent("west_gotHorse"))
   {
      setHaveHorse();
   }
   else
   {
      setHorseStart();
   }
}
function init2()
{
}
function setTownExits()
{
   exitLeft.onRelease = function()
   {
      char.avatar.FunBrain_so.data.WestMap_location = "WestMain1";
      char.clickClipTarget(this);
   };
   exitRight.onRelease = function()
   {
      char.avatar.FunBrain_so.data.WestMap_location = "WestMain2";
      char.clickClipTarget(this);
   };
}
function setPoster()
{
   poster.onRollOver = _root.useArrow;
   poster.onRelease = function()
   {
      _root.popup("West/wantedPosters.swf", true);
   };
}
function setNeedPhoto()
{
   char3.interaction = "chat";
   char3.q1 = "How's business?";
   char3.a1 = "Terrible! Ain't no one worth\ntaking a photograph of in this\ndanged one-horse town.";
   char3.q2 = "How about taking a snapshot\nof my gorgeous face?";
   char3.a2 = "You? You're not worth wasting\na plate on, whippersnapper.";
   char3.q3 = "That's not fair,\nI want a photo!";
   char3.a3 = "I tell you what - you go\nout and make something of\nyourself, young'n, and maybe\nI'll take a photo of you.";
}
function setGetPhoto()
{
   char3.interaction = "chat";
   char3.q3 = "I'm here for my portrait.";
   char3.a3 = "Sure thing, Marshal!";
   char3.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.popup("West/photography.swf", true, true);
      };
   };
}
function winPhoto()
{
   getPhoto();
   _root.popupClose.btnClose.onRelease();
}
function losePhoto(tooBlury)
{
   if(tooBlurry)
   {
      _root.manualSay(char3, "This photo won't work,\nit's much too blurry!");
   }
   else
   {
      _root.manualSay(char3, "This portrait is no\ngood. You're not centered\nin the picture!");
   }
   _root.popupClose.btnClose.onRelease();
}
function getPhoto()
{
   _root.takeClick._visible = true;
   _root.manualSay(char3, "Perfect!");
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      char.avatar.getItem(portraitNum);
      _root.pickedItem = portraitNum;
      _root.popup("getcard.swf");
      _root.takeClick._visible = false;
   };
   setHavePhoto();
}
function setHavePhoto()
{
   char3.interaction = "phrase";
   char3.talkyText = "Hope you like your\nportrait, Marshal.";
}
function setExits()
{
   exitLeft._x += 50;
   exitRight._x -= 50;
   exitRight.targetFunction = exitLeft.targetFunction = function()
   {
      if(char.avatar.inHorse && char.avatar.checkEvent("west_gotLetter"))
      {
         char.exitRoom(this);
      }
      else
      {
         if(this == exitLeft)
         {
            char._xscale = -char.charScale;
         }
         else
         {
            char._xscale = char.charScale;
         }
         if(!char.avatar.inHorse)
         {
            _root.manualSay(char, "The sun is scorching!\nI'd never make it through\nthe desert without a horse.");
         }
         else
         {
            _root.manualSay(char, "Perhaps I should see if\nI can help that exhausted\nrider before I head out.");
         }
      }
   };
}
function setPonyStart()
{
   horse1.interaction = "chat";
   horse1.q1 = "That horse of yours\nlooks exhausted.";
   horse1.a1 = "She can't take another step.\nWe've been riding for days.";
   horse1.q2 = "Why?";
   horse1.a2 = "I'm a Pony Express rider. I deliver\nmail from back East out here\nto the wild, untamed West.";
   horse1.q3 = "Can I help?";
   horse1.a3 = "I've got a letter for the legendary\nMarshal Flint Taylor in Diamond Plains,\nbut I don't reckon you'll get very\nfar without a steed of your own.";
}
function setHaveHorse()
{
   char4.interaction = "phrase";
   char4.talkyText = "I'll be darned - you did it!\nThat's some impressive riding,\ncowpoke. He's all yours.";
   horse1.q3 = "I got a horse. Can I\nhelp deliver that letter?";
   horse1.a3 = "If'n you can get this to\nMarshal Taylor in Diamond Plains,\nI'd be much obliged.";
   horse1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   horse1.chatFunction3 = function()
   {
      _root.takeClick._visible = false;
      _root.pickedItem = letterNum;
      char.avatar.completeEvent("west_gotLetter");
      char.avatar.getItem(letterNum);
      _root.popup("getcard.swf");
      horse1.interaction = "phrase";
      horse1.talkyText = "Thanks. You'll find Marshal\nTaylor in Diamond Plains.";
   };
}
function setHorseStart()
{
   horse.avatar.Saddle.hit._visible = false;
   char4._xscale = -char4.charScale;
   createEmptyMovieClip("char4Check", getNextHighestDepth());
   char4Check.onEnterFrame = function()
   {
      if(Math.abs(char._x - char4._x) < 300)
      {
         delete this.onEnterFrame;
         _root.manualSay(char4, "C'mon Elmer, settle, settle!");
         char4.engaged = false;
         horse.action("rearUp");
      }
   };
   char4.targetFunction = function()
   {
      _root.hideSay(char4);
      delete char4.targetFunction;
   };
   char4.interaction = "chat";
   char4.q1 = "What are you doing?";
   char4.a1 = "Trying to calm\nthis here horse.";
   char4.q2 = "Looks like you're\nhaving some trouble.";
   char4.a2 = "This dang horse is\ncrazier than a rattlesnake\nat a square dance.";
   char4.q3 = "I bet I can tame him.";
   char4.a3 = "Tell you what: you tame him, he's\nyours. Otherwise, it's off to the\nglue factory for old Elmer here.";
   char4.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char4.chatFunction3 = function()
   {
      horse.avatar.gotoAndPlay("stand");
      char.clickClipTarget(horsePlatform);
      horse.avatar.Saddle.hit._visible = true;
      horse.avatar.Saddle.hit.onRelease = function()
      {
         char.clickClipTarget(horsePlatform);
      };
      horsePlatform.targetFunction = function()
      {
         _root.takeClick._visible = false;
         _root.popup("West/rodeo.swf", true, true, true);
      };
   };
}
function setStart()
{
   char1.action("hammer");
   char1.interaction = "chat";
   char1.q1 = "Who's El Mustachio Grande?";
   char1.a1 = "The leader of the infamous Grande gang!\nHe's one bad dude - mean enough to steal\na coin off a dead man's eyes.";
   char1.q2 = "What's the Grande gang?";
   char1.a2 = "Bunch of bank robbers, horse\nthieves, scoundrels, gamblers and\ngood-for-nothing bandits. They\nterrorize this whole region.";
   char1.q3 = "Anything I can do?";
   char1.a3 = "Yeah - steer clear! You don't\nwant to run into those guys!";
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      this.Static = false;
      this.maxRight = this._x + 200;
      this.maxLeft = this._x;
   };
   char2.interaction = "chat";
   char2.q3 = "You look lost.";
   char2.a3 = "I'm trying to get to California,\nbut I'm not having much luck without\na train! This town needs a\nworking train station.";
}
function loseRodeo()
{
   char.clickClipTarget(horse);
   _root.manualSay(char4, "Ha! Looks like Elmer\nshowed you who was boss!");
}
function winRodeo()
{
   _root.takeClick._visible = true;
   horse.avatar.gotoAndPlay("stand");
   setHaveHorse();
   char4.onPress();
   horse.avatar.Saddle.hit.onRelease = horse.avatar.clickHorse;
   char4.sayFunction = function()
   {
      _root.manualSay(char4, "Any time you two get separated,\ngive this whistle a toot and\nhe'll come a-runnin'.");
      char4.sayFunction = function()
      {
         delete char4.sayFunction;
         _root.pickedItem = whistleNum;
         char.avatar.getItem(whistleNum);
         _root.popup("getcard.swf");
         char.avatar.completeEvent("west_gotHorse");
         _root.takeClick._visible = false;
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16441545, 10066329, "squint", "skiMask", "mustache2", 1, "wwMan", "wwMan", "wwPonyExpress", 1, 1, 1, "skullCannon");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 16362007, "squint", "wwPrettyWoman", "wwPrettyWoman", 1, 1, "wwPrettyWoman", "wwPrettyWoman", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 13806194, 4470824, "open", "teethGrin1", "wwPhoto", "wwPhoto", "wwPhoto", "wwPhoto", "wwPhoto", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 9531728, 0, "squint", 2, 1, 1, "wwRancher", "wwRancher", 3, 1, "promoWWmemOnly", 1, "wwDeputy");
   char4.avatar.nextFrame();
   _root.blankNPC(char5);
   loadHorses(2);
}
function initHorses()
{
   look1 = "0,8084542,0,6441265,72,open,1,wwPonyExpressB,4,wwPonyExpressB,wwPonyExpressB,van,1,1,1,wwPonyExpress,wwPonyExpress,none:";
   horse1.setHorseLook(300, 300, 2, look1);
   horse2.setHorseLook(200, 200, 8);
   horse1.isMasked = false;
   horse2.shrink(60);
}
baseGround = 1238;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 400;
var char = player;
redefineSendSceneVisit();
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
loadTumbleweed();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
