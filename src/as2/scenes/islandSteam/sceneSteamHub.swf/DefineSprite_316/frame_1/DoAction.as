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
   setLever();
   setRotatingArm();
   setBridge();
   setHatch();
   setElevator();
}
function init2()
{
}
function initSprocket()
{
   if(char.avatar.checkItem(CRAB_NUM) && !char.avatar.checkEvent("steam_openedHatch"))
   {
      setCrabCheck();
   }
}
function setElevator()
{
   if(char.avatar.checkEvent("steam_mazeDone"))
   {
      elevatorIsOn = true;
      hand1.t = hand2.t = 0;
      hand1.onEnterFrame = hand2.onEnterFrame = function()
      {
         this.t += 0.3;
         this._rotation = 130 + 20 * Math.sin(this.t);
      };
   }
   elevator.onRollOver = _root.useArrow;
   elevator.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   elevator.targetFunction = function()
   {
      if(elevatorIsOn)
      {
         openElevator();
      }
      else
      {
         _root.manualSay(char, "I think this is an\nelevator, but it doesn't\nseem to be powered up.");
      }
   };
}
function openElevator()
{
   _root.takeClick._visible = true;
   elevator.play();
   char.setMask(elevatorMask);
   elevator.wait = 0;
   elevator.onEnterFrame = function()
   {
      if(this.wait == 20)
      {
         char.vSpeed = -10;
         char.airControl = false;
      }
      if(this.wait > 20)
      {
         char.speed = 2.5;
         char.vSpeed -= 2;
      }
      this.wait++;
      if(this.wait > 60)
      {
         delete this.onEnterFrame;
         char.loadScene("CaptainsTower", 740, 400);
      }
   };
}
function setBridge()
{
   if(char.avatar.checkEvent("steam_droppedBridge"))
   {
      finishBridge();
   }
   else
   {
      bridgeHit.id = null;
      bridgeExit._visible = false;
      terminal.onRollOver = _root.useArrow;
      terminal.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      terminal.targetFunction = function()
      {
         _root.manualSay(char, "This must be the terminal\nfor powering the bridge.");
      };
   }
}
function wonBattery()
{
   delete terminal.onRollOver;
   delete terminal.onRelease;
   dropBridge();
   _root.popupClose.btnClose.onRelease();
}
function useBattery()
{
   if(Math.abs(char._x - terminal._x) < 300)
   {
      if(!bridgeExit._visible)
      {
         terminal.targetFunction = function()
         {
            if(char.avatar.checkItem(BRDIDGEKEY_NUM))
            {
               _root.steamBatteryNum = 3;
               _root.popup("SteamWorks/SteamBattery.swf", true, true);
            }
            else
            {
               _root.manualSay(char, "Looks like I don't have\nthe right battery key\nattachment for this terminal.");
            }
         };
         terminal.onRelease();
      }
      else
      {
         _root.manualSay(char, "I've already powered the bridge.");
      }
   }
   else
   {
      _root.manualSay(char, "I don't need to use the\nsteam battery right here.");
   }
}
function dropBridge()
{
   _root.takeClick._visible = true;
   bridge.onEnterFrame = function()
   {
      _x = Math.random() * 2 - 1;
      _y = Math.random() * 2 - 1;
      this._rotation += 0.5;
      if(this._rotation >= 76)
      {
         delete this.onEnterFrame;
         _x = 0;
         _y = 0;
         _root.takeClick._visible = false;
         char.avatar.completeEvent("steam_droppedBridge");
         finishBridge();
      }
   };
}
function finishBridge()
{
   bridge._rotation = 76;
   bridgeHit.id = "hit";
   bridgeExit._visible = true;
}
function setLever()
{
   lever.onRollOver = _root.useArrow;
   lever.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   lever.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete this.onRollOver;
      delete this.onRelease;
      char._xscale = -char.charScale;
      char.action("pointitem");
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 10)
         {
            if(this.art._rotation > -30)
            {
               this.art._rotation -= 5;
            }
            else
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               startRotatingArm();
               this.wait = 0;
               _root.takeClick._visible = true;
               panChar = rArm;
               this.onEnterFrame = function()
               {
                  this.wait++;
                  if(this.wait > 60)
                  {
                     delete this.onEnterFrame;
                     _root.takeClick._visible = false;
                     panChar = char;
                  }
               };
            }
         }
      };
   };
}
function setHatch()
{
   crab._visible = false;
   if(char.avatar.checkEvent("steam_openedHatch"))
   {
      hatch.play();
   }
   else
   {
      hatch.id = "hit";
      hatchExit._visible = false;
      hatch.onRollOver = _root.useArrow;
      hatch.onRelease = function()
      {
         _root.manualSay(char, "It's too hot!");
      };
      hatch.heat.t = 0;
      hatch.heat.onEnterFrame = function()
      {
         this.t += 0.1;
         this._alpha = 30 * Math.sin(this.t) + 50;
      };
   }
}
function setCrabCheck()
{
   gotHint = false;
   canUseCrab = true;
   hatch.onEnterFrame = function()
   {
      if(Math.abs(char._x - this._x) < 300 && Math.abs(char._y - this._y) < 200)
      {
         if(!gotHint && Math.abs(sprocket.vx) < 1)
         {
            gotHint = true;
            _root.manualSay(char, "Hmm, seems like\nhe wants to help.");
         }
         sprocket.targetClip = hatchTarget;
         if(char._x < this._x)
         {
            sprocket.targetOffset = 10;
         }
         else
         {
            sprocket.targetOffset = -10;
         }
         if(sprocket.faceFrame != 2)
         {
            sprocket.changeFace(2);
         }
      }
      else
      {
         gotHint = false;
         sprocket.targetClip = char;
      }
   };
}
function useCrab()
{
   if(Math.abs(char._x - hatch._x) < 300 && Math.abs(char._y - hatch._y) < 200)
   {
      tryCrab();
   }
   else
   {
      _root.manualSay(char, "There's no point in\nusing the crab right here.");
   }
}
function tryCrab()
{
   if(canUseCrab)
   {
      delete hatch.onEnterFrame;
      _root.takeClick._visible = true;
      _root.manualSay(char, "Hey, can you give me\na hand with this crab?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         startCrabDrop();
      };
   }
   else
   {
      _root.manualSay(char, "The water in this crab\ncould cool down the hatch,\nbut it's sealed in the glass!");
   }
}
function startCrabDrop()
{
   panChar = sprocket;
   hatchTarget.wait = 0;
   sprocket.targetClip = hatchTarget;
   hatchTarget._x = char._x;
   hatchTarget._y = char._Y;
   crab.onEnterFrame = function()
   {
      this._x = sprocket._x;
      this._y = sprocket._y - 50;
   };
   hatchTarget.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 40)
      {
         sprocket.changeFace(3);
         crab._visible = true;
         this._x = hatch._x;
         this._y = hatch._y - 600;
      }
      else if(this.wait == 120)
      {
         sprocket.changeFace(2);
         crab.vy = 0;
         crab.onEnterFrame = function()
         {
            this.vy += 1;
            this._y += this.vy;
         };
      }
      else if(this.wait == 160)
      {
         _root.showSound("splat", 320, 470, 3, true);
      }
      else if(this.wait == 200)
      {
         char.avatar.completeEvent("steam_openedHatch");
         _root.manualSay(char, "That did the trick. Thanks!");
         delete this.onEnterFrame;
         sprocket.targetClip = char;
         panChar = char;
         _root.takeClick._visible = false;
         delete crab.onEnterFrame;
         crab._visible = false;
         hatch.nextFrame();
         hatch.onRelease = function()
         {
            char.clickClipTarget(this);
         };
         hatch.targetFunction = function()
         {
            delete this.onRollOver;
            delete this.onRelease;
            hatch.play();
            hatchExit._visible = true;
         };
      }
   };
}
function setRotatingArm()
{
   rArm.r = rArm._x - rPlatform._x;
   rArm.offsetY = rHit._y - rPlatform._y;
   rArm._rotation = -45;
   positionPlatform();
}
function startRotatingArm()
{
   rArm.speed = 1;
   rArm.onEnterFrame = moveArm;
}
function moveArm()
{
   this._rotation += this.speed;
   positionPlatform();
   rHit.speed = this.speed * 3.8 * Math.sin(this.radians);
}
function positionPlatform()
{
   rArm.radians = 3.141592653589793 * rArm._rotation / 180;
   rPlatform._x = rArm._x - rArm.r * Math.cos(rArm.radians);
   rPlatform._y = rArm._y - rArm.r * Math.sin(rArm.radians);
   rHit._x = rPlatform._x;
   rHit._y = rPlatform._y + rArm.offsetY;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 3000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hub Exterior";
roomNo = 327;
hasItems = false;
CRAB_NUM = 204;
BRDIDGEKEY_NUM = 207;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
