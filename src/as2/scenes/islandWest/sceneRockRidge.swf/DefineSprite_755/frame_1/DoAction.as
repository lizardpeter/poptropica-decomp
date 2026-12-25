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
   if(char.avatar.checkItem(tonicsNum))
   {
      char2._visible = false;
      setGotTonics();
   }
   else if(char.avatar.checkEvent("west_sawInvisibleCustomer"))
   {
      char2._visible = false;
      setEarlStart();
   }
   else
   {
      setInvisibleCustomer();
      setEarlStart();
   }
   if(char.avatar.checkItem(costumeNum))
   {
      setGotCostume();
   }
   else if(char.avatar.checkEvent("west_gotCattle"))
   {
      setGotCattle();
   }
   else if(char.avatar.checkEvent("west_gotSaddle"))
   {
      setGotSaddle();
   }
   else if(char.avatar.checkEvent("west_gotCalf"))
   {
      setGotCalf();
   }
   else if(char.avatar.checkItem(lassoNum))
   {
      setGotLasso();
   }
   else
   {
      setCattleDriver();
   }
   setCanary();
   if(char.avatar.checkItem(keyNum))
   {
      canary.canaryKey._visible = false;
   }
   setMineExit();
   if(char.avatar.checkEvent("west_gotTulip"))
   {
      fgVector.nextFrame();
      _root.makeForeground();
   }
   else
   {
      holeExit._visible = false;
   }
   map._visible = false;
   if(char.avatar.checkEvent("west_bankRobbed"))
   {
      setRobbed();
   }
   else if(char.avatar.checkItem(badgeNum))
   {
      setHaveBadge();
   }
   else
   {
      setBankStart();
   }
   setPoster();
   setTownExits();
}
function init2()
{
}
function setTownExits()
{
   townExit1.onRelease = function()
   {
      char.avatar.FunBrain_so.data.WestMap_location = "RockRidge1";
      char.clickClipTarget(this);
   };
   townExit2.onRelease = function()
   {
      char.avatar.FunBrain_so.data.WestMap_location = "RockRidge2";
      char.clickClipTarget(this);
   };
}
function useNugget()
{
   char1.onPress();
   char1.interaction = "chat";
   char1.q3 = "I believe this should be\nenough to make a purchase.";
   char1.a3 = "Solid gold! Here, take\none of everything!";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      _root.giveTarget = char1;
      _root.pickedItem = nuggetNum;
      _root.popup("givecard.swf");
      char1.giveFunction = function()
      {
         _root.pickedItem = tonicsNum;
         char.avatar.deleteItem(nuggetNum);
         char.avatar.getItem(tonicsNum);
         _root.popup("getcard.swf");
         _root.takeClick._visible = false;
         setGotTonics();
      };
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
function setMineExit()
{
   mineExit.targetFunction = function()
   {
      _root.manualSay(char, "There's a lock\non the door.");
   };
}
function useKey()
{
   if(char._x > canaryTarget._x - 100 && char._y < canaryTarget._y)
   {
      _root.setExitClick(mineExit);
      mineExit.onRelease();
   }
   else
   {
      _root.manualSay(char, "There's nothing to\nunlock right here.");
   }
}
function setCanary()
{
   bullet._visible = false;
   canaryKey._visible = false;
   canary.t = 0;
   canary.by = canary._y;
   canary.gy = canary.by;
   canary.onEnterFrame = moveCanary;
   canary.onRollOver = _root.useArrow;
   canary.onRelease = function()
   {
      if(char.avatar.checkItem(peaGunNum))
      {
         useGun();
      }
      else
      {
         _root.manualSay(char, "I can't reach him. If\nonly I had a pea shooter!");
      }
   };
}
function moveCanary()
{
   if(char._y < this.by + 250)
   {
      this.gy = char._y - 250;
   }
   else
   {
      this.gy = this.by;
   }
   if(this._y < this.by - 1)
   {
      this.t += 1;
      this.wing1._rotation = 45 * Math.sin(this.t) - 45;
      this.wing2._rotation = -this.wing1._rotation;
   }
   else
   {
      this.wing1._rotation = this.wing2._rotation = 0;
   }
   this._y += (this.gy - this._y) / 8;
}
function useGun()
{
   if(!usedGun && !char.avatar.checkItem(keyNum))
   {
      usedGun = true;
      _root.takeClick._visible = true;
      if(char.avatar.itemFrame == "wwSpudGun")
      {
         bullet.nextFrame();
      }
      else
      {
         char.avatar.loadPart("item", "wwPeaShooter");
      }
      char.clickClipTarget(canaryTarget);
      canaryTarget.targetFunction = shootGun;
   }
   else
   {
      _root.manualSay(char, "I already have the key.\nNo need to bother the\ncanary any more.");
   }
}
function shootGun()
{
   char._xscale = -char.charScale;
   char.action("salute");
   savedObjectFire = char.avatar.item.active_obj.fire;
   delete char.avatar.item.active_obj.fire;
   savedPanMax = _root.panMax;
   _root.panMax = 20;
   panChar = canary;
   bullet.wait = 0;
   bullet.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 30)
      {
         this._visible = true;
         _root.showSound("pop", canary._x - 250, canary._y + 150, 3);
      }
      if(this.wait > 30)
      {
         this._x += 24;
         this._y += -20;
         if(this.hitTest(canary))
         {
            delete this.onEnterFrame;
            this._visible = false;
            canary.canaryKey._visible = false;
            _root.showSound("whack", canary._x, canary._y, 3);
            char.action("salute");
            dropKey();
         }
      }
   };
}
function dropKey()
{
   _root.panMax = savedPanMax;
   panChar = canaryKey;
   canaryKey._visible = true;
   canaryKey.id = "hit";
   canaryKey.item = keyNum;
   canaryKey.funcName = "itemHit";
   canaryKey.vy = 0;
   canaryKey.onEnterFrame = function()
   {
      this.vy += gravity;
      this._y += this.vy;
      this._rotation += 5;
      if(this._y >= canaryTarget._y)
      {
         delete this.onEnterFrame;
         this._y = canaryTarget._y;
         panChar = char;
         _root.takeClick._visible = false;
         char.avatar.item.active_obj.fire = savedObjectFire;
         char.avatar.loadPart("item", char.avatar.itemFrame);
      }
   };
}
function setGotTonics()
{
   char1.interaction = "phrase";
   char1.talkyText = "Nice doing business\nwith you, friend.";
}
function setEarlStart()
{
   char1.interaction = "phrase";
   if(char.avatar.checkItem(nuggetNum))
   {
      char1.talkyText = "Scram, kid. I doubt you\nhave enough to pay for\nanything I'm selling.";
   }
   else
   {
      char1.talkyText = "Scram, kid. You've got\nno money or gold, and\nyou're bad for business.";
   }
}
function setGotCostume()
{
   char3.interaction = "phrase";
   char3.talkyText = "Thanks for all your help.";
}
function setGotCattle()
{
   char3.interaction = "phrase";
   char3.talkyText = "Thanks kiddo!";
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = costumeNum;
      char.avatar.getItem(costumeNum);
      _root.popup("getcard.swf");
      setGotCostume();
   };
}
function setGotSaddle()
{
   char3.interaction = "phrase";
   char3.talkyText = "Youngster, I could use another favor.\nFive of my best cattle have wandered\noff. Return them all to my ranch,\nand you'll be rewarded nicely.";
   char.avatar.FunBrain_so.data.WestMap_corral = true;
}
function setGotCalf()
{
   char3.interaction = "phrase";
   char3.talkyText = "Thank you! She's a wild one, you must\nhave some skill. Here, take\nthis old saddle as a thank you.";
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.pickedItem = saddleNum;
      char.avatar.getItem(saddleNum);
      _root.popup("getcard.swf");
      char.avatar.completeEvent("west_gotSaddle");
      setGotSaddle();
      char3.onPress();
   };
}
function setGotLasso()
{
   char3.interaction = "phrase";
   char3.talkyText = "If you can find my calf, please take\nher to my ranch just west of here!\nThen come back and talk to me.";
   char.avatar.FunBrain_so.data.WestMap_trackCalf = true;
}
function setCattleDriver()
{
   char3.interaction = "chat";
   char3.q1 = "You look distressed.";
   char3.a1 = "I'm a cattle driver. I make\nmy living delivering cattle\nfrom one place to the next.";
   char3.q2 = "So what's the problem?";
   char3.a2 = "One of my calves has run\noff into the desert!";
   char3.q3 = "Can I help?";
   char3.a3 = "If you can find her, please take\nher to my ranch just west of here!\nThen come back and talk to me.";
   char3.askFunction3 = function()
   {
      delete char3.askFunction3;
      _root.takeClick._visible = true;
   };
   char3.chatFunction3 = function()
   {
      delete char3.chatFunction3;
      _root.pickedItem = lassoNum;
      char.avatar.getItem(lassoNum);
      _root.popup("getcard.swf");
      _root.takeClick._visible = false;
      setGotLasso();
   };
}
function setInvisibleCustomer()
{
   char2._alpha = 150;
   onEnterFrame = function()
   {
      if(char._x > char1._x - 350)
      {
         delete onEnterFrame;
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         panChar = char1;
         _root.manualSay(char1, "Go ahead and\ngive it a try!");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            drinkTonic();
         };
      }
   };
}
function drinkTonic()
{
   char.avatar.completeEvent("west_sawInvisibleCustomer");
   char2.avatar.newHairColor = 6927555;
   delete char2.avatar.savePartsToSO;
   char2.action("drink");
   var _loc3_ = new flash.filters.GlowFilter(16777215, 0.01, 0, 0, 0);
   char2.filters = [_loc3_];
   onEnterFrame = function() /*: 3 */
   {
      char2.avatar.newHairColor = char2.avatar.hairColor;
      wait = 0;
      onEnterFrame = function() /*: 3 */
      {
         char2._alpha -= 2.5;
         if(_root.takeClick._visible == false)
         {
            delete onEnterFrame;
            _root.takeClick._visible = true;
            _root.manualSay(char2, "This was supposed to make\nme feel lighter than air,\nnot look like air!");
            char2.sayFunction = function() /*: 3 */
            {
               char2.canRun = true;
               char2.maxSpeed = 14;
               char2.clickTarget(char2._x + 600, char2._y);
               wait = 0;
               onEnterFrame = function()
               {
                  wait++;
                  if(wait > 60)
                  {
                     delete onEnterFrame;
                     _root.takeClick._visible = false;
                     char2._visible = false;
                     panChar = char;
                  }
                  var _loc2_ = bg.attachMovie("Dust", "dust" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
                  _loc2_.xVel = Math.random() * 4 - 2;
                  _loc2_.yVel = -Math.random() * 2 - 2;
                  _loc2_._x = char2._x + Math.random() * 20 - 10;
                  _loc2_._y = char2._y;
                  _loc2_._xscale = _loc2_._yscale = Math.random() * 50 + 50;
               };
            };
         }
      };
   };
}
function setBankStart()
{
   char4.interaction = "phrase";
   char4.talkyText = "You have my letter? Please, deliver\nit to Marshal Taylor posthaste!\nI can't speak with anybody but\na Marshal about this issue.";
}
function setHaveBadge()
{
   char4.interaction = "chat";
   char4.q2 = "I'm here.";
   char4.a2 = "Oh yes, a shiny badge.\nYou must be the Marshal.";
   char4.q3 = "That's right, I'm the\nMarshal. What can I do?";
   char4.a3 = "El Mustachio is on his\nway to rob this bank!\nPlease, catch him first!";
}
function setRobbed()
{
   bgVector.nextFrame();
   _root.makeBackground();
   nextFrame();
   char4.interaction = "phrase";
   char4.talkyText = "You're too late! Mustachio\nand his rotten gang\nhave taken everything!";
   createEmptyMovieClip("char4Checker", getNextHighestDepth());
   char4Checker.onEnterFrame = function()
   {
      if(!char4.engaged && char4.charState == "stand")
      {
         if(Math.random() * 20 < 1)
         {
            char4.action("cry");
         }
      }
   };
   if(!char.avatar.checkEvent("west_gotHideoutMap2"))
   {
      setMap();
   }
}
function setMap()
{
   map._visible = true;
   map.t = 0;
   map.onEnterFrame = function()
   {
      this.t += 0.05;
      this._rotation = 5 * Math.sin(this.t);
      if(this.hit.hitTest(char.hit))
      {
         this._visible = false;
         delete this.onEnterFrame;
         char.avatar.completeEvent("west_gotHideoutMap2");
         if(!char.avatar.checkItem(hideoutMapNum))
         {
            char.avatar.getItem(hideoutMapNum);
         }
         _root.pickedItem = hideoutMapNum;
         _root.popup("getcard.swf");
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16506827, 8213248, "casual", "leo", "wwRJEarl", "wwRJEarl", "bald", "wwRJEarl", "wwRJEarl", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16506827, 4470824, "squint", 1, "shadow2", 1, "wwMan", "wwCowgirl", "wwDeputy", 1, 1, 1, "skullCannon");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 15764267, "squint", 14, "freckles", 1, "wwCattledriver", "wwCattledriver", "wwConductor", 1, 1, 1, "wwDeputy");
   char3.avatar.nextFrame();
   char4.createNPC(50, 50, 0, 0, "specific", 1, null, 16703704, 4470824, "squint", "skiMask", "wwBanker", "franklin", "wwBanker", "wwBanker", "wwBanker", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   loadHorses(1);
}
function initHorses()
{
   horse1.setHorseLook(0, 0, 7);
}
stop();
baseGround = 2185;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Rock Ridge";
roomNo = 403;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(4);
