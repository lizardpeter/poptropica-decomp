function makeRandomMotes()
{
   if(Math.random() < 0.5)
   {
      return;
   }
   makeMote(Math.random() * 138, 0, Math.random() * 1 - 0.5, Math.random() * 1 + 0.5);
}
function makeMote(moteX, moteY, moteVX, moteVY) /*: 5 2 1 4 3 */
{
   mote = doorLight.createEmptyMovieClip("mote" + doorLight.getNextHighestDepth(), doorLight.getNextHighestDepth());
   mote.attachBitmap(moteBitmap, 1);
   mote._x = moteX;
   mote._y = moteY;
   mote._alpha = Math.random() * 30 + 10;
   mote.vx = moteVX;
   mote.vy = moteVY;
   mote.onEnterFrame = moveMote;
}
function moveMote()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > 227)
   {
      this.removeMovieClip();
   }
}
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
function init()
{
   if(char.avatar.checkItem(medallionNum))
   {
      setWonIsland();
   }
   else
   {
      if(char.avatar.checkItem(peaGunNum))
      {
         bgVector.nextFrame();
         _root.makeBackground();
         hit1._y = 1800;
      }
      setStart();
   }
   char.avatar.FunBrain_so.data.WestMap_location = "DiamondPlains1";
}
function init2()
{
}
function setStart()
{
   clockface.onPress = function()
   {
      if(char.avatar.checkEvent("west_fixedClock"))
      {
         _root.manualSay(char, "I need to stop Mustachio\n– the clock is ticking!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
         };
      }
      else
      {
         _root.manualSay(char, "Stopped. At least it's right twice a day!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
         };
      }
   };
   if(char.avatar.checkEvent("west_fixedClock"))
   {
      Townie6.interaction = "phrase";
      Townie6.talkyText = "Wow, the train's pulling into the station!";
      Townie6._visible = true;
      Townie4._visible = false;
   }
   else if(char.avatar.checkItem(oilNum))
   {
      Townie4._visible = false;
      onEnterFrame = function()
      {
         if(char._x < Townie6._x + 150 && char._y >= Townie6._y - 10 && char._y < Townie6._y + 100)
         {
            delete onEnterFrame;
            _root.manualSay(Townie6, "If you're going to\nthe top, be careful.\nMustachio's men sent my\nworkers a-runnin' so fast\nthat it's not finished.");
         }
      };
   }
   else
   {
      Townie6._visible = false;
   }
   Townie5.talkyText = "The clock tower isn't finished!";
   Townie1.talkyText = "The train hasn't come in months!";
   Townie3.talkyText = "El Mustachio sure is trouble!";
   Townie2.interaction = "chat";
   Townie2.q1 = "I'm looking for Marshal Taylor.";
   Townie2.a1 = "Hey, it's called the Wild\nWest for a reason. Go around\nasking questions, you're\nliable to end up hogtied.";
   Townie2.q2 = "But I have an important\nletter to deliver to him.";
   Townie2.a2 = "Don't expect much from ol'\nFlint. He just sits around\nall day, drowning his\nsorrows in root beer.";
   Townie2.q3 = "Sounds like some Marshal.";
   Townie2.a3 = "He used to be...";
   Townie4.action("hammer");
   Townie4.interaction = "chat";
   Townie4.q1 = "Are you building this\nclock tower yourself?";
   Townie4.a1 = "Looks like I am now, on account\nof El Mustachio and that good-\nfor-nothin' gang he rides with.";
   Townie4.q2 = "What happened?";
   Townie4.a2 = "They came in and robbed all\nmy workers and scared 'em\noff, so now it's up to me to\nfinish the danged thing.";
   Townie4.q3 = "Can I help?";
   Townie4.a3 = "You want to help, track down\nthat varmint El Mustachio and\nput him and his gang behind\nbars for good! ";
   if(char.avatar.checkEvent("west_fixedClock"))
   {
      Townie5.talkyText = "The clock tower is working now!";
      Townie1.talkyText = "The train has finally arrived!";
   }
   if(char.avatar.checkEvent("west_gotBadge"))
   {
      Townie2.interaction = "phrase";
      Townie2.talkyText = "So you met ol' Flint...";
   }
}
function setWonIsland()
{
   Townie2.interaction = "phrase";
   Townie1.talkyText = "You saved the town!";
   Townie2.talkyText = "You make a great Marshall!";
   Townie3.talkyText = "You caught El Mustachio!";
   Townie5.talkyText = "Great Job!";
   Townie6.talkyText = "You did it!";
   Townie4._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   Townie1.createNPC(100, 50, 0, 0, "specific", 0, "norm", 12747604, 4470824, "open", 19, 1, 1, "wwIndianGirl", "wwIndianGirl", "wwIndianGirl", "sacagawea", 1, 1, "wwIndianGirl");
   Townie2.createNPC(100, 100, 0, 0, "specific", 0, "norm", 9531728, 4470824, "squint", 18, "pBiker1", 1, "wwCowgirl", "wwCowgirl", "wwTrader", 1, 1, 1, "wwDeputy");
   Townie3.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 4470824, "squint", "astroQueen", "wwGeneicLady", 1, 1, "wwGenericLady", "wwGenericLady", 1, 1, 1, 1);
   Townie4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 15764267, "squint", 14, "beardMed1", 1, "bartholdi", 1, "wwWorker", 1, "mallet", 1, "wwWorker");
   Townie5.createNPC(50, 50, 0, 0, "specific", 1, "undefined", 16639670, 0, "squint", "rat", "skullChinaGuy2", "skullChinaMerch", "bald", "skullChinaShipSell", "skullChinaGuy1", 1, "bag", 1, "skullChinaShipSell");
   Townie6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 15764267, "squint", 14, "beardMed1", 1, "bartholdi", 1, "wwWorker", 1, "mallet", 1, "wwWorker");
   for(i = 1; i <= 6; i++)
   {
      curChar = this["Townie" + i];
      curChar.avatar.nextFrame();
      curChar.interaction = "phrase";
   }
   loadHorses(0);
}
baseGround = 1630;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Diamond Plains Left";
roomNo = 401;
var moteBitmap = new flash.display.BitmapData(2, 2, false, 4294967295.0);
doorLight.onEnterFrame = makeRandomMotes;
doorLight.setMask(doorLightMask);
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
Townie1 = char1;
Townie2 = char2;
Townie3 = char3;
Townie4 = char4;
Townie5 = char5;
Townie6 = char6;
clockface.onRollOver = _root.useArrow;
wantedposter.onRollOver = _root.useArrow;
wantedposter.onRelease = function()
{
   _root.popup("West/wantedPosters.swf", true);
};
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
