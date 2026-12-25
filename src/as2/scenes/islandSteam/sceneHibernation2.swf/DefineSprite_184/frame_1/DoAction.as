function loadMech()
{
   char.isChar = true;
   delete char.onPress;
   delete char.onRollOver;
   this.cookie = char.avatar.FunBrain_so.data;
   if(!cookie.userData)
   {
      cookie.userData = new Object();
   }
   if(!cookie.userData.mechData)
   {
      cookie.userData.mechData = new Object();
      cookie.userData.mechData.inMech = false;
      cookie.userData.mechData.mechScene = "SteamGarage";
      cookie.userData.mechData.mechX = 1568;
      cookie.userData.mechData.mechY = 500;
      cookie.userData.mechData.toolFrame = 1;
   }
   if(cookie.userData.mechData.inMech || cookie.userData.mechData.mechScene == _root.desc)
   {
      if(cookie.userData.mechData.inMech)
      {
         mech._x = cookie[_root.desc + "xPos"];
         mech._y = cookie[_root.desc + "yPos"];
      }
      else
      {
         mech._x = cookie.userData.mechData.mechX;
         mech._y = cookie.userData.mechData.mechY;
      }
      _loc3_ = new MovieClipLoader();
      _loc3_.loadClip("scenes/islandSteam/assets/mech.swf", mech);
      createEmptyMovieClip("mechLoadCheck", getNextHighestDepth());
      mechLoadCheck.onEnterFrame = function()
      {
         if(mech.loadingFinished)
         {
            delete this.onEnterFrame;
            initMech();
         }
      };
   }
   else
   {
      mech._visible = false;
      _root.nextFrame();
   }
}
function initMech()
{
   mech.createBackPlayer();
   mech.avatar.nextFrame();
   mech.char._visible = false;
   delete mech.onRollOver;
   delete mech.onPress;
   mech.avatar.hull.tool.gotoAndStop(cookie.userData.mechData.toolFrame);
   if(cookie.userData.mechData.inMech)
   {
      savedInit = init;
      init = function()
      {
         savedInit();
         mech._xscale = 100 * cookie.dir;
         mech.avatar.enterMech();
      };
   }
   _root.nextFrame();
}
function init()
{
   function loadSprocket()
   {
      createEmptyMovieClip("sprocket", getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   if(char.avatar.checkItem(BLASTER_NUM))
   {
      blaster._visible = false;
      blaster.id = null;
   }
   elevatorExit._visible = false;
   if(char.avatar.checkEvent("steam_beatBoss"))
   {
      startMachine();
      setChars();
      setWonDialogue();
   }
   else if(char.avatar.checkEvent("steam_finalMission"))
   {
      sprocketIsScared = true;
      startMachine();
      setChars();
      shakeScene(70);
      setFinalDialogue();
   }
   else if(char.avatar.checkEvent("steam_openedHibernation"))
   {
      startMachine();
      setChars();
   }
   else
   {
      setStart();
   }
}
function init2()
{
   if(winning)
   {
      _root.takeClick._visible = true;
      char1.onPress();
   }
}
function initSprocket()
{
   sprocket.swapDepths(overlay);
   if(!overlay._visible)
   {
      if(sprocketIsScared)
      {
         setSprocketScared();
      }
      else
      {
         setSprocketFinal();
      }
   }
}
function setStart()
{
   for(i = 1; i <= 6; i++)
   {
      this["char" + i]._visible = false;
   }
   machine.onRollOver = _root.useArrow;
   machine.onRelease = function()
   {
      if(mech.avatar.inMech)
      {
         mech.avatar.exitMech();
      }
      char.clickClipTarget(this);
   };
   machine.targetFunction = function()
   {
      _root.manualSay(char, "I'll need a tool to\noperate these controls.");
   };
}
function useMultiTool()
{
   if(overlay._visible)
   {
      machine.targetFunction = function()
      {
         char._xscale = char.charScale;
         machine._visible = false;
         _root.takeClick._visible = true;
         _root.manualSay(char, "Let's give this a spin.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            startMachine();
            fadeLights();
            char.avatar.completeEvent("steam_openedHibernation");
         };
      };
      machine.onRelease();
   }
   else
   {
      _root.manualSay(char, "I already used the\nmulti-tool here.");
   }
}
function startMachine()
{
   gear1.onEnterFrame = gear2.onEnterFrame = hand.onEnterFrame = function()
   {
      this._rotation += 7;
   };
}
function fadeLights()
{
   overlay.wait = 0;
   overlay.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 60)
      {
         this._alpha -= 0.5;
         if(this._alpha < 0)
         {
            delete this.onEnterFrame;
            startZack();
         }
      }
   };
}
function startZack()
{
   panChar = char2;
   Steam.wait = 0;
   Steam.depth = 0;
   Steam.wait = 0;
   Steam.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait < 60)
      {
         for(i = 1; i <= 2; i++)
         {
            this.depth++;
            steam = this.attachMovie("Steam", "steam" + this.depth, this.depth);
            steam._x = Math.random() * 40 - 20;
            steam._y = -Math.random() * 80;
            steam.vx = steam._x / 10;
            steam.vy = 0;
            steam._rotation = Math.random() * 360;
            steam.onEnterFrame = moveSteam;
         }
      }
      else if(this.wait == 60)
      {
         openCases();
         char2._x = this._x;
         char2._y = this._y;
         char2.checkHits = true;
         char2._visible = true;
      }
      else if(this.wait > 120)
      {
         delete this.onEnterFrame;
         setChars();
         startDialogue();
      }
   };
}
function moveSteam()
{
   this.vy += -0.2;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 2;
   this._alpha -= 1;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function openCases()
{
   if(!openedCases)
   {
      openedCases = true;
      bgVector.nextFrame();
      _root.makeBackground();
   }
}
function setChars()
{
   openCases();
   overlay._visible = false;
   for(i = 1; i <= 6; i++)
   {
      curChar = this["char" + i];
      curChar._visible = true;
      curChar.interaction = "phrase";
      curChar.talkyText = "We're awake again!";
   }
   char1.interaction = "chat";
   char1.q1 = "What happened here?!\nAnd what are those\nthings out there!?!";
   char1.a1 = "Our plant mutation experiments\nwent horribly wrong. The\nplants have become monsters!";
   char1.q2 = "What is this place?";
   char1.a2 = "The Hibernation Center. Everyone\non Steamworks Island took\nrefuge here to wait for\nrescue. It's been 200 years!";
   char1.q3 = "200 years?";
   char1.a3 = "Yes. But now we are\nfree again, thanks to you...";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      shakeScene(0);
      setSprocketScared();
      char.avatar.completeEvent("steam_finalMission");
   };
   char2.talkyText = "Thank you for helping\nSprocket find me!";
   char3.talkyText = "It's great to\nbe free again!";
   char4.talkyText = "What year is it, anyway?";
   char5.talkyText = "Wow, I could really\nuse a stretch!";
   char6.talkyText = "You saved us!!!";
   setSprocketFinal();
}
function setSprocketFinal()
{
   sprocket.targetClip = char2;
   sprocket.lookTarget = char2;
   sprocket.targetOffset = 100;
   sprocket.changeFace(2);
   sprocket.interaction = "statement";
   char.talkyText = "It's nice to see\nSprocket so happy.";
}
function setSprocketScared()
{
   sprocket.targetClip = char2;
   sprocket.lookTarget = char2;
   sprocket.targetOffset = 100;
   sprocket.changeFace(4);
   sprocket.interaction = "statement";
   char.talkyText = "He looks terrified!";
   delete sprocket.targetFunction;
}
function startDialogue()
{
   _root.manualSay(sprocket, "Zack! Zaaaaaaaaaack!\nI found you!");
   sprocket.sayFunction = function()
   {
      _root.manualSay(char2, "Sprocket!!! Is it really you?!\nDid you finally free us?");
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(sprocket, "I helped, just a little.");
         sprocket.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char1;
            _root.manualSay(char1, "How can we thank you?\nYou've saved us... freed\nafter all these years.");
            char1.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char;
               _root.takeClick._visible = false;
               char1.onPress();
            };
         };
      };
   };
}
function shakeScene(startTime)
{
   mag = 12;
   t = 0;
   wait = startTime;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 60)
      {
         setFinalDialogue();
         startFinalDialogue();
      }
      t += 1;
      _y = mag * Math.sin(t);
      mag *= 0.9;
      if(Math.random() * 60 < 1)
      {
         mag = 12;
      }
   };
}
function setFinalDialogue()
{
   char1._xscale *= -1;
   char1.interaction = "phrase";
   char1.talkyText = "Take this elevator down.\nYou need to get to the center\nof the plant--the brain!";
   char2.talkyText = "Grab that Toxic Blaster\nup there by the weapons\nlocker--it should help!";
   char3.talkyText = "What is that!?";
   char4.talkyText = "Your work isn't\nfinished yet!";
   char5.talkyText = "Oh no! It's\nstill not safe!";
   char6.talkyText = "Save us!!!";
   for(i = 2; i <= 6; i++)
   {
      curChar = this["char" + i];
      curChar.avatar.mouthFrame = "distressedMom";
      curChar.avatar.head.mouth.gotoAndStop(curChar.avatar.mouthFrame);
   }
   elevatorExit._visible = true;
}
function startFinalDialogue()
{
   _root.manualSay(char1, "Oh no!");
   char1.sayFunction = function()
   {
      _root.manualSay(char, "What is it!?");
      char.sayFunction = function()
      {
         _root.manualSay(char1, "It's not over yet! There's\nsomething big down there!");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "What should we do?!");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char1, char1.talkyText);
               char1.sayFunction = function()
               {
                  delete this.sayFunction;
                  panChar = char2;
                  _root.manualSay(char2, char2.talkyText);
                  char2.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.takeClick._visible = false;
                     panChar = char;
                  };
               };
            };
         };
      };
   };
}
function setWonDialogue()
{
   char1._xscale *= -1;
   char1.interaction = "phrase";
   char1.talkyText = "You've done it! You've saved\nus! Now we can return\nto our lives. Thank you!";
   if(!char.avatar.checkItem(1014))
   {
      winning = true;
      char1.targetFunction = function()
      {
         delete this.targetFunction;
         _root.takeClick._visible = true;
      };
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.pickedItem = 1014;
         char.avatar.getItem(1014);
         _root.popup("congrats.swf");
         _root.takeClick._visible = false;
      };
   }
   elevatorExit._visible = true;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 13806194, 4470824, "squint", 19, "bangs4", 1, "steamMayor", "steamMayor", "steamMayor", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15162414, "open", "steamZach", "freckles", 1, "steamZach1", "steamZach", "steamCaptain", 1, 1, 1, "steamZach");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 16506827, 16742229, "squint", "steamSully", "snootyGirl", 1, "steamSully", "steamSully", "steamCaptain", 1, "wrench", "steamSully", 1);
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, null, 16703704, 10066329, "open", "fisherman", "beardShort2", "steamWorker1", 1, "steamWorker1", "steamCaptain", "steamWorker1", 1, 1, "steamWorker1");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, null, 9531728, 0, "squint", 16, 1, 1, 35, "steamWorker1", "steamCaptain", 1, 1, 1, "steamZach");
   char5.avatar.nextFrame();
   char6.createNPC(100, 100, 0, 0, "specific", 0, null, 16703704, 16362007, "squint", "skullNavigator", "bangs4", 1, "sponsorPinoFairy", "steamSully", "steamMayor", 1, 1, 1, 1);
   char6.avatar.nextFrame();
   loadMech();
}
baseGround = 1068;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hibernation Interior";
roomNo = 339;
hasItems = false;
BLASTER_NUM = 212;
var char = player;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(6);
