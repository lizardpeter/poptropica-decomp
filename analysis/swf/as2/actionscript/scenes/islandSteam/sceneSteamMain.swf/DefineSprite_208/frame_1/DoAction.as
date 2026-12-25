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
   _root.checkNPCFriend(char1);
   setLever();
   setSkylight();
   if(char.avatar.checkItem(TOOL_NUM))
   {
      tool._visible = false;
   }
   else
   {
      setTool();
   }
   if(!char.avatar.checkItem(BATTERY_NUM))
   {
      setBattery();
   }
   else
   {
      garbage._visible = false;
   }
}
function init2()
{
}
function initSprocket()
{
}
function initSprocketTalk()
{
}
function setSkylight()
{
   if(char.avatar.checkEvent("steam_openedSkylight"))
   {
      openSkylight();
   }
   else
   {
      skylightExit._visible = false;
      skylight.onRollOver = _root.useArrow;
      skylight.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      skylight.targetFunction = function()
      {
         _root.manualSay(char,"It\'s bolted down.");
      };
   }
}
function openSkylight()
{
   skylight.nextFrame();
   delete skylight.onRollOver;
   delete skylight.onRelease;
   skylightExit._visible = true;
}
function useMultiTool()
{
   if(Math.abs(char._x - skylight._x) < 200 && Math.abs(char._y - skylight._y) < 200)
   {
      if(skylightExit._visible)
      {
         _root.manualSay(char,"I\'ve already opened\nthe skylight.");
      }
      else
      {
         skylight.targetFunction = function()
         {
            operateMultiTool();
         };
         skylight.onRelease();
      }
   }
   else
   {
      _root.manualSay(char,"I don\'t need to use the\nmulti-tool right here.");
   }
}
function operateMultiTool()
{
   _root.takeClick._visible = true;
   char.action("place");
   placeFunction = function()
   {
      placeFunction = null;
      openSkylight();
      char.avatar.completeEvent("steam_openedSkylight");
      _root.manualSay(char,"There we go!");
      _root.takeClick._visible = false;
   };
}
function setBattery()
{
   garbage.onRollOver = _root.useArrow;
   garbage.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   garbage.targetFunction = function()
   {
      char._xscale = - char.charScale;
      _root.takeClick._visible = true;
      _root.manualSay(char,"You know what they say,\none man\'s trash is another\nman\'s treasure.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.action("place");
      };
      placeFunction = function()
      {
         placeFunction = null;
         garbage._visible = false;
         _root.takeClick._visible = false;
         char.avatar.getItem(BATTERY_NUM);
         _root.pickedItem = BATTERY_NUM;
         _root.popup("getcard.swf");
      };
   };
}
function setTool()
{
   tool.onRollOver = _root.useArrow;
   tool.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   tool.targetFunction = function()
   {
      char._xscale = - char.charScale;
      _root.popup("SteamWorks/gearPuzzle.swf",true,true);
   };
}
function gearsCompleted()
{
   delete tool.onRollOver;
   delete tool.onRelease;
   tool.id = "hit";
   tool.item = TOOL_NUM;
   tool.funcName = "itemHit";
   tool.vy = 0;
   tool.ground = tool._y + 50;
   tool.onEnterFrame = function()
   {
      this.vy += 1;
      this._y += this.vy;
      if(this._y >= this.ground)
      {
         delete this.onEnterFrame;
      }
   };
   _root.popupClose.btnClose.onRelease();
}
function setLever()
{
   extendHit.id = null;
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
      char._xscale = - char.charScale;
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
               startExtendPlatform();
            }
         }
      };
   };
}
function startExtendPlatform()
{
   extendPlatform.play();
   extendHit.id = "hit";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = 2200;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 320;
hasItems = false;
TOOL_NUM = 201;
BATTERY_NUM = 202;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
