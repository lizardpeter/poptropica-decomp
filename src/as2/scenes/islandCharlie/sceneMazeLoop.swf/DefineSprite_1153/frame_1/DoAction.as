function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setNavigator();
   setTubes();
}
function init2()
{
   if(char.avatar.FunBrain_so.data.charlie_fallingIntoMaze)
   {
      char.avatar.FunBrain_so.data.charlie_fallingIntoMaze = false;
      tubeMask._visible = false;
   }
   else
   {
      startTubeEntrance();
   }
}
function startTubeEntrance()
{
   _root.takeClick._visible = true;
   savedCharEnterFrame = char.onEnterFrame;
   delete char.onEnterFrame;
   char._x = 1130;
   char._y = 384;
   char.setMask(tubeMask);
   char._visible = false;
   createEmptyMovieClip("cameraPan", getNextHighestDepth());
   panChar = cameraPan;
   cameraPan._x = 1130;
   cameraPan._y = 330;
   cameraPan.onEnterFrame = function()
   {
      this._y += 2;
      char._x = 1130;
      if(this._y > 384)
      {
         dropFromTube();
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 20)
            {
               delete this.onEnterFrame;
               char.setMask(null);
               _root.takeClick._visible = false;
            }
         };
      }
   };
}
function dropFromTube()
{
   panChar = char;
   char._visible = true;
   char._xscale = char.charScale;
   char.speed = -12;
   char.vSpeed = -5;
   char.airControl = false;
   char.mouseFollow = false;
   char.avatar.gotoAndStop("spinning");
   char.spin = 10;
   char.onEnterFrame = savedCharEnterFrame;
}
function setNavigator()
{
   navPath = [0];
   navStage = 0;
   setFloor();
   navigator.setMask(navigatorMask);
   gears.setMask(gearsMask);
   navigator.upY = navigator._y;
   navigator.downY = navigator._y + 150;
   navigator._y = navigator.downY;
   navigator.vy = 0;
   navigator.ay = 0;
   navigator.targetRotation = 0;
   navigator.vr = 0;
   navigator.onEnterFrame = updateNavigator;
   for(i = 1; i <= 4; i++)
   {
      sel = navigator["selection" + i];
      sel._alpha = 0;
      sel.targetAlpha = 0;
      sel.num = i;
      sel.onRollOver = selectionRollOver;
      sel.onRollOut = selectionRollOut;
      sel.onRelease = selectionClick;
      sel.onEnterFrame = updateSelection;
      switch(i)
      {
         case 1:
            sel.navPath = [-1, 1, -1, -1, 1];
            break;
         case 2:
            sel.navPath = [1, 1, -1, 1, 1];
            break;
         case 3:
            sel.navPath = [1, -1, -1, 1, 1];
            break;
         case 4:
            sel.navPath = [-1, -1, -1, 1, 1];
            break;
      }
   }
   candyRadius = 138;
   candyRadians = 0;
   numCandies = 12;
   candies = new Array();
   for(i = 1; i <= numCandies; i++)
   {
      candy = candyConveyer.attachMovie("Candy", "candy" + i, i);
      candy.gotoAndStop(i % candy._totalframes + 1);
      candy.radians = i * 2 * 3.141592653589793 / numCandies;
      candies.push(candy);
   }
   if(char.avatar.checkEvent("charlie_wonJuicingGame") && char.avatar.checkEvent("charlie_rescuedMike") && char.avatar.checkEvent("charlie_rescuedVeruca") && char.avatar.checkEvent("charlie_rescuedAugustus") && !char.avatar.checkEvent("charlie_savedCharlie"))
   {
      navigator.selection1.t = 0;
      navigator.selection1.onEnterFrame = function()
      {
         this.t += 0.3;
         this._alpha = 50 * Math.sin(this.t) + 50;
      };
   }
}
function setFloor()
{
   fldFloor.text = "B " + (navStage + 1);
}
function updateNavigator()
{
   if(char.currentHit == mainPlatform && navStage == 0)
   {
      this.targetY = this.upY;
   }
   else
   {
      this.targetY = this.downY;
   }
   this.ay = (this.targetY - this._y) / 20;
   this.vy += this.ay;
   this.vy *= 0.8;
   this._y += this.vy;
   this.dial._rotation += (this.targetRotation - this.dial._rotation) / 4;
   this.targetVR = navPath[navStage];
   this.vr += (this.targetVR - this.vr) / 10;
   this.wheel._rotation += this.vr * 2;
   candyRadians += this.vr / 40;
   for(i = 0; i < candies.length; i++)
   {
      candy = candies[i];
      candy._x = -candyRadius * Math.cos(candyRadians + candy.radians);
      candy._xscale = candy._yscale = 70 + 30 * Math.sin(candyRadians + candy.radians);
      candy._alpha = 300 * Math.sin(candyRadians + candy.radians);
      if(candy._alpha > 100)
      {
         candy._alpha = 100;
      }
   }
   if(navPath[0] != 0 && gears.onEnterFrame == undefined && char.currentHit == mainPlatform)
   {
      gears.r = 0;
      gears.vr = 0;
      gears.ar = 0;
      gears.onEnterFrame = moveGears;
   }
}
function moveGears()
{
   this.targetR = navPath[navStage] * 90;
   this.ar = (this.targetR - this.r) / 40;
   this.vr += this.ar;
   this.vr *= 0.9;
   this.r += this.vr;
   this.gear1._rotation = this.r;
   this.gear2._rotation = -this.gear1._rotation;
}
function selectionRollOver()
{
   _root.useArrow();
   this.targetAlpha = 100;
}
function selectionRollOut()
{
   this.targetAlpha = 0;
}
function selectionClick()
{
   this._alpha = 0;
   navPath = this.navPath;
   navigator.targetRotation = -16 * (this.num - 2.5);
   navigator.vr = 0;
   char.avatar.FunBrain_so.data.charlie_mazeDestination = this.num;
}
function updateSelection()
{
   this._alpha += (this.targetAlpha - this._alpha) / 4;
}
function checkNav()
{
   gears.gear1._rotation = gears.gear2._rotation = 0;
   delete gears.onEnterFrame;
   if(navPath[0] != 0 && char._x < rightLimit / 2 == navPath[navStage] < 0)
   {
      navStage++;
      if(navStage >= navPath.length)
      {
         delete onEnterFrame;
         delete navigator.onEnterFrame;
         char.loadScene("MazeEnd", 356, -300);
         leavingScene = true;
         downLimit = -_root.camera._y + 480;
      }
   }
   else
   {
      resetNav();
   }
   setFloor();
}
function resetNav()
{
   navStage = 0;
   navPath = [0];
   navigator.targetRotation = 0;
   navigator.vr = 0;
}
function setTubes()
{
   tubeLeft.candyBalls.onEnterFrame = addLeftCandyBall;
   tubeRight.candyBalls.onEnterFrame = addRightCandyBall;
}
function addLeftCandyBall()
{
   if(Math.random() < 0.7)
   {
      return;
   }
   cb = this.attachMovie("CandyBall", "candyBall" + this.getNextHighestDepth(), this.getNextHighestDepth());
   cb.gotoAndStop(Math.ceil(Math.random() * cb._totalframes));
   cb._y = Math.random() * 20 - 10;
   cb.vx = 10 + Math.random() * 2;
   cb.vy = 0;
   cb.onEnterFrame = moveLeftCandyBall;
}
function moveLeftCandyBall()
{
   this.vy += 0.8;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > 200)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function addRightCandyBall()
{
   if(Math.random() < 0.7)
   {
      return;
   }
   cb = this.attachMovie("CandyBall", "candyBall" + this.getNextHighestDepth(), this.getNextHighestDepth());
   cb.gotoAndStop(Math.ceil(Math.random() * cb._totalframes));
   cb._y = Math.random() * 30 - 15;
   cb.vx = -8 - Math.random() * 3;
   cb.onEnterFrame = moveRightCandyBall;
}
function moveRightCandyBall()
{
   this._x += this.vx;
   if(this._x < -180)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function doTiling()
{
   if(char._x < tileWidth / 2)
   {
      char._x = tileWidth / 2;
   }
   else if(char._x > rightLimit - tileWidth / 2)
   {
      char._x = rightLimit - tileWidth / 2;
   }
   if(char._y > 3 * tileHeight - tileHeight / 2 + 150)
   {
      checkNav();
      if(!leavingScene)
      {
         shiftX = centerOffset * (2 * (char._x < rightLimit / 2) - 1);
         shiftY = -2 * tileHeight;
         char._x += shiftX;
         char._y += shiftY;
         _root.camera._x -= shiftX;
         _root.camera._y -= shiftY;
      }
   }
}
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
baseGround = downLimit;
sizeGuide._visible = false;
roomName = "Maze Loop";
roomNo = 721;
tileWidth = 640;
tileHeight = 480;
centerOffset = 770;
_root.makeBackground();
onEnterFrame = doTiling;
_root.loadSceneChars(0);
