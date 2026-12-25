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
   gear.setMask(gearMask);
   if(char.avatar.checkEvent("steam_openedWindmill"))
   {
      openWindmill();
   }
   else
   {
      moveWindmill();
   }
}
function init2()
{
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
function openWindmill()
{
   doorExit._visible = true;
   bladeWall.id = null;
   windmill._rotation = 45;
   wp1._rotation = 45;
   wp2._rotation = -45;
}
function startSpin()
{
   spinning = true;
   windmill.speed = 1;
   windmill.accel = 0.02;
   bladeWall.id = null;
   _root.takeClick._visible = true;
   panChar = sprocket;
   sprocket.interaction = "phrase";
   sprocket.talkyText = "I can unlock that door for\nyou, but it will take\nsome time. Find a way\nto stop the sails.";
   _root.manualSay(sprocket, sprocket.talkyText);
   sprocket.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = char;
      _root.takeClick._visible = false;
   };
}
function stopSpin()
{
   char.avatar.completeEvent("steam_openedWindmill");
   panChar = sailsTarget;
   gearHit._visible = false;
   sprocket.targetClip = doorExit;
   sprocket.changeFace(3);
   gear.onEnterFrame = function()
   {
      this._rotation += -4 * windmill.speed;
      if(windmill._rotation > 0)
      {
         windmill.accel = 0;
      }
      if(windmill._rotation >= 45)
      {
         delete this.onEnterFrame;
         delete windmill.onEnterFrame;
         delete wp1.onEnterFrame;
         delete wp2.onEnterFrame;
         windmill._rotation = 45;
         panChar = sprocket;
         sprocket.talkyText = "All done! The door\nshould be unlocked now.";
         _root.manualSay(sprocket, sprocket.talkyText);
         sprocket.sayFunction = function()
         {
            delete this.sayFuncion;
            sprocket.targetClip = char;
            panChar = char;
            _root.takeClick._visible = false;
            openWindmill();
         };
      }
   };
   if(windmill._rotation > 0)
   {
      windmill._rotation -= 180;
   }
}
function useMultiTool()
{
   if(char.avatar.checkEvent("steam_openedWindmill"))
   {
      _root.manualSay(char, "My work is done here.");
   }
   else if(Math.abs(char._x - gear._x) < 200 && Math.abs(char._y - gear._y) < 100)
   {
      gearHit.targetFunction = function()
      {
         if(spinning)
         {
            _root.takeClick._visible = true;
            _root.manualSay(char, "This should do the trick.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               stopSpin();
            };
         }
         else
         {
            _root.manualSay(char, "This gear is stuck.\nI can't even turn it\nwith the multi-tool!");
         }
      };
      char.clickClipTarget(gearHit);
   }
   else
   {
      _root.manualSay(char, "I don't need to use\nthe multi-tool right here.");
   }
}
function moveWindmill()
{
   doorExit._visible = false;
   bladeBlock.onRollOver = _root.useArrow;
   bladeBlock.onRelease = function()
   {
      _root.manualSay(char, "The door is blocked\nby this large sail.");
   };
   gearHit.onRollOver = _root.useArrow;
   gearHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   gearHit.targetFunction = function()
   {
      _root.manualSay(char, "This can only be\nturned with a wrench.");
   };
   enemies.bladeBlock = bladeBlock;
   bladeBlock.whackFunction = function()
   {
      this._visible = false;
      delete enemies[this._name];
      _root.showSound("boom", this._x, this._y, 3);
      startSpin();
   };
   bitmapArt(windmill);
   windmill.accel = 0;
   windmill.speed = 0;
   windmill.onEnterFrame = function()
   {
      this.speed += this.accel;
      this.speed *= 0.98;
      this._rotation += this.speed;
   };
   wp1.onEnterFrame = wp2.onEnterFrame = turnPlatforms;
}
function turnPlatforms()
{
   this._rotation += windmill.speed;
   if(this._rotation > 90 || this._rotation < -90)
   {
      this._rotation += 180;
   }
   if(Math.abs(this._rotation) > 60)
   {
      this.id = null;
      if(char.currentHit == this)
      {
         char.currentHit = null;
         char.ground = baseGround;
      }
   }
   else
   {
      this.id = "hit";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadMech();
}
baseGround = 1882;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hibernation Exterior";
roomNo = 338;
hasItems = false;
var enemies = new Object();
var char = player;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
