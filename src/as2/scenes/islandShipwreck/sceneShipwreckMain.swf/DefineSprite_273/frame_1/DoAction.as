function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 9531728, 2827033, "open", 17, 1, 1, "SRmate", "Glighthouse", "eiffel", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.Static = true;
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 13806194, 5257770, "open", "astroRoyal1", 1, 1, 40, "distressedMom", "jefferson", 1, 1, "SRishmael", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 16362007, "open", "skiMask", 1, 1, 34, 22, "edison", 1, 1, "SRishmael", 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 15162414, "open", "farmerBoy", 1, 1, 43, 9, 14, 1, 1, "SRishmael", 1);
   char4.avatar.nextFrame();
   _root.blankNPC(char5);
   loadSharedContent();
}
function init()
{
   _root.checkNPCFriend(char5);
   sharedContent.makeWater(2480, undefined, 1848936, undefined, 90);
   setStage();
   setLifeSavers();
   setSceneShake();
   this["setStage" + sharedContent.stageNumber]();
   if(char.avatar.checkEvent("shipwreck_sawSurvivors"))
   {
      hideSurvivors();
   }
}
function init2()
{
}
function setStage()
{
   gotoAndStop(sharedContent.stageNumber);
   bgVector.gotoAndStop(sharedContent.stageNumber);
   fgVector.gotoAndStop(sharedContent.stageNumber);
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
   bg.mc1_0._x += -1;
}
function setLifeSavers()
{
   for(i = 1; i <= 4; i++)
   {
      lifeSaver = this["lifeSaver" + i];
      lifeSaver.platform = this["lifeSaverHit" + i];
      sharedContent.addFloat(lifeSaver);
   }
}
function setSceneShake()
{
   createEmptyMovieClip("sceneShaker", getNextHighestDepth());
   sceneShaker.t = 0;
   sceneShaker.mag = 0;
   sceneShaker.onEnterFrame = function()
   {
      this.t += 1.5707963267948966;
      bg._y = this.mag * Math.sin(this.t);
      this.mag *= 0.95;
      if(this.t > 200 && _root.camera._x > -4000)
      {
         this.mag = 2;
         this.t = 0;
      }
   };
}
function setStage1()
{
   if(char.avatar.checkEvent("shipwreck_brokeIceBlock"))
   {
      removeIceBlock();
   }
   else
   {
      setFallPlatforms();
      setIceBlock();
   }
   setSurvivors();
   char1.interaction = "phrase";
   char1.talkyText = "Help! Help! The ship\nis sinking and there\nare people trapped inside!";
   if(char.avatar.checkEvent("shipwreck_sawSurvivors"))
   {
      char1.talkyText = "There are still people trapped\ninside the ship! You've got\nto find a way inside!";
   }
   else
   {
      fg._x -= 560;
      fg._y -= 100;
      for(i = 1; i <= 4; i++)
      {
         blimpHit = this["blimpHit" + i];
         blimpHit._x -= 560;
         blimpHit._y -= 100;
      }
      char._x = 4460;
      char._y = 1550;
      char1._x = char1.targetX = lifeSaverHit2._x;
      char1._y = char1.targetY = char1.ground = char1.baseGround = lifeSaverHit2._y;
      char1.checkHits = true;
      char1.currentHit = lifeSaverHit2;
      createEmptyMovieClip("char1Check", getNextHighestDepth());
      char1Check.onEnterFrame = function()
      {
         if(!char1.forced && (char._x < char1Target3._x || char._x > 5000))
         {
            char.mouseFollow = false;
            startLifeBoat();
            _root.takeClick._visible = true;
            char1.forced = true;
            char1Target3._x -= 50;
         }
      };
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char.avatar.completeEvent("shipwreck_sawSurvivors");
         char1.talkyText = "There are still people trapped\ninside the ship! You've got\nto find a way inside!";
         char1.action("grief");
         _root.takeClick._visible = false;
         panChar = char;
         _root.popup("Shipwreck/intro.swf", true, true, true);
      };
   }
}
function setStage2()
{
   char1.Static = false;
   char1.interaction = "phrase";
   char1.talkyText = "The ship is sinking!\nYou'll need to act quickly!";
   char1.sayFunction = function()
   {
      char1.action("grief");
   };
}
function setStage3()
{
   char1.Static = false;
   char1.interaction = "phrase";
   char1.talkyText = "The entrance is completely\nsubmersed! You'll have\nto find another way in.";
   char1.sayFunction = function()
   {
      char1.action("grief");
   };
}
function setStage4()
{
   char1.Static = false;
   char1.interaction = "phrase";
   char1.talkyText = "She's going down fast!\nQuick, see if you can\nfind another way in!";
   char1.sayFunction = function()
   {
      char1.action("grief");
   };
}
function setStage5()
{
   char1.Static = false;
   char1.interaction = "phrase";
   char1.talkyText = "You've got to get the\ncaptain out of there!";
   char1.sayFunction = function()
   {
      char1.action("grief");
   };
}
function setStage6()
{
   char1.Static = false;
   char1.interaction = "phrase";
   char1.talkyText = "The Pequod... all gone.\nI'm just glad you were\nable to get everyone out.";
}
function setStage7()
{
   char1.Static = false;
   char1.interaction = "phrase";
   char1.talkyText = "Great work down there!";
}
function hideSurvivors()
{
   lifeBoat._visible = false;
   lifeBoatHit.id = null;
   for(i = 2; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar._visible = false;
      delete curChar.onEnterFrame;
   }
}
function setSurvivors()
{
   for(i = 2; i <= 4; i++)
   {
      curChar = this["char" + i];
      curChar._xscale *= -1;
      delete curChar.onEnterFrame;
      curChar.interaction = "none";
      delete curChar.onRollOver;
      delete curChar.onPress;
   }
}
function startLifeBoat()
{
   savedPanMax = _root.panMax;
   _root.panMax = 30;
   panChar = char1;
   watchTarget.wait = 0;
   watchTarget.onEnterFrame = function()
   {
      this.wait++;
      if(char1.charState != "action")
      {
         char1.action("grief");
      }
      if(this.wait > 90)
      {
         startChar1Running();
         this.onEnterFrame = function()
         {
            char1.avatar.head.mouth.gotoAndStop("distressedMom");
         };
      }
   };
   lifeBoat.vx = lifeBoatHit.speed = 2.5;
   lifeBoat.t = 0;
   lifeBoat.by = lifeBoat._y;
   lifeBoat.hitOffset = lifeBoatHit._y - lifeBoat._y;
   lifeBoat.onEnterFrame = function()
   {
      this.t += 0.1;
      lifeBoatHit._x += this.vx;
      this._x += this.vx;
      this._y = this.by + 4 * Math.sin(this.t);
      lifeBoatHit._y = this._y + this.hitOffset;
      for(i = 2; i <= 4; i++)
      {
         curChar = this._parent["char" + i];
         curChar._x += this.vx;
         curChar._y = lifeBoatHit._y;
         if(curChar.charState != "action" && Math.random() < 0.1)
         {
            curChar.action("grief");
         }
      }
      if(this._x > rightLimit + 300)
      {
         delete this.onEnterFrame;
         hideSurvivors();
      }
   };
}
function startChar1Running()
{
   char1.clickClipTarget(char1Target1);
   char1.reachedTargetFunction = function()
   {
      char.clickClipTarget(watchTarget);
      char1.clickClipTarget(char1Target2);
      char1.reachedTargetFunction = function()
      {
         char1.canRun = true;
         char1.maxSpeed = 8;
         char1.clickClipTarget(char1Target3);
         char1.reachedTargetFunction = function()
         {
            char1._xscale = -char1.charScale;
            char1.onPress();
            delete watchTarget.onEnterFrame;
         };
      };
   };
}
function setFallPlatforms()
{
   fallPlatform1.onEnterFrame = fallPlatform2.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         this.wait = 30;
         this.id = null;
         char.platformOff();
         char.vSpeed = -4;
         char.spin = -4;
         char.avatar.gotoAndPlay("falling");
      }
      if(this.wait)
      {
         this.wait--;
         if(this.wait == 0)
         {
            this.id = "hit";
            _root.manualSay(char, "It's too slippery!\nLooks like I'll need to\nfind another way up.");
         }
      }
   };
}
function setIceBlock()
{
   entranceClick._visible = false;
   _root.convertToBitmap(iceBlock.vectorArt, false);
   iceBlock.onRollOver = _root.useArrow;
   iceBlock.onRelease = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "This big chunk of ice is\nblocking the entrance.");
      char.clickClipTarget(this);
      char.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = icePush;
         iceBlock.wait = 0;
         iceBlock.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               panChar = char;
            }
         };
      };
   };
   _root.convertToBitmap(icePush.vectorArt, true);
   icePush.t = 0;
   icePush.onEnterFrame = function()
   {
      this.t += 0.1;
      this._rotation = 3 * Math.sin(this.t);
      if(this.hitTest(char.hit))
      {
         delete this.onEnterFrame;
         char.currentHit = pushFromHit;
         char.mouseFollow = false;
         this.onRelease();
      }
   };
   icePush.onRollOver = _root.useArrow;
   icePush.onRelease = function()
   {
      char.clickClipTarget(icePushTarget);
   };
   icePushTarget.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      char.action("push");
      panChar = icePush;
      icePush.startX = icePush._x;
      icePush.onEnterFrame = pushIce;
   };
}
function pushIce()
{
   this._x += 0.5;
   this._y += 0.2;
   char._x += 0.5;
   if(this._x > this.startX + 50)
   {
      char.charState = null;
      this.vy = 0;
      this.onEnterFrame = dropIce;
   }
}
function dropIce()
{
   this.vy += gravity;
   this._y += this.vy;
   if(this._y > 2010)
   {
      delete this.onEnterFrame;
      breakIce();
   }
}
function breakIce()
{
   for(i = 1; i <= 10; i++)
   {
      iceShard = bg.attachMovie("IceShard", "iceShard" + i, bg.getNextHighestDepth());
      iceShard._x = icePush._x + Math.random() * 80 - 40;
      iceShard._y = icePush._y + Math.random() * 120;
      iceShard._xscale = iceShard._yscale = Math.random() * 40 + 70;
      iceShard.vx = (iceShard._x - icePush._x) / 4;
      iceShard.vy = (iceShard._y - iceBlock._y + 40) / 4;
      iceShard.onEnterFrame = moveIceShard;
   }
   removeIceBlock();
   char.avatar.completeEvent("shipwreck_brokeIceBlock");
   icePush.wait = 0;
   icePush.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 40)
      {
         delete this.onEnterFrame;
         panChar = char;
         _root.takeClick._visible = false;
      }
   };
}
function removeIceBlock()
{
   icePush._visible = false;
   iceBlock._visible = false;
   entranceClick._visible = true;
   fallPlatform2.id = null;
}
function moveIceShard()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > -_root.camera._y + 550)
   {
      this.removeMovieClip();
   }
}
stop();
baseGround = 2730;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = -300;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 575;
cold = true;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.loadSceneChars(5);
