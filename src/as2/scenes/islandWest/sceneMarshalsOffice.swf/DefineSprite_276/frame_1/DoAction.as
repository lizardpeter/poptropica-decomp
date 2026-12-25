function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
   char3._visible = char4._visible = char5._visible = false;
   if(char.avatar.checkEvent("west_beatMustachio"))
   {
      setFinal();
      portrait.gotoAndStop(3);
      gun._visible = false;
   }
   else if(char.avatar.checkItem(peaGunNum))
   {
      if(char.avatar.checkEvent("west_fixedClock"))
      {
         setFixedClock();
      }
      else if(char.avatar.checkEvent("west_lostBandits"))
      {
         setLostBandits();
      }
      else
      {
         setGetBandits();
         char2._visible = false;
      }
      breakWalls();
      portrait.gotoAndStop(3);
      gun._visible = false;
   }
   else if(char.avatar.checkItem(badgeNum))
   {
      setHaveBadge();
      setPrisoner();
      setPortrait();
   }
   else
   {
      setStart();
      setPrisoner();
      setPortrait();
   }
   setNews();
}
function init2()
{
   if(isFinal && !char.avatar.checkItem(medallionNum))
   {
      _root.takeClick._visible = true;
      char5.onPress();
      char5.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.getItem(medallionNum);
         _root.pickedItem = medallionNum;
         _root.popup("congrats.swf");
         _root.takeClick._visible = false;
      };
   }
}
function setFinal()
{
   isFinal = true;
   char1.interaction = "phrase";
   char1.talkyText = "The jail has been repaired\nand upgraded. No one is\nbreaking out of here now!";
   char2.interaction = "phrase";
   char2.talkyText = "You can't keep me here!\nI am El Mustachio Grande!";
   char5._visible = true;
   char5.interaction = "phrase";
   char5.talkyText = "Congratulations, youngster.\nYou did it!";
}
function usePortrait()
{
   _root.hideSay(char1);
   char.clickClipTarget(portrait);
   portrait.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.pickedItem = portraitNum;
      _root.giveTarget = char;
      _root.popup("givecard.swf");
      char.giveFunction = function()
      {
         portrait.char.createBackPlayer();
         portrait.char.avatar.setParts();
         char1._xscale = char1.charScale;
         _root.manualSay(char1, "All right, guess that makes you\nthe new Marshal. Take the pea\nshooter, and good luck.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            char.clickClipTarget(gun);
            gun.targetFunction = function()
            {
               _root.pickedItem = peaGunNum;
               _root.popup("getcard.swf");
               getFunction = function()
               {
                  char.avatar.deleteItem(portraitNum);
                  char.avatar.getItem(peaGunNum);
                  gun._visible = false;
                  startJailBreak();
               };
            };
         };
      };
   };
   delete portrait.onRollOver;
   delete portrait.onRelease;
}
function setHaveBadge()
{
   gun.onRollOver = _root.useArrow;
   gun.onRelease = function()
   {
      char1._xscale = -char1.charScale;
      char1.onPress();
      char1.q3 = "I have the Marshal's\nbadge, so can I have\nthat pea shooter?";
      char1.a3 = "You bring me an official Marshal's\nportrait, then it's yours. Until\nthen - no pea shooter for you!";
   };
   char1.interaction = "chat";
   char1.q3 = "I have the Marshal's badge.";
   char1.a3 = "So you want to be the new Marshal?\nIn that case you'll need an\nofficial Marshal's portrait.";
}
function setStart()
{
   setGun();
   char1.interaction = "chat";
   char1.q3 = "I'm looking for\nMarshal Taylor.";
   char1.a3 = "The Marshal is not here\nat the present. I suggest\nyou check the saloon.";
}
function setPrisoner()
{
   char2.interaction = "chat";
   char2.q3 = "What did you do to\nwind up in there?";
   char2.a3 = "I ain't said a word to the danged\ndeputy, so what makes you think\nI'm-a talk to you? Beat it!";
}
function setPortrait()
{
   portrait.gotoAndStop(2);
   portrait.onRollOver = _root.useArrow;
   portrait.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   portrait.targetFunction = function()
   {
      _root.manualSay(char, "It's a photograph\nof the Marshal.");
   };
}
function setNews()
{
   news1.newsText = "''Flint fails! Unable to rein\nin Mustachio's reign of terror!''";
   news2.newsText = "''Taylor tames town!\nTown holds fish-fry\nin Marshal's honor.''";
   news3.newsText = "''Marshal Flint saves\nthe day again!''";
   news4.newsText = "''Marshal saves six in south\nof border shootout!''";
   for(i = 1; i <= 4; i++)
   {
      news = this["news" + i];
      news.onRollOver = _root.useArrow;
      news.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      news.targetFunction = function()
      {
         _root.manualSay(char, this.newsText);
      };
   }
}
function setGun()
{
   gun.onRollOver = _root.useArrow;
   gun.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   gun.targetFunction = function()
   {
      char1._xscale = -char1.charScale;
      _root.manualSay(char1, "Don't you dare touch that!\nThat's the Marshal's Pea Shooter!\nOnly the Marshal may carry that.");
   };
}
function breakWalls()
{
   bgVector.nextFrame();
   fgVector.nextFrame();
   _root.makeBackground();
   _root.makeForeground();
   stoolHit.id = null;
}
function startJailBreak()
{
   _root.takeClick._visible = true;
   char1.Static = true;
   char1.clickTarget(700, baseGround);
   wait = 0;
   onEnterFrame = function()
   {
      this._x = Math.random() * 4 - 2;
      this._y = Math.random() * 4 - 2;
      wait++;
      if(wait == 10)
      {
         char._xscale = char.charScale;
         _root.manualSay(char, "What's going on?");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            char1._xscale = char1.charScale;
            _root.manualSay(char1, "It's a jail break!");
            useTargetControl = true;
            char.clickTarget(char1._x + 100, baseGround);
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               delete onEnterFrame;
               _x = 0;
               _y = 0;
               explodeJail();
            };
         };
      }
   };
}
function explodeJail()
{
   breakWalls();
   char1.action("dizzy");
   for(i = 1; i <= 10; i++)
   {
      rock = cell.attachMovie("Rock", "rock" + i, i);
      rock._x = -_root.camera._x - 100 - Math.random() * 200;
      rock._y = 100 + Math.random() * 300;
      rock.vx = 10 + Math.random() * 10;
      rock.vy = -Math.random() * 10;
      rock._rotation = Math.random() * 360;
      rock._xscale = rock._yscale = Math.random() * 50 + 20;
      rock.onEnterFrame = moveRock;
   }
   for(i = 1; i <= 10; i++)
   {
      smoke = cell.attachMovie("Smoke", "smoke" + i, 100 + i);
      smoke._x = -_root.camera._x - 100 - Math.random() * 200;
      smoke._y = 100 + Math.random() * 300;
      smoke.vx = 20 + Math.random() * 10;
      smoke.vy = Math.random() * 20 - 10;
      smoke._rotation = Math.random() * 360;
      smoke._xscale = rock._yscale = Math.random() * 50 + 50;
      smoke._alpha = 50;
      smoke.onEnterFrame = moveSmoke;
   }
   char.clickClipTarget(jailTarget);
   char2.Static = true;
   char3._visible = true;
   char4._visible = true;
   char3._x -= 300;
   char4._x -= 300;
   char3.clickClipTarget(banditTarget);
   char4.clickTarget(banditTarget._x - 80, char4._y);
   char3.reachedTargetFunction = function()
   {
      _root.manualSay(char3, "No jail cell can stop the\nmighty Mustachio gang!");
      char1.clickTarget(430, baseGround);
   };
   char3.sayFunction = function()
   {
      char2.targetX = char3.targetX = char4.targetX = -200;
      setGetBandits();
      char1.onPress();
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
   };
}
function moveRock()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit)
   {
      this.removeMovieClip();
   }
}
function moveSmoke()
{
   this.vy += -0.5;
   this.vx *= 0.95;
   this.vy *= 0.95;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 1;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function setGetBandits()
{
   char1.interaction = "phrase";
   char1.talkyText = "Well, you're the new\nMarshal - go after them!";
   char.avatar.FunBrain_so.data.chasingMustachioBandits = true;
   doorExit.desc = ["WestMap", 0, 0];
   char.avatar.FunBrain_so.data.WestMap_location = "DiamondPlains1";
   char.avatar.FunBrain_so.data.WestMap_confrontation = true;
}
function setLostBandits()
{
   char1.interaction = "phrase";
   char1.talkyText = "Some Marshal you are. You're\na disgrace to the badge!";
   char2._visible = false;
}
function setFixedClock()
{
   char1.interaction = "phrase";
   char1.talkyText = "Keep on eye out for the Grande Gang\nwhen riding the train. Train\nrobberies are their specialty!";
   char2._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 16441545, 16106580, "squint", "fisherman", "wwDeputy", 1, "wwDeputy", "wwDeputy", "wwDeputy", 1, 1, 1, "wwDeputy");
   char1.avatar.nextFrame();
   if(char.avatar.checkEvent("west_beatMustachio"))
   {
      char2.createNPC(100, 100, 0, 0, "specific", 1, null, 16432566, 9837596, "squint", "captCrawfish", "shadowScar", "wwMustachioB", "wwMustachioB", "wwMustachioB", "wwMustachioB", 1, 1, "wwMustachioB", "wwMustachioB");
   }
   else
   {
      char2.createNPC(100, 100, 0, 0, "specific", 1, null, 16703704, 15162414, "squint", "prisoner4", "MaintenanceMan", 1, "wwPrisoner", "wwCattledriver", "wwPonyExpress", 1, 1, "wwPrisoner", 1);
   }
   char2.avatar.nextFrame();
   char2.isMasked = true;
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 0, "squint", "wwBanditGirl", "snootyLady", "wwBanditGirl", 1, "wwBanditGirl", "wwBanditGirl", 1, 1, "wwBanditGirl", "wwBanditGirl");
   char3.avatar.nextFrame();
   char3.isMasked = true;
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", "shark", "goatScar", 1, "wwMexBandiit", "wwPonyExpress", "wwPonyExpress", 1, 1, "wwMexBandit", "wwDeputy");
   char4.avatar.nextFrame();
   char4.isMasked = true;
   char5.createNPC(100, 100, 0, 0, "specific", 1, null, 16441545, 6709083, "casual", "townie3", "wwMarshal", "wwMarshal", "wwMarshal", "wwMarshal", "wwMarshal", 1, 1, "wwMarshal", "wwMarshal");
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Marshals Office";
roomNo = 409;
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
_root.makeBitmap(cellVector, this, cell, rightLimit, downLimit, true, 16777215);
_root.loadSceneChars(5);
