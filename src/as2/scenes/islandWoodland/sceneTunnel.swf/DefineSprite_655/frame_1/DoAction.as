function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("woodland_dryadWebBroken"))
   {
      dryadBlockBroken = true;
      dryadWeb.gotoAndStop("broken");
      dryadBlock.id = "nohit";
   }
   if(char.avatar.checkEvent("woodland_bogWebBroken"))
   {
      bogBlockBroken = true;
      bogWeb.gotoAndStop("broken");
      bogBlock.id = "nohit";
   }
   if(char.avatar.checkEvent("woodland_stoneMoved"))
   {
      stoneMoved = true;
      bigStone._x = 840;
      bigStone._rotation -= 60;
      trollExit._visible = true;
   }
   else
   {
      trollExit._visible = false;
   }
   this.onEnterFrame = powerCheck;
   for(i = 0; i < 4; i++)
   {
      this["s" + i].onRollOver = _root.useArrow;
      this["s" + i].onRelease = function()
      {
         this.gotoAndPlay("hide");
      };
   }
}
function init2()
{
}
function powerCheck()
{
   if(stoneMoved == false)
   {
      if(sharedContent.strengthEquipped)
      {
         if(bigStone.hit.hitTest(char))
         {
            stoneMoved = true;
            runStone();
         }
         bigStone.hit.onRollOver = _root.useArrow;
         bigStone.hit.onRelease = function()
         {
            _root.manualSay(char, "This pebble won't\nslow me down!");
         };
      }
      else
      {
         bigStone.hit.onRollOver = _root.useArrow;
         bigStone.hit.onRelease = function()
         {
            _root.manualSay(char, "This is way too\nheavy to move!");
         };
      }
   }
   if(sharedContent.flightEquipped)
   {
   }
   else
   {
   }
   if(dryadBlockBroken == false)
   {
      if(sharedContent.speedEquipped)
      {
         if(char.speed > 8 || char.speed < -8)
         {
            dryadBlock.id = "nohit";
            if(dryadBlock.hitTest(char))
            {
               dryadWeb.play();
               dryadBlockBroken = true;
               char.avatar.completeEvent("woodland_dryadWebBroken");
            }
         }
         else
         {
            dryadBlock.id = "hit";
         }
      }
      else
      {
         dryadBlock.id = "hit";
      }
   }
   if(bogBlockBroken == false)
   {
      if(sharedContent.speedEquipped)
      {
         if(char.speed > 8 || char.speed < -8)
         {
            bogBlock.id = "nohit";
            if(bogBlock.hitTest(char))
            {
               bogWeb.play();
               bogBlockBroken = true;
               char.avatar.completeEvent("woodland_bogWebBroken");
            }
         }
         else
         {
            bogBlock.id = "hit";
         }
      }
      else
      {
         bogBlock.id = "hit";
      }
   }
}
function runStone()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.airControl = false;
   char.currentHit = stonePlat;
   stoneTarget._x = 1120;
   char.clickClipTarget(stoneTarget);
   stoneTarget.targetFunction = function()
   {
      if(char._xscale < 0)
      {
         char._xscale *= -1;
      }
      char.action("push");
      bigStone.onEnterFrame = function()
      {
         this._x--;
         this._rotation -= 0.5;
         char.speed = -0.8;
         if(this._x < 840)
         {
            _root.takeClick._visible = false;
            char.action("stand");
            trollExit._visible = true;
            char.avatar.completeEvent("woodland_stoneMoved");
            delete bigStone.hit.onRollOver;
            delete bigStone.hit.onRelease;
            delete this.onEnterFrame;
         }
      };
   };
}
baseGround = 2720;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Tunnels";
roomNo = 629;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
var dryadBlockBroken = false;
var bogBlockBroken = false;
var stoneMoved = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
