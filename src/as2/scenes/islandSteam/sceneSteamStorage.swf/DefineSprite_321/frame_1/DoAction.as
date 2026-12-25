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
   if(char.avatar.checkEvent("steam_completedStorage"))
   {
      setElevators();
      startWheel();
      removeMonsters();
   }
   else
   {
      setElevators();
      setWheel();
      setMonsters();
   }
}
function init2()
{
}
function initSprocket()
{
   if(!char.avatar.checkEvent("steam_completedStorage"))
   {
      sprocket.targetClip = sprocketTarget;
      sprocket.changeFace(4);
      sprocket.targetFunction = function()
      {
         sprocket.changeFace(4);
      };
      sprocket.interaction = "statement";
      player.talkyText = "Sprocket looks\npretty freaked out.";
   }
}
function removeMonsters()
{
   chomper._visible = false;
   tongue._visible = false;
   chomperWall.id = null;
   bola._visible = false;
   for(i = 1; i <= 5; i++)
   {
      squib = this["squib" + i];
      squib._visible = false;
   }
}
function setMonsters()
{
   setSquibs();
   setBola();
   setChomper();
   setFinalPlatform();
}
function setFinalPlatform()
{
   finalPlatform.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         delete this.onEnterFrame;
         char.avatar.completeEvent("steam_completedStorage");
         sprocket.targetClip = char;
         sprocket.changeFace(1);
         sprocket.interaction = "chat";
      }
   };
}
function setPan(platform, targetClip) /*: 3 0 0 */
{
   platform.targetClip = targetClip;
   platform.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         if(platform == bolaPlatform)
         {
            bola.t = 0;
            bola.t2 = 1.8;
         }
         this.wait = 0;
         _root.takeClick._visible = true;
         savedPan = panChar;
         panChar = this.targetClip;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait == 120)
            {
               this.canThrow = true;
            }
            if(this.wait > 150)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               panChar = savedPan;
            }
         };
      }
   };
}
function setBola()
{
   setPan(bolaPlatform, bolaTarget);
   bola.id = "hit";
   bola.funcName = "enemyHit";
   bola.hitSpin = 0;
   bola.hitVSpeed = -15;
   bola.hitSpeed = 15;
   bola.comicSound = "ouch";
   enemies[bola._name] = bola;
   bola.whackFunction = function()
   {
      delete enemies[this._name];
      this.id = null;
      _root.showSound("crunch", this._x, this._y, 2);
      this.onEnterFrame = function()
      {
         this._x -= 40;
         if(this._x < 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      };
   };
   bola.t = 0;
   bola.t2 = 0;
   bola.seg.by = bola.seg._y;
   bola.seg.seg.by = bola.seg.seg._y;
   bola.seg.seg.seg.by = bola.seg.seg.seg._y;
   bola.seg.seg.seg.seg.by = bola.seg.seg.seg.seg._y;
   bola.onEnterFrame = moveBola;
   bola.fruitHits = 0;
}
function moveBola()
{
   this.t += 0.24;
   this.t2 += 0.12;
   if(this.t2 > 6.283185307179586)
   {
      this.t2 -= 6.283185307179586;
      if(bolaPlatform.canThrow && char._y < bolaPlatform._y + 100)
      {
         throwFruit();
      }
   }
   this.seg._rotation = 20 * Math.sin(this.t) * Math.cos(this.t2);
   this.seg.seg._rotation = 20 * Math.sin(this.t - 1) * Math.cos(this.t2);
   this.seg.seg.seg._rotation = 20 * Math.sin(this.t - 2) * Math.cos(this.t2);
   this.seg.seg.seg.seg._rotation = 20 * Math.sin(this.t - 3) * Math.cos(this.t2);
   this.seg._y = this.seg.by + -10 * Math.sin(this.t);
   this.seg.seg._y = this.seg.seg.by + -10 * Math.cos(this.t - 1);
   this.seg.seg.seg._y = this.seg.seg.seg.by + -10 * Math.cos(this.t - 2);
   this.seg.seg.seg.seg._y = this.seg.seg.seg.seg.by + -10 * Math.cos(this.t - 3);
}
function throwFruit()
{
   fruit = attachMovie("BolaFruit", "fruit" + getNextHighestDepth(), getNextHighestDepth());
   fruit._x = 730;
   fruit._y = 1680;
   fruit.vx = 30 + Math.random() * 5;
   fruit.vy = 0;
   fruit.id = "hit";
   fruit.funcName = "enemyHit";
   fruit.hitSpin = 0;
   fruit.hitVSpeed = -10;
   fruit.hitSpeed = 10;
   fruit.chooseTarget = function()
   {
      delete enemies[this._name];
      this.id = null;
      this._visible = false;
      delete this.onEnterFrame;
      _root.showSound("whack", this._x, this._y, 2);
      bola.fruitHits++;
      if(bola.fruitHits == 3 || bola.fruitHits == 6)
      {
         createEmptyMovieClip("talkWait", getNextHighestDepth());
         talkWait.onEnterFrame = function()
         {
            if(!char.jumping && !char.hurting)
            {
               delete this.onEnterFrame;
               _root.manualSay(char, "I might be able to\nduck those things.");
            }
         };
      }
   };
   enemies[fruit._name] = fruit;
   fruit.whackFunction = function()
   {
      delete enemies[this._name];
      this.id = null;
      this._visible = false;
      delete this.onEnterFrame;
      _root.showSound("pow", this._x, this._y, 2);
   };
   fruit.onEnterFrame = moveFruit;
}
function moveFruit()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._x > char._x + 400)
   {
      delete enemies[this._name];
      this.id = null;
      this._visible = false;
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setChomper()
{
   setPan(chomperPlatform, chomperTarget);
   chomper.id = "hit";
   chomper.funcName = "enemyHit";
   chomper.hitSpin = 0;
   chomper.hitVSpeed = -10;
   chomper.hitSpeed = 15;
   chomper.comicSound = "ouch";
   chomper.whackFunction = function()
   {
      delete enemies[this._name];
      this.id = null;
      _root.showSound("crunch", this._x, this._y, 2);
      chomperWall.id = null;
      this.onEnterFrame = function()
      {
         this._xscale = this._scale -= 20;
         this._y += 20;
         if(this._xscale <= 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      };
   };
   chomper.t = 0;
   chomper.onEnterFrame = moveChomper;
   tongue.id = "hit";
   tongue.funcName = "enemyHit";
   tongue.hitSpin = 0;
   tongue.hitVSpeed = -10;
   tongue.hitSpeed = 15;
   tongue.comicSound = "chomp";
   tongue._visible = false;
   tongue.bx = tongue._x;
   tongue.by = tongue._y;
   enemies[tongue._name] = tongue;
   tongue.whackFunction = function()
   {
      delete enemies[this._name];
      this.id = null;
      this._visible = false;
      delete this.onEnterFrame;
      _root.showSound("splat", this._x, this._y, 2);
      enemies[chomper._name] = chomper;
      chomper.gotoAndPlay("retract");
      delete chomper.onEnterFrame;
   };
}
function moveChomper()
{
   this.t++;
   if(this.t > 40)
   {
      this.t = 0;
      this.play();
      startTongue();
   }
}
function startTongue()
{
   tongue.t = 0;
   tongue._x = tongue.bx;
   tongue._y = tongue.by;
   tongue._visible = true;
   tongue.stretch._width = 0;
   tongue.onEnterFrame = function()
   {
      this.t += 0.15;
      this._x = this.bx + 400 * Math.sin(this.t);
      this._y = this.by - 20 * Math.sin(this.t);
      this.stretch._width = this._x - this.bx;
      if(this.t >= 3.141592653589793)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
}
function setSquibs()
{
   for(i = 1; i <= 5; i++)
   {
      squib = this["squib" + i];
      squib.id = "hit";
      squib.funcName = "enemyHit";
      squib.hitSpin = 0;
      squib.hitVSpeed = -10;
      squib.hitSpeed = 10;
      squib.comicSound = "ouch";
      enemies[squib._name] = squib;
      squib.whackFunction = function()
      {
         delete enemies[this._name];
         this.id = null;
         this._visible = false;
         delete this.onEnterFrame;
         _root.showSound("splat", this._x, this._y, 2);
      };
      squib.bx = squib._x;
      squib.by = squib._y;
      squib.vx = 0;
      squib.vy = 0;
      squib.jumping = false;
      squib.onEnterFrame = moveSquib;
   }
}
function moveSquib()
{
   if(!this.jumping && Math.random() * 30 < 1)
   {
      this.jumping = true;
      this.play();
      this.vy = -22;
      this.vx = -Math.random() * 5 - 5;
      this._xscale = 100;
      if(this._x < this.bx)
      {
         this.vx *= -1;
         this._xscale *= -1;
      }
   }
   if(this.jumping)
   {
      this.vy += gravity;
   }
   this._x += this.vx;
   this._y += this.vy;
   if(this._y >= this.by)
   {
      this.jumping = false;
      this.gotoAndStop(1);
      this._y = this.by;
      this.vx = 0;
      this.vy = 0;
   }
}
function bitmapArt(clip)
{
   clip.createEmptyMovieClip("bm", 1);
   clip.bm._x = clip.vectorArt._x;
   clip.bm._y = clip.vectorArt._y;
   clip.bmd = new flash.display.BitmapData(clip.vectorArt._width, clip.vectorArt._height, true, 16777215);
   clip.bm.attachBitmap(clip.bmd, 1);
   clip.bmd.draw(clip.vectorArt);
   clip.vectorArt._visible = false;
}
function setWheel()
{
   powerisOn = false;
   wheelHit.onRollOver = _root.useArrow;
   wheelHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   wheelHit.targetFunction = function()
   {
      startWheel();
   };
}
function startWheel()
{
   powerIsOn = true;
   wheelHit._visible = false;
   wheel.onEnterFrame = function()
   {
      this._rotation += 5;
   };
}
function setElevators()
{
   for(i = 1; i <= 5; i++)
   {
      elev = this["elevator" + i];
      bitmapArt(elev);
      if(i < 5)
      {
         elevPlatform = attachMovie("PlatformHit", "elevPlatform" + i, getNextHighestDepth());
         elev.by = elev._y;
         elev.vy = 0;
         elev.ay = 0;
         elev.onEnterFrame = verticalElevator;
      }
      else
      {
         elevPlatform = attachMovie("PlatformMovingHit2", "elevPlatform" + i, getNextHighestDepth());
         elev.bx = elev._x;
         elev.vx = 0;
         elev.ax = -0.5;
         elev.onEnterFrame = horizontalElevator;
      }
      elev.platform = elevPlatform;
      elev.platform._alpha = 0;
      elev.platform._x = elev._x;
      elev.platform._y = elev._y;
      elev.platform._width = elev._width;
   }
}
function verticalElevator()
{
   if(powerIsOn && char.currentHit == this.platform)
   {
      this.ay = -0.5;
   }
   else
   {
      this.ay = 1;
   }
   this.vy += this.ay;
   this.vy *= 0.9;
   this._y += this.vy;
   if(this._y < this.ty)
   {
      this.vy = 0;
      this._y = this.ty;
   }
   else if(this._y > this.by)
   {
      this.vy = 0;
      this._y = this.by;
   }
   this.platform._y = this._y;
}
function horizontalElevator()
{
   this.vx += this.ax;
   this.vx *= 0.9;
   this._x += this.vx;
   if(this._x < this.tx)
   {
      this.vx = 0;
      this._x = this.tx;
      this.ax *= -1;
   }
   else if(this._x > this.bx)
   {
      this.vx = 0;
      this._x = this.bx;
      this.ax *= -1;
   }
   this.platform._x = this._x;
   this.platform.speed = this.vx;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   loadMech();
}
baseGround = 3345;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Storage Room";
roomNo = 337;
hasItems = false;
var enemies = new Object();
var char = player;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
