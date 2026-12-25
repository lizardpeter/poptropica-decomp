function useHelicopter()
{
   addHelicopter();
}
function addHelicopter()
{
   attachMovie("Helicopter", "heli", helicopterDepth);
   createEmptyMovieClip("heliString", helicopterDepth + 1);
   attachMovie("Hook", "hook", helicopterDepth + 2);
   if(char.avatar.checkEvent("boardwalk_crabGotBill"))
   {
      hook.gotoAndStop(1);
   }
   else if(char.avatar.checkEvent("boardwalk_caughtCrab"))
   {
      hook.gotoAndStop(3);
      if(_root.desc == "Arcade")
      {
         usingCrab = true;
      }
   }
   else if(char.avatar.checkEvent("boardwalk_usedFishSticks"))
   {
      hook.gotoAndStop(2);
      if(_root.desc == "Beach")
      {
         usingFishSticks = true;
         savedEndPinch = scene.endPinch;
         scene.endPinch = checkPinch;
      }
   }
   else if(_root.desc == "Beach")
   {
      settingCrabHint = true;
   }
   else if(_root.desc == "Arcade")
   {
      settingDollarHint = true;
   }
   scene.panChar = hook;
   drawHeliClick();
   _root.pointer.gotoAndStop("target");
   heli._x = hook._x = char._x;
   heli._y = hook._y = char._y - 50;
   heli.vx = 0;
   heli.vy = 0;
   heli.t = 0;
   heli.maxAccel = 10;
   hook.vx = 0;
   hook.vy = 0;
   heli.onEnterFrame = moveHelicopter;
   char.avatar.loadPart("item", "wimpy_remote");
}
function moveHelicopter()
{
   this.gx = _xmouse;
   this.gy = _ymouse;
   if(this.gy > scene.baseGround - 30)
   {
      this.gy = scene.baseGround - 30;
   }
   if(removingHelicopter)
   {
      this.gx = char._x;
      this.gy = char._y - 70;
   }
   this.dx = this.gx - this._x;
   this.dy = this.gy - this._y;
   if(removingHelicopter)
   {
      this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.d < 10)
      {
         removingHelicopter = false;
         _root.takeClick._visible = false;
         removeHelicopter();
      }
   }
   this.ax = this.dx / 20;
   this.ay = this.dy / 20;
   if(this.ax > this.maxAccel)
   {
      this.ax = this.maxAccel;
   }
   else if(this.ax < -this.maxAccel)
   {
      this.ax = -this.maxAccel;
   }
   if(this.ay > this.maxAccel)
   {
      this.ay = this.maxAccel;
   }
   else if(this.ay < -this.maxAccel)
   {
      this.ay = -this.maxAccel;
   }
   this.vx += this.ax;
   this.vy += this.ay;
   this.vx *= 0.7;
   this.vy *= 0.7;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation = this.vx;
   hook.gy = heli._y + 100;
   if(hook.gy > scene.baseGround - 10)
   {
      hook.gy = scene.baseGround - 10;
   }
   hook.dx = heli._x - hook._x;
   hook.dy = hook.gy - hook._y;
   hook.ax = hook.dx / 30;
   hook.ay = hook.dy / 30;
   hook.vx += hook.ax;
   hook.vy += hook.ay;
   hook.vx *= 0.85;
   hook.vy *= 0.85;
   hook._x += hook.vx;
   hook._y += hook.vy;
   hook._rotation = hook.vx * 2;
   heliString.clear();
   heliString.lineStyle(1, 16777215);
   heliString.moveTo(heli._x, heli._y);
   heliString.curveTo(heli._x, heli._y + 50, hook._x, hook._y);
   if(usingFishSticks || settingCrabHint)
   {
      crabDX = scene.crab._x - hook._x;
      crabDY = scene.crab._y - 50 - hook._y;
      crabD = Math.sqrt(crabDX * crabDX + crabDY * crabDY);
      if(scene.crab._currentframe < 54 && crabD < 70)
      {
         if(usingFishSticks)
         {
            scene.crab.gotoAndPlay("pinch");
         }
         else if(settingCrabHint)
         {
            settingCrabHint = false;
            doingCrabHint = true;
         }
      }
   }
   if(usingCrab || settingDollarHint)
   {
      dollarDX = scene.dollar._x - hook._x;
      dollarDY = scene.dollar._y - 80 - hook._y;
      dollarD = Math.sqrt(dollarDX * dollarDX + dollarDY * dollarDY);
      if(scene.dollar._currentframe == 1 && scene.dollar._visible && dollarD < 40)
      {
         if(usingCrab)
         {
            scene.dropCrab();
            usingCrab = false;
            hook.gotoAndStop(1);
            char.avatar.completeEvent("boardwalk_crabGotBill");
         }
         else if(settingDollarHint)
         {
            settingDollarHint = false;
            doingDollarHint = true;
         }
      }
   }
   if(char.charState == "stand")
   {
      char.action("read");
   }
   if(char.avatar.head.eyes.pupils._currentframe != 1)
   {
      char.avatar.head.eyes.pupils.gotoAndStop(1);
   }
}
function drawHeliClick()
{
   heliClick = _root.createEmptyMovieClip("boardwalkHelicopterOverlay", _root.getNextHighestDepth());
   heliClick.lineStyle(0, 0);
   heliClick.beginFill(0);
   heliClick.moveTo(0, 0);
   heliClick.lineTo(640, 0);
   heliClick.lineTo(640, 480);
   heliClick.lineTo(0, 480);
   heliClick.endFill();
   heliClick._alpha = 0;
   heliClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   heliClick.onPress = function()
   {
      removingHelicopter = true;
      _root.takeClick._visible = true;
      this._visible = false;
   };
}
function removeHelicopter()
{
   scene.panChar = char;
   heli.removeMovieClip();
   heliString.removeMovieClip();
   hook.removeMovieClip();
   heliClick._visible = false;
   heliClick.removeMovieClip();
   if(usingFishSticks)
   {
      scene.endPinch = savedEndPinch;
   }
   usingCrab = false;
   usingFishSticks = false;
   settingCrabHint = false;
   if(doingCrabHint)
   {
      doingCrabHint = false;
      _root.manualSay(char, "I don't think I'll be able\nto catch that crab without\nsome kind of bait.");
   }
   if(doingDollarHint)
   {
      doingDollarHint = false;
      _root.manualSay(char, "I can't snag it with the hook alone.\nI'll need to attach something that\ncan grab hold of the money.");
   }
   char.avatar.loadPart("item", char.avatar.itemFrame);
   char.charState = null;
}
function checkPinch()
{
   if(crabD < 30)
   {
      catchCrab();
   }
}
function catchCrab()
{
   scene.crab._visible = false;
   usingFishSticks = false;
   hook.gotoAndStop(3);
   char.avatar.completeEvent("boardwalk_caughtCrab");
}
function useFishSticks()
{
   if(char.avatar.checkItem(_parent.helicopterNum))
   {
      attachFishSticks();
   }
   else if(_root.desc == "Beach")
   {
      _root.manualSay(char, "I might be able to use this\nas crab bait, but I'll need\nsomething to hang it from.");
   }
   else
   {
      _root.manualSay(char, "There's no point in using\nthe fish sticks here.");
   }
}
function attachFishSticks()
{
   _root.takeClick._visible = true;
   _root.manualSay(char, "Maybe if I hang this\nfrom the helicopter\nI can use it as bait.");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      char.avatar.deleteItem(_parent.fishSticksNum);
      char.avatar.completeEvent("boardwalk_usedFishSticks");
      _root.pickedItem = _parent.helicopterNum;
      _root.popup("getcard.swf");
      _root.takeClick._visible = false;
   };
}
function useToyGrabber()
{
   char.avatar.itemFrame = "toyGrabberTemp";
   char.avatar.setParts();
}
function loadTokensHUD()
{
   _root.createEmptyMovieClip("tokensHUD", _root.popupDepth + 50);
   _root.tokensHUD.loadMovie("scenes/islandBoardwalk/assets/tokensHUD.swf");
}
function addToken()
{
   cookie.userData.boardwalkData.tokens++;
   char.avatar.setUserField("boardwalkData", cookie.userData.boardwalkData);
   if(!_root.tokensHUD._visible)
   {
      _root.tokensHUD._visible = true;
   }
   _root.tokensHUD.addToken();
}
function removeToken()
{
   cookie.userData.boardwalkData.tokens--;
   if(cookie.userData.boardwalkData.tokens < 0)
   {
      cookie.userData.boardwalkData.tokens = 0;
   }
   char.avatar.setUserField("boardwalkData", cookie.userData.boardwalkData);
   _root.tokensHUD.removeToken();
}
function placeRandomToken()
{
   token = scene.bg.createEmptyMovieClip("token" + scene.bg.getNextHighestDepth(), scene.bg.getNextHighestDepth());
   token._x = Math.random() * (scene.rightLimit - 100) + 50;
   token._y = 50;
   token.loadMovie("scenes/islandBoardwalk/assets/randomToken.swf");
}
function dumpPopcorn()
{
   createEmptyMovieClip("dumpPopcornClip", popcornDepth);
   dumpPopcornClip.loadMovie("scenes/islandBoardwalk/assets/popcornDump.swf");
   _root.takeClick._visible = true;
   if(_root.desc == "Beach")
   {
      scene.checkPopcorn();
   }
}
function useFakeVomit()
{
   if(char.charState != "stand")
   {
      return;
   }
   _root.takeClick._visible = true;
   char.action("place");
   scene.placeFunction = function()
   {
      delete scene.placeFunction;
      attachMovie("Vomit", "vomit", vomitDepth);
      vomit._x = char._x - 30 * char.dir;
      vomit._y = char._y;
      vomit.wait = 0;
      vomit.onEnterFrame = waitForVomit;
   };
}
function waitForVomit()
{
   this.wait++;
   if(this.wait > 60)
   {
      delete this.onEnterFrame;
      char.action("place");
      scene.placeFunction = function()
      {
         delete scene.placeFunction;
         vomit._visible = false;
         vomit.wait = 0;
         vomit.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 20)
            {
               delete this.onEnterFrame;
               this.removeMovieClip();
               _root.takeClick._visible = false;
               _root.manualSay(char, "Nobody here seems\nbothered by it.");
            }
         };
      };
   }
}
function loadSandals()
{
   for(i = 1; i <= 2; i++)
   {
      foot = char.avatar["foot" + i].inner;
      foot.createEmptyMovieClip("sandal", 10);
      foot.sandal.loadMovie("scenes/islandBoardwalk/assets/sandal.swf");
   }
   _root.manualSay(char, "They fit perfectly.");
   scene.equipFlipFlops();
}
function placeBird()
{
   bird = scene.bd.createEmptyMovieClip("bird" + scene.bd.getNextHighestDepth(), scene.bd.getNextHighestDepth());
   bird.loadMovie("scenes/islandBoardwalk/assets/bird.swf");
}
_root.nextFrame();
var nonMemberBlockActive = true;
scene = _parent;
char = _parent.char;
popcornDepth = 1;
vomitDepth = 2;
helicopterDepth = 5;
cookie = char.avatar.FunBrain_so.data;
if(!cookie.userData)
{
   cookie.userData = new Object();
}
if(!cookie.userData.boardwalkData)
{
   cookie.userData.boardwalkData = new Object();
   cookie.userData.boardwalkData.tokens = 0;
}
loadTokensHUD();
if((_root.isActiveMember() || testMode) && (_root.desc == "Leftside" || _root.desc == "FunHouseInterior"))
{
   placeRandomToken();
}
trace("non-member block active: " + nonMemberBlockActive);
if(nonMemberBlockActive && !_root.isActiveMember() && !testMode)
{
   if(_root.desc == "Leftside")
   {
      scene.createEmptyMovieClip("nonMemberBlockClip", scene.getNextHighestDepth());
      scene.nonMemberBlockClip._x = 4030;
      scene.nonMemberBlockClip._y = scene.baseGround;
      scene.nonMemberBlockClip.onEnterFrame = function()
      {
         if(char._x < this._x - 10)
         {
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            char.clickClipTarget(this);
         }
      };
      scene.nonMemberBlockClip.targetFunction = function()
      {
         _root.takeClick._visible = false;
         _root.popup("Boardwalk/nonMemberBlock.swf", true);
      };
   }
   else if(_root.desc == "Beach")
   {
      scene.createEmptyMovieClip("nonMemberBlockClip", scene.getNextHighestDepth());
      scene.nonMemberBlockClip._x = 1080;
      scene.nonMemberBlockClip._y = 512;
      scene.nonMemberBlockClip.onEnterFrame = function()
      {
         if(char._x > this._x + 10)
         {
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            char.clickClipTarget(this);
         }
         this._x = scene.DetectorGuy._x - 210;
      };
      scene.nonMemberBlockClip.targetFunction = function()
      {
         _root.takeClick._visible = false;
         _root.popup("Boardwalk/nonMemberBlock.swf", true);
      };
   }
}
if(_root.desc == "Leftside" || _root.desc == "BoardwalkMain" || _root.desc == "Arcade" || _root.desc == "Beach")
{
   placeBird();
   placeBird();
   placeBird();
}
