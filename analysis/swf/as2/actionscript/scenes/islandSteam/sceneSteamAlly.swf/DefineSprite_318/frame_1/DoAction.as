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
   if(mech._x > blockHit._x)
   {
      mech._x = blockHit._x - 150;
   }
   setTeeter();
   setTerminal1();
   setTerminal2();
   if(char.avatar.checkEvent("steam_brokeVines"))
   {
      hideVines();
   }
   else
   {
      setVines();
   }
   sullysKey._visible = false;
   if(char.avatar.checkItem(CRAB_NUM) && char.avatar.checkItem(SULLYSKEY_NUM))
   {
      crab._visible = false;
   }
   else
   {
      setCrab();
   }
   if(char.avatar.checkItem(VINE_NUM) || char.avatar.checkEvent("steam_usedVine"))
   {
      oldVine._visible = false;
      oldVine.id = null;
   }
   if(char.avatar.checkItem(CRANK_NUM) || char.avatar.checkEvent("steam_usedCrank"))
   {
      crank._visible = false;
      crank.id = null;
   }
}
function init2()
{
}
function setCrab()
{
   crab.init();
   crab.onRollOver = _root.useArrow;
   crab.onRelease = function()
   {
      _root.manualSay(char,"Well isn\'t that cute.");
   };
}
function setTeeter()
{
   r1 = tp1._x - teeterArm._x;
   r2 = tp2._x - teeterArm._x;
   teeterArm.onEnterFrame = function()
   {
      if(char.currentHit == mp1)
      {
         this._rotation += 0.5;
         radians = 3.141592653589793 * this._rotation / 180;
         tp1._x = this._x + r1 * Math.cos(radians);
         tp1._y = this._y + r1 * Math.sin(radians);
         mp1._x = tp1._x;
         mp1._y = tp1._y - 52;
         mp1.speed = -2 * Math.sin(radians);
         tp2._x = this._x + r2 * Math.cos(radians);
         tp2._y = this._y + r2 * Math.sin(radians);
         mp2._x = tp2._x;
         mp2._y = tp2._y - 52;
         if(this._rotation > 40)
         {
            mp1.speed = 0;
            delete this.onEnterFrame;
         }
      }
   };
}
function hideVines()
{
   i = 1;
   while(i <= 5)
   {
      vine = this["vine" + i];
      vine._visible = false;
      i++;
   }
}
function setVines()
{
   vinesExit._visible = false;
   vinesHit.onRollOver = _root.useArrow;
   vinesHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   vinesHit.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char,"These enormous weeds are\nblocking the entrance.");
   };
   numVines = 5;
   i = 1;
   while(i <= 5)
   {
      vine = this["vine" + i];
      enemies[vine._name] = vine;
      vine.whackFunction = function()
      {
         delete enemies[this._name];
         this.vx = (- mech.dir) * 10;
         this.vy = -2;
         this.onEnterFrame = removeVine;
         numVines--;
         if(numVines < 1)
         {
            showEntrance();
         }
      };
      i++;
   }
}
function removeVine()
{
   this.vy += gravity;
   this._y += this.vy;
   this._x += this.vx;
   this._rotation += mech.dir;
   if(this._y > downLimit + 100)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function showEntrance()
{
   _root.manualSay(char,"All clear now!");
   char.avatar.completeEvent("steam_brokeVines");
   vinesHit._visible = false;
   vinesExit._visible = true;
}
function setTerminal1()
{
   if(char.avatar.checkEvent("steam_openedShop"))
   {
      openShop();
   }
   else
   {
      shopExit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      shopExit.targetFunction = function()
      {
         _root.manualSay(char,"This door is locked.");
      };
      terminal1.onRollOver = _root.useArrow;
      terminal1.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      terminal1.targetFunction = function()
      {
         _root.manualSay(char,"It\'s a steam terminal.");
      };
   }
}
function openShop()
{
   shopDoor.play();
   shopExit.targetFunction = function()
   {
      char.exitRoom(this);
   };
}
function setTerminal2()
{
   if(char.avatar.checkEvent("steam_openedQuarters"))
   {
      openQuarters();
   }
   else
   {
      quartersExit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      quartersExit.targetFunction = function()
      {
         _root.manualSay(char,"This door is locked.");
      };
      terminal2.onRollOver = _root.useArrow;
      terminal2.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      terminal2.targetFunction = function()
      {
         _root.manualSay(char,"It\'s a steam terminal.");
      };
   }
}
function openQuarters()
{
   quartersDoor.play();
   quartersExit.targetFunction = function()
   {
      char.exitRoom(this);
   };
}
function wonBattery()
{
   if(_root.steamBatteryNum == 1)
   {
      char.avatar.completeEvent("steam_openedShop");
      delete terminal1.onRollOver;
      delete terminal1.onRelease;
      openShop();
   }
   else
   {
      char.avatar.completeEvent("steam_openedQuarters");
      delete terminal2.onRollOver;
      delete terminal2.onRelease;
      openQuarters();
   }
   _root.popupClose.btnClose.onRelease();
}
function useBattery()
{
   if(Math.abs(char._x - terminal1._x) < 300 && Math.abs(char._y - terminal1._y) < 200)
   {
      if(!char.avatar.checkEvent("steam_openedShop"))
      {
         terminal1.targetFunction = function()
         {
            if(char.avatar.checkItem(SULLYSKEY_NUM))
            {
               _root.steamBatteryNum = 1;
               _root.popup("SteamWorks/SteamBattery.swf",true,true);
            }
            else
            {
               _root.manualSay(char,"Looks like I don\'t have\nthe right battery key\nattachment for this terminal.");
            }
         };
         terminal1.onRelease();
      }
      else
      {
         _root.manualSay(char,"I\'ve already opened this door.");
      }
   }
   else if(Math.abs(char._x - terminal2._x) < 300 && Math.abs(char._y - terminal2._y) < 200)
   {
      if(!char.avatar.checkEvent("steam_openedQuarters"))
      {
         terminal2.targetFunction = function()
         {
            if(char.avatar.checkItem(QUARTERSKEY_NUM))
            {
               _root.steamBatteryNum = 2;
               _root.popup("SteamWorks/SteamBattery.swf",true,true);
            }
            else
            {
               _root.manualSay(char,"Looks like I don\'t have\nthe right battery key\nattachment for this terminal.");
            }
         };
         terminal2.onRelease();
      }
      else
      {
         _root.manualSay(char,"I\'ve already opened this door.");
      }
   }
   else
   {
      _root.manualSay(char,"I don\'t need to use the\nsteam battery right here.");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadMech();
}
baseGround = 2650;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Gear Ally";
roomNo = 324;
hasItems = false;
VINE_NUM = 200;
CRAB_NUM = 204;
SULLYSKEY_NUM = 205;
QUARTERSKEY_NUM = 210;
CRANK_NUM = 211;
var enemies = new Object();
var char = player;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
