function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(5);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 0, 1, 7686703, 4006426, "casual", 378, 1, "z_djnite", "z_djnite", "z_djnite", "astrochance", 1, 1, 1, "z_djnite");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, 1, 16441545, 16362008, 1, 15, "freckles", 1, "prisoner1", "z_dancer1", "z_dancer1", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, 1, 16441545, 1969927, 1, 29, "sideburns", 1, "z_disco2", "z_disco2", "wwannouncer", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(200, 200, 0, 0, "specific", 0, 1, 16441545, 15162414, 1, 76, "mythpes1", 1, "z_disco3", "z_disco3", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, 1, 7686703, 0, 1, 110, 1, 1, "z_disco4", "z_disco4", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   for(i = 2; i <= 5; i++)
   {
      charZombie = this["char" + i];
      sharedContent.makeZombie(charZombie);
   }
   setDiscoTiles();
   setDiscoLight();
   setBeat();
   setLightsHit();
   setUpClickables();
   if(char.avatar.checkEvent("zombie_savedDJ"))
   {
      turnOnClickables();
      hideDJ();
   }
   else
   {
      setDJ();
   }
   if(char.avatar.checkEvent("zombie_gotDJReceipt"))
   {
      bowlShine._visible = false;
      receipt._visible = false;
      fruitHit._visible = false;
   }
}
function init2()
{
}
function setUpClickables()
{
   laptopHit.onRollOver = fruitHit.onRollOver = lightsHit.onRollOver = _root.useArrow;
   laptopHit.targetClip = laptopTarget;
   fruitHit.targetClip = fruitTarget;
   lightsHit.targetClip = lightsTarget;
   laptopHit.onRelease = fruitHit.onRelease = function()
   {
      char.clickClipTarget(this.targetClip);
   };
   lightsHit.onRelease = function()
   {
      if(char5._x < lightsTarget._x - 150)
      {
         char.clickClipTarget(lightsTarget);
      }
      else
      {
         _root.manualSay(char, "There's a zombie\nblocking the way!");
      }
   };
   lightsTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      turnOnDiscoTiles();
      _root.takeClick._visible = true;
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 60)
         {
            delete this.onEnterFrame;
            panTarget._x = char1._x;
            panChar = panTarget;
            _root.panMax = 30;
            char1._xscale = -char1.charScale;
            _root.manualSay(char1, "You're a life saver!");
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               panChar = char;
               _root.takeClick._visible = false;
               startDJChat();
               char1.onPress();
            };
         }
      };
   };
   bowlShine.t = 0;
   bowlShine.onEnterFrame = function()
   {
      this.t += 0.1;
      this._rotation += 5;
      this._alpha = 150 * Math.sin(this.t) - 100;
      this._xscale = this._yscale = this._alpha * 1.5;
      darkOverlay.hintShine._xscale = darkOverlay.hintShine._yscale = this._xscale;
      darkOverlay.hintShine._alpha = this._alpha;
      darkOverlay.hintShine._rotation = this._rotation;
   };
}
function startDJChat()
{
   char1.interaction = "chat";
   char1.q1 = "What happened here?";
   char1.a1 = "We were supposed to be partying\nuntil the break of dawn--\nbut all these zombies dawned instead!";
   char1.q2 = "How come you’re\nnot a zombie?";
   char1.a2 = "You got me! Everybody else started\nturning blue, but I feel fine.";
   char1.q3 = "What do we do now?";
   char1.a3 = "I don’t know about you,\nbut it’s time for me to boogie.\nPeace out, zombie fighter!";
   char1.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction3 = function()
   {
      exitDJ();
   };
}
function exitDJ()
{
   char._xscale = char.charScale;
   char1.canRun = true;
   char1.maxSpeed = char1.runMaxSpeed;
   char1.targetX = 0;
   char1.Static = true;
   lightsTarget.wait = 0;
   lightsTarget.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 90)
      {
         delete this.onEnterFrame;
         turnOnClickables();
         hideDJ();
         hideZombies();
         panChar = char;
         _root.manualSay(char, "Looks like she left\nher laptop running.");
         _root.takeClick._visible = false;
         char.avatar.completeEvent("zombie_savedDJ");
      }
   };
}
function turnOnClickables()
{
   laptopTarget.targetFunction = function()
   {
      _root.popup("Zombie/findPhone.swf", true, true);
   };
   fruitTarget.targetFunction = function()
   {
      if(char.avatar.checkEvent("zombie_gotDJReceipt"))
      {
         _root.manualSay(char, "I already added this\nclue to my notebook.");
      }
      else
      {
         char.avatar.completeEvent("zombie_gotDJReceipt");
         _root.avatar.FunBrain_so.data.zombieClueFrame = 5;
         _root.pickedItem = notebookNum;
         _root.popup("getcard.swf");
         bowlShine._visible = false;
         receipt._visible = false;
         fruitHit._visible = false;
      }
   };
   lightsTarget.targetFunction = function()
   {
      turnOnDiscoTiles();
   };
}
function hideDJ()
{
   char1._visible = false;
   delete char1.onEnterFrame;
}
function hideZombies()
{
   for(i = 2; i <= 5; i++)
   {
      charZombie = this["char" + i];
      charZombie._visible = false;
      delete charZombie.onEnterFrame;
      delete charZombie.zombieUpdater.onEnterFrame;
   }
}
function setDJ()
{
   char1.interaction = "phrase";
   char1.talkyText = "Yo! I’m trapped back here.\nCan you clear the dance floor?";
   laptopTarget.targetFunction = fruitTarget.targetFunction = function()
   {
      _root.manualSay(char1, "Yo! Stop messing with my stuff\nand help me get out of here!");
   };
}
function setDiscoTiles()
{
   darkOverlay.floorLight._visible = false;
   for(i = 1; i <= 5; i++)
   {
      curVectorArt = discoTiles["vectorArt" + i];
      _root.convertToBitmap(curVectorArt, false);
      curVectorArt = discoTiles["vectorArt" + i];
      if(i != 1)
      {
         curVectorArt._visible = false;
      }
   }
}
function turnOnDiscoTiles()
{
   lightsHit._visible = false;
   darkOverlay.floorLight._visible = true;
   sharedContent.addZombieLight(darkOverlay.floorLight);
   discoTiles.waitTime = 0;
   discoTiles.curVectorNum = 1;
   discoTiles.onEnterFrame = updateTiles;
}
function updateTiles()
{
   this.waitTime++;
   if(this.waitTime > 4)
   {
      this.waitTime = 0;
      this["vectorArt" + this.curVectorNum]._visible = false;
      this.curVectorNum++;
      if(this.curVectorNum > 5)
      {
         this.curVectorNum = 2;
      }
      this["vectorArt" + this.curVectorNum]._visible = true;
   }
}
function setDiscoLight()
{
   for(i = 1; i <= 2; i++)
   {
      discoLightHit = this["discoLightHit" + i];
      discoLightHit.onRollOver = rollOverDiscoBall;
      discoLightHit.onRollOut = rollOutDiscoBall;
   }
   sharedContent.addZombieLight(darkOverlay.discoLight);
   darkOverlay.discoLight._visible = false;
   darkOverlay.discoLight._alpha = 0;
   darkOverlay.discoLight.shining = false;
   darkOverlay.discoLight.onEnterFrame = updateDiscoLight;
}
function updateDiscoLight()
{
   this._rotation = this._xmouse / 10;
   if(this.shining && darkOverlay.beam._visible)
   {
      this._alpha += (darkOverlay.beam._alpha - this._alpha) / 8;
      if(char1._visible && !darkOverlay.floorLight._visible && this._alpha > 80 && this._x < 1200 && !char1.talking)
      {
         _root.manualSay(char1, "That won't hold them off\nfor long. See if you can\nlight up the dancefloor.");
      }
   }
   else
   {
      this._alpha += -this._alpha / 8;
   }
   if(this._alpha < 1)
   {
      this._visible = false;
   }
   else
   {
      this._visible = true;
   }
}
function rollOverDiscoBall()
{
   darkOverlay.discoLight.shining = true;
   darkOverlay.discoLight._x = this._x;
}
function rollOutDiscoBall()
{
   darkOverlay.discoLight.shining = false;
}
function setBeat()
{
   for(i = 1; i <= 5; i++)
   {
      curChar = this["char" + i];
      delete curChar.avatar.head.onEnterFrame;
      curChar.avatar.head.bx = curChar.avatar.head._x;
      curChar.avatar.head.by = curChar.avatar.head._y;
   }
   createEmptyMovieClip("beatUpdater", getNextHighestDepth());
   beatUpdater.beatSpeed = 0.6;
   beatUpdater.beatTime = 0;
   beatUpdater.beatAmp = 0;
   beatUpdater.onEnterFrame = function()
   {
      this.beatTime += this.beatSpeed;
      this.beatAmp = 10 * Math.sin(this.beatTime);
      if(Math.cos(this.beatTime) > 0)
      {
         this.beatSpeed = 0.6;
      }
      else
      {
         this.beatSpeed = 0.3;
      }
      for(i = 1; i <= 5; i++)
      {
         curChar = this._parent["char" + i];
         curChar.avatar.head._x = curChar.avatar.head.bx - this.beatAmp;
         curChar.avatar.head._y = curChar.avatar.head.by + this.beatAmp;
      }
      this._parent._y = this.beatAmp * 0.2;
   };
}
function takeScreenshot()
{
   _root.closePopup();
   if(!char.avatar.checkItem(mapNum))
   {
      char.avatar.getItem(mapNum);
   }
   _root.pickedItem = mapNum;
   _root.popup("getcard.swf");
}
baseGround = 546;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Karaoke Bar";
roomNo = 749;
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
