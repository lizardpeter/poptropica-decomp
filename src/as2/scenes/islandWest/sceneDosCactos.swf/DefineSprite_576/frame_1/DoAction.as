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
   setStuckCatch();
   if(char.avatar.checkItem(spudGunNum))
   {
      gotSpudGun();
   }
   else if(char.avatar.checkItem(peaGunNum))
   {
      char1.talkyText = "My momma told me not to, but I\nbrought my guns to town anyway.";
      char2.talkyText = "You eyeballin' me?";
      char3.talkyText = "I shot the last varmint who \nlooked at me like yer lookin’.";
      char4.talkyText = "This isn’t my first shooting contest,\n and it won’t be my last.";
      char6.talkyText = "You ready to enter the shooting\ncontest? Well, come on in!";
      char6.targetFunction = function()
      {
         _root.takeClick._visible = true;
         delete this.targetFunction;
      };
      char6.sayFunction = function()
      {
         _root.takeClick._visible = false;
         _root.popup("West/shootingGallery.swf", true, true);
      };
      char7._visible = false;
   }
   else
   {
      char1.talkyText = "My momma told me not to, but I\nbrought my guns to town anyway.";
      char2.talkyText = "You eyeballin' me?";
      char3.talkyText = "I shot the last varmint who \nlooked at me like yer lookin’.";
      char4.talkyText = "This isn’t my first shooting contest,\n and it won’t be my last.";
      this.onEnterFrame = function()
      {
         if(Math.abs(char._x - char6._x) < 300 && char._y > char6._y)
         {
            _root.takeClick._visible = true;
            char6.talkyText = "Step right up, step right up!\nLadies and gents, test your skill\nagainst the best in the West!";
            char6.onPress();
            char6.sayFunction = function()
            {
               char6.talkyText = "You're going to need\nsomething to shoot with before\nyou enter this contest.";
               char6.onPress();
               char6.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  delete this.sayFunction;
               };
            };
            delete this.onEnterFrame;
         }
      };
      char7._visible = false;
   }
   if(char.avatar.checkEvent("west_gotHideoutMap1"))
   {
      char5.interaction = "phrase";
      char5.talkyText = "Thanks for your help.\nYou really saved me.";
   }
   else
   {
      char5.bigHead(150);
      char5.interaction = "chat";
      char5.q1 = "That’s some noggin you got \non you, pal. What happened?";
      char5.q2 = "What do you mean?";
      char5.q3 = "Anything I can do?";
      char5.a1 = "I was swindled by that snake oil \nsalesman R.J. Earl in Rock Ridge. ";
      char5.a2 = "He sold me a tonic that was \ns’posed to increase my brain \ncapacity. Now I’m stuck with \nthis oversized cantaloupe.";
      char5.a3 = "If you can find me the rare \nblue tulip, I think it should cure me! \nI’ll make it worth your while. \nThey grow in dark, moist areas.";
   }
   setPoster();
   setTownExits();
}
function init2()
{
}
function setStuckCatch()
{
   createEmptyMovieClip("stuckCatch", getNextHighestDepth());
   stuckCatch.onEnterFrame = function()
   {
      if(char._x > wallLimit._x && char._y > platformLimit._y + 50)
      {
         char._y = platformRestart._y;
      }
      if(horse._x > wallLimit._x && horse._y > platformLimit._y + 50)
      {
         horse._y = platformRestart._y;
      }
   };
}
function setTownExits()
{
   townExit1.onRelease = function()
   {
      char.avatar.FunBrain_so.data.WestMap_location = "DosCactos1";
      char.clickClipTarget(this);
   };
   townExit2.onRelease = function()
   {
      char.avatar.FunBrain_so.data.WestMap_location = "DosCactos2";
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
function gotSpudGun()
{
   char3._visible = false;
   char7._visible = true;
   char1.talkyText = "I shoulda listened to my momma.";
   char2.talkyText = "You eyeballin' me?";
   char7.talkyText = "I'll take you up on a\nrematch anytime!";
   char4.talkyText = "I'll get you next time\njust you wait'n see.";
   char6.talkyText = "We’re all out of prizes, but\nyou’re welcome to play again!";
   char6.sayFunction = function()
   {
      _root.popup("West/shootingGallery.swf", true, true);
   };
   char7.talkyText = "I'll take you up on a\nrematch anytime!";
}
function getSpudGun()
{
   delete _root.closePopupFunction;
   char3._visible = false;
   char7._visible = true;
   if(!char.avatar.checkItem(spudGunNum))
   {
      char7.talkyText = "Not bad, youngster, not bad.\nYou deserve a sidearm that matches\nyour skills. ";
      _root.takeClick._visible = true;
      char7.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = spudGunNum;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            char.avatar.getItem(spudGunNum);
            gotSpudGun();
            _root.takeClick._visible = false;
         };
      };
      char7.onPress();
   }
}
function useTulip()
{
   if(Math.abs(char._x - char5._x) < 300)
   {
      _root.takeClick._visible = true;
      _root.pickedItem = tulipNum;
      _root.giveTarget = char5;
      _root.popup("givecard.swf");
      char5.giveFunction = function()
      {
         _root.popupClose.btnClose.onRelease();
         var counter = 150;
         char5.action("sing");
         char5.onEnterFrame = function()
         {
            if(counter > 100)
            {
               char5.bigHead(counter);
            }
            else
            {
               char5.onPress();
               delete this.onEnterFrame;
            }
            counter--;
         };
         char5.interaction = "phrase";
         char5.talkyText = "Thank you.  Here, take this scrap\n I found!  Seems like it could be\nworth something.";
         char5.sayFunction = function()
         {
            _root.takeClick._visible = false;
            char.avatar.deleteItem(tulipNum);
            char.avatar.completeEvent("west_gotHideoutMap1");
            if(!char.avatar.checkItem(hideoutMapNum))
            {
               char.avatar.getItem(hideoutMapNum);
            }
            _root.pickedItem = hideoutMapNum;
            _root.popup("getcard.swf");
            char5.interaction = "phrase";
            char5.talkyText = "Thanks for your help.\nYou really saved me.";
            delete this.sayFunction;
         };
      };
   }
   else
   {
      _root.manualSay(char, "There's no reason to use the tulip here.");
   }
}
function initChars()
{
   player.createBackPlayer();
   player.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "squint", "teethGrin1", "freckles", 1, "wwPospector", "wwYoungGun", "wwConductor", 1, 1, 1, "wwYoungGun");
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1._xscale *= -1;
   char2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 3353104, "casual", "fisherman", "wwMarshal", "wwNoName", "wwInvisible", "wwNoName", "HunterGiveUp", 1, 1, 1, "wwRough");
   char2.avatar.nextFrame();
   char2.interaction = "phrase";
   char3.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 4210493, "casual", "wwGSEvil", "wwGSEvil", "wwGSEvil", "wwMarshal", "wwGSEvil", "wwGSEvil", 1, 1, "wwGSEvil", "wwGSEvil");
   char3.avatar.nextFrame();
   char3.interaction = "phrase";
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 12895428, "squint", "wwGSOldtimer", "townie9", 1, "wwTrader", "wwTrader", "wwTrader", 1, "spuderbuss", 1, "wwTrader");
   char4.avatar.nextFrame();
   char4.interaction = "phrase";
   char5.createNPC(100, 200, 0, 0, "specific", 1, "norm", 16639670, 15162414, "squint", 2, "freckles", 1, "wwPrisoner", 1, "wwWorker", 1, 1, 1, "wwWorker");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16703704, 15764267, "squint", "leo", 1, "wwProspector", "wwAnnouncer", "wwAnnouncer", "wwAnnouncer", 1, 1, 1, "wwGambler");
   char6.avatar.nextFrame();
   char6.interaction = "phrase";
   char7.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16506827, 4470824, "squint", "wwAnnie", "freckles", 1, "wwAnnie", "wwAnnie", "wwAnnie", 1, "wwAnnie", 1, "wwAnnie");
   char7.avatar.nextFrame();
   char7.interaction = "phrase";
   char7._xscale *= -1;
   loadHorses(0);
}
function slotEF()
{
   var _loc2_ = slotMachine.wheel1.symbols.pos;
   var _loc4_ = slotMachine.wheel2.symbols.pos;
   var _loc3_ = slotMachine.wheel3.symbols.pos;
   if(_loc2_ != "spinning" && _loc4_ != "spinning" && _loc3_ != "spinning")
   {
      if(_loc2_ == _loc4_ && _loc2_ == _loc3_)
      {
         char.action("celebrate");
         peppers.runPeppers();
      }
      if(_loc2_ == "diamond" || _loc2_ == "heart")
      {
         if(_loc4_ == "diamond" || _loc4_ == "heart")
         {
            if(_loc3_ == "diamond" || _loc3_ == "heart")
            {
               char.action("celebrate");
               peppers.runPeppers();
            }
         }
      }
      if(_loc2_ == "club" || _loc2_ == "spade")
      {
         if(_loc4_ == "club" || _loc4_ == "spade")
         {
            if(_loc3_ == "club" || _loc3_ == "spade")
            {
               char.action("celebrate");
               peppers.runPeppers();
            }
         }
      }
      if(_loc2_ == "cactus" || _loc2_ == "pepper")
      {
         if(_loc4_ == "cactus" || _loc4_ == "pepper")
         {
            if(_loc3_ == "cactus" || _loc3_ == "pepper")
            {
               char.action("celebrate");
               peppers.runPeppers();
            }
         }
      }
      delete this.onEnterFrame;
   }
}
function youch()
{
   _root.showSound("ouch", char._x, char._y - 100, 2);
}
baseGround = 3031;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Dos Cactos";
roomNo = 402;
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
_root.loadSceneChars(7);
slotMachine.handle.onRollOver = _root.useArrow;
slotMachine.handle.onRelease = function()
{
   this.play();
   slotMachine.wheel1.symbols.pos = "spinning";
   slotMachine.wheel2.symbols.pos = "spinning";
   slotMachine.wheel3.symbols.pos = "spinning";
   slotMachine.onEnterFrame = slotEF;
   slotMachine.wheel1.symbols.vy = Math.random() * 10 + 10;
   slotMachine.wheel2.symbols.vy = Math.random() * 10 + 10;
   slotMachine.wheel3.symbols.vy = Math.random() * 10 + 10;
   for(var _loc2_ = 1; _loc2_ < 4; _loc2_++)
   {
      slotMachine["wheel" + _loc2_].symbols.onEnterFrame = function()
      {
         this._y += this.vy;
         if(this._y >= 120)
         {
            this._y = -360;
         }
         if(this.vy > 0.4)
         {
            this.vy *= 0.99;
         }
         else
         {
            this.vy = 0.4;
         }
         if(this.vy < 2)
         {
            if(this._y <= -358)
            {
               this._y = -360;
               this.pos = "diamond";
               delete this.onEnterFrame;
            }
            if(this._y > -281 && this._y < -279)
            {
               this._y = -280;
               this.pos = "club";
               delete this.onEnterFrame;
            }
            if(this._y > -201 && this._y < -199)
            {
               this._y = -200;
               this.pos = "cactus";
               delete this.onEnterFrame;
            }
            if(this._y > -121 && this._y < -119)
            {
               this._y = -120;
               this.pos = "heart";
               delete this.onEnterFrame;
            }
            if(this._y > -41 && this._y < -40)
            {
               this._y = -40;
               this.pos = "spade";
               delete this.onEnterFrame;
            }
            if(this._y > 39 && this._y < 41)
            {
               this._y = 40;
               this.pos = "pepper";
               delete this.onEnterFrame;
            }
         }
      };
   }
};
