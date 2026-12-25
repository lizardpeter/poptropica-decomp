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
   var _loc3_;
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
      _loc3_.loadClip("scenes/islandSteam/assets/mech.swf",mech);
      createEmptyMovieClip("mechLoadCheck",getNextHighestDepth());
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
      createEmptyMovieClip("sprocket",getNextHighestDepth());
      sprocket.loadMovie("scenes/islandSteam/assets/sprocket.swf");
   }
   if(char.avatar.checkEvent("steam_sprocketFollows") || _root.desc == "SteamShop")
   {
      loadSprocket();
   }
   setElevators();
   if(char.avatar.checkEvent("steam_beatBoss"))
   {
      i = 1;
      while(i <= 3)
      {
         this["squib" + i]._visible = false;
         i++;
      }
      runner._visible = false;
      helimonster._visible = false;
   }
   else
   {
      setMonsters();
   }
   if(player._x < 70)
   {
      player._x = 70;
   }
   if(mech._x < 70)
   {
      mech._x = 70;
   }
}
function init2()
{
}
function setMonsters()
{
   setSquibs();
   if(char._y < 1300)
   {
      setHelimonster();
   }
   else
   {
      helimonster._visible = false;
   }
   setRunner();
}
function setRunner()
{
   runner.id = "hit";
   runner.funcName = "enemyHit";
   runner.hitSpin = 0;
   runner.hitVSpeed = -20;
   runner.hitSpeed = 5;
   runner.comicSound = "ouch";
   enemies[runner._name] = runner;
   runner.whackFunction = runner.toxinFunction = function()
   {
      _root.showSound("splat",this._x,this._y,2);
      this.numHits++;
      resetRunner();
   };
   runner.chooseTarget = function()
   {
   };
   runner.numHits = 0;
   runner.bx = runner._x;
   runner.by = runner._y;
   runner.pivotY = runner.by;
   runner.vx = -18;
   runner.vy = 0;
   runner.t = 0;
   runner.onEnterFrame = moveRunner;
}
function moveRunner()
{
   this.t += 1;
   if(this._x < 315 && this.canFall)
   {
      this.vy += gravity;
      this.pivotY += this.vy;
   }
   this._y = this.pivotY + 6 * Math.sin(this.t);
   this._x += this.vx;
   if(this._x < -50)
   {
      resetRunner();
   }
}
function resetRunner()
{
   runner.head.gotoAndStop(Math.ceil(Math.random() * runner.head._totalframes));
   runner.t = 0;
   runner.vy = 0;
   runner._x = runner.bx;
   if(char._y < runner.by + 400)
   {
      runner.canFall = true;
      runner._y = runner.pivotY = runner.by;
   }
   else
   {
      runner.canFall = false;
      runner._y = runner.pivotY = baseGround - 65;
   }
}
function setHelimonster()
{
   helimonster.id = "hit";
   helimonster.funcName = "enemyHit";
   helimonster.hitSpin = 0;
   helimonster.hitVSpeed = -10;
   helimonster.hitSpeed = 10;
   enemies[helimonster._name] = helimonster;
   helimonster.whackFunction = helimonster.toxinFunction = function()
   {
      _root.showSound("splat",this._x,this._y,2);
      this._x = this.bx;
      this._y = this.by;
      this.tx = this._x;
      this.ty = this._y;
      this.wait = 0;
      this.numHits++;
      if(this.numHits > 2)
      {
         delete enemies[this._name];
         this.id = null;
         this._visible = false;
         delete this.onEnterFrame;
      }
   };
   helimonster.chooseTarget = function()
   {
      _root.showSound("whack",this._x,this._y + 70,3);
      this.wait = 150;
      if(this._x > char._x)
      {
         this.vx = 15;
         this.tx = char._x + 300;
      }
      else
      {
         this.vx = -15;
         this.tx = char._x - 300;
      }
   };
   helimonster.numHits = 0;
   helimonster.bx = helimonster._x;
   helimonster.by = helimonster._y;
   helimonster.vx = 0;
   helimonster.vy = 0;
   helimonster.tx = helimonster._x;
   helimonster.ty = helimonster._y;
   helimonster.aMax = 2;
   helimonster.damp = 0.95;
   helimonster.swing.vr = 0;
   helimonster.wait = 51;
   helimonster.onEnterFrame = moveHelimonster;
}
function moveHelimonster()
{
   this.wait++;
   if(this.wait > 200)
   {
      this.tx = char._x;
      if(char == mech)
      {
         this.ty = char._y - char.talkHeight;
      }
      else
      {
         this.ty = char._y - char.charScale;
      }
   }
   this.ax = (this.tx - this._x) / 80;
   this.ay = (this.ty - this._y) / 80;
   if(this.ax > this.aMax)
   {
      this.ax = this.aMax;
   }
   else if(this.ax < - this.aMax)
   {
      this.ax = - this.aMax;
   }
   if(this.ay > this.aMax)
   {
      this.ay = this.aMax;
   }
   else if(this.ay < - this.aMax)
   {
      this.ay = - this.aMax;
   }
   this.vx += this.ax;
   this.vy += this.ay;
   this.vx *= this.damp;
   this.vy *= this.damp;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation = this.vx;
   this.swing._rotation += this.vx / 2;
   this.swing.ar = (- this.swing._rotation) / 20;
   this.swing.vr += this.swing.ar;
   this.swing.vr *= 0.9;
   this.swing._rotation += this.swing.vr;
}
function setSquibs()
{
   i = 1;
   while(i <= 3)
   {
      squib = this["squib" + i];
      squib.id = "hit";
      squib.funcName = "enemyHit";
      squib.hitSpin = 0;
      squib.hitVSpeed = -10;
      squib.hitSpeed = 10;
      squib.comicSound = "ouch";
      enemies[squib._name] = squib;
      squib.whackFunction = squib.toxinFunction = function()
      {
         delete enemies[this._name];
         this.id = null;
         this._visible = false;
         delete this.onEnterFrame;
         _root.showSound("splat",this._x,this._y,2);
      };
      squib.bx = squib._x;
      squib.by = squib._y;
      squib.vx = 0;
      squib.vy = 0;
      squib.jumping = false;
      squib.onEnterFrame = moveSquib;
      i++;
   }
}
function moveSquib()
{
   if(!this.jumping && Math.random() * 30 < 1)
   {
      this.jumping = true;
      this.play();
      this.vy = -22;
      this.vx = (- Math.random()) * 5 - 5;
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
   clip.createEmptyMovieClip("bm",1);
   clip.bm._x = clip.vectorArt._x;
   clip.bm._y = clip.vectorArt._y;
   clip.bmd = new flash.display.BitmapData(clip.vectorArt._width,clip.vectorArt._height,true,16777215);
   clip.bm.attachBitmap(clip.bmd,1);
   clip.bmd.draw(clip.vectorArt);
   clip.vectorArt._visible = false;
}
function setElevators()
{
   i = 1;
   while(i <= 5)
   {
      elev = this["elevator" + i];
      bitmapArt(elev);
      if(i > 1)
      {
         elevPlatform = attachMovie("PlatformHit","elevPlatform" + i,getNextHighestDepth());
         elev.by = elev._y;
         elev.vy = 0;
         elev.ay = 0;
         elev.onEnterFrame = verticalElevator;
      }
      else
      {
         elevPlatform = attachMovie("PlatformMovingHit2","elevPlatform" + i,getNextHighestDepth());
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
      if(i == 2)
      {
         elev.isExit = true;
      }
      i++;
   }
}
function verticalElevator()
{
   if(char.currentHit == this.platform && !this.isExit || this.isExit && char._y <= this._y && useTargetControl)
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
   loadMech();
}
baseGround = 2468;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Steam Tunnels";
roomNo = 340;
hasItems = false;
var enemies = new Object();
var char = player;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
