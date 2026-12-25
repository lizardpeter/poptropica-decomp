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
   setHole();
   setGlass();
}
function init2()
{
}
function setGlass()
{
   if(char.avatar.checkEvent("steam_usedDynamite"))
   {
      bgVector.nextFrame();
      _root.makeBackground();
   }
   else
   {
      glassExit._visible = false;
   }
}
function setHole()
{
   if(char.avatar.checkEvent("steam_openedHole"))
   {
      openHole();
   }
   else
   {
      holeExit._visible = false;
      hole.onRollOver = _root.useArrow;
      hole.onRelease = function()
      {
         _root.manualSay(char, "The ground looks\nweak in this spot.");
      };
      setCrane();
      setCrackCheck();
   }
}
function setCrackCheck()
{
   crackCheck.onEnterFrame = function()
   {
      if(this.hitTest(char.hit))
      {
         delete this.onEnterFrame;
         char.mouseFollow = false;
         _root.manualSay(sprocket, "Careful, the ground looks\nweak in that spot.");
      }
   };
}
function setCrane()
{
   crane.setMask(craneMask);
   crane.by = crane._y;
   craneLevers.onRollOver = _root.useArrow;
   craneLevers.onRelease = function()
   {
      char.clickClipTarget(craneTarget);
   };
   craneTarget.targetFunction = function()
   {
      _root.popup("SteamWorks/craneLevers.swf", true);
   };
}
function startCrane(val1, val2, val3) /*: 5 4 3 2 */
{
   craneLevers.lever1._y = craneLevers.by + val1;
   craneLevers.lever2._y = craneLevers.by + val2;
   craneLevers.lever3._y = craneLevers.by + val3;
   crane.gy = crane.by + (val1 + val2 + val3) * 1.3;
   _root.takeClick._visible = true;
   panChar = crane;
   crane.wait = 0;
   crane.onEnterFrame = moveCrane;
}
function moveCrane()
{
   this.wait++;
   if(this.wait > 20)
   {
      if(this._y > 2380)
      {
         hole.nextFrame();
         this.mag = 8;
         this.t = 0;
         this.vy = 0;
         this.onEnterFrame = breakHole;
         return;
      }
      if(this.gy < this._y)
      {
         this._y -= 4;
      }
      else if(this.gy > this._y)
      {
         this._y += 4;
      }
      if(Math.abs(this.gy - this._y) < 4)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = false;
         panChar = char;
      }
   }
}
function breakHole()
{
   this.t += 1;
   _x = this.mag * Math.sin(this.t);
   if(this.mag > 0)
   {
      this.mag -= 0.2;
   }
   this._y += this.vy;
   this.vy += gravity;
   if(this._y > downLimit + 1400)
   {
      delete this.onEnterFrame;
      openHole();
      _root.takeClick._visible = false;
      panChar = char;
      _root.manualSay(char, "Oops. Did I do that?");
      char.avatar.completeEvent("steam_openedHole");
   }
}
function openHole()
{
   hole.nextFrame();
   holeExit._visible = true;
   delete hole.onRollOver;
   delete hole.onRelease;
   delete craneLevers.onRollOver;
   delete craneLevers.onRelease;
   crane._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Production Zone";
roomNo = 331;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
