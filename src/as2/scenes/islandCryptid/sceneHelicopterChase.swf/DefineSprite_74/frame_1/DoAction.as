function doRetry()
{
   char.loadScene("HelicopterChase", 1342, 570);
}
function doQuit()
{
   char.loadScene("MansionExterior", 4087, 1015);
}
function init()
{
   numHits = 7;
   for(i = 1; i <= 3; i++)
   {
      curHit = this["h" + i];
      curHit.funcName = "platformMovingHit";
      setHover(curHit, 0);
   }
   setHover(helicopter1, 0);
   for(i = 4; i <= 7; i++)
   {
      curHit = this["h" + i];
      curHit.funcName = "platformMovingHit";
      setHover(curHit, 1);
   }
   setHover(helicopter2, 1);
   setHover(gas, 1);
   onEnterFrame = makeClouds;
   bigfoot.t = 0;
   bigfoot.vy = 0;
   bigfoot.ay = 0;
   bigfoot.onEnterFrame = moveBigfoot;
   setGas();
}
function init2()
{
   _root.manualSay(char, "I hope I don't regret this!");
}
function useShears()
{
   if(char.currentHit != bigfootHit)
   {
      _root.manualSay(char, "I can't reach the rope\nfrom here. I'll need to get\ndown on the cage.");
   }
   else if(!openedGas)
   {
      _root.manualSay(char, "Gretchen would just come\nfor him again. I need to find\na way to stop her first.");
   }
   else
   {
      cutRope();
   }
}
function cutRope()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(bigfootHit);
   bigfootHit.targetFunction = function()
   {
      char.avatar.loadPart("item", "gardener");
      char.action("place");
   };
   placeFunction = function()
   {
      ropeIsCut = true;
      bigfoot.ay = 1.5;
   };
}
function setGas()
{
   gas.onRollOver = _root.useArrow;
   gas.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   gas.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "Gretchen won't get\nfar without fuel!");
      char._xscale = char.charScale;
      delete this.onRelease;
      char.sayFunction = function()
      {
         delete this.sayFunction;
         gas.vx = 20;
         gas.vy = 0;
         gas.onEnterFrame = function()
         {
            this.vy += 0.5;
            this._x += this.vx;
            this._y += this.vy;
            if(this._y > downLimit)
            {
               delete this.onEnterFrame;
               this._visible = false;
            }
         };
         rope.createEmptyMovieClip("gasDrops", 10);
         rope.gasDrops.depth = 0;
         rope.gasDrops.onEnterFrame = makeDrops;
         openedGas = true;
      };
   };
}
function makeDrops()
{
   this.depth++;
   drop = this.attachMovie("GasDrop", "drop" + this.depth, this.depth);
   drop._x = helicopter2._x - 250 + Math.random() * 4;
   drop._y = helicopter2._y - 60 + Math.random() * 4;
   drop._rotation = Math.random() * 360;
   drop._xscale = drop._yscale = Math.random() * 50 + 50;
   drop.vx = 8 + Math.random() * 4;
   drop.vy = 0;
   drop.onEnterFrame = moveDrop;
   if(this.depth == 60)
   {
      _root.takeClick._visible = false;
      _root.manualSay(char, "Uh oh. I'd better\nget Bigfoot and get\nout of here!");
   }
}
function moveDrop()
{
   this.vy += 0.5;
   this._x += this.vx;
   this._y += this.vy;
   if(this._x > panChar._y + 300)
   {
      this.removeMovieClip();
   }
}
function moveBigfoot()
{
   if(!ropeIsCut)
   {
      lineTarget._x = this._x;
      lineTarget._y = this._y;
   }
   else
   {
      lineTarget._x += (helicopter2._x - lineTarget._x) / 12;
      lineTarget._y += (helicopter2._y + 250 - lineTarget._y) / 12;
   }
   this.t += 0.05;
   this._rotation = -8 + 4 * Math.sin(this.t);
   bigfootHit._rotation = this._rotation;
   rope.clear();
   rope.lineStyle(9, 5260054);
   rope.moveTo(lineTarget._x, lineTarget._y - 10);
   rope.lineTo(helicopter2._x, helicopter2._y);
   rope.lineStyle(6, 14666892);
   rope.moveTo(lineTarget._x, lineTarget._y - 10);
   rope.lineTo(helicopter2._x, helicopter2._y);
   if(Math.random() * 40 < 1)
   {
      bigfoot.head.nextFrame();
   }
   this.vy += this.ay;
   this._y = bigfootHit._y += this.vy;
}
function makeClouds()
{
   if(Math.random() * 5 < 1)
   {
      cloud = attachMovie("Cloud1", "cloud" + getNextHighestDepth(), getNextHighestDepth());
      cloud._x = -500;
      cloud._y = Math.random() * downLimit;
      cloud._xscale = cloud._yscale = Math.random() * 75 + 25;
      if(Math.random() < 0.5)
      {
         cloud._xscale *= -1;
      }
      cloud.vx = Math.random() * 10 + 25;
      cloud.onEnterFrame = moveCloud;
   }
   if(char._y > baseGround - 10)
   {
      delete this.onEnterFrame;
      if(ropeIsCut)
      {
         char.loadScene("BigfootCave", 830, -400);
      }
      else
      {
         _root.popup("Cryptid/loseScreen.swf");
      }
   }
}
function moveCloud()
{
   this._x += this.vx;
   if(this._x > rightLimit + 500)
   {
      this.removeMovieClip();
   }
}
function setHover(clip, t)
{
   clip.t = t;
   clip.bx = clip._x;
   clip.by = clip._y;
   clip.onEnterFrame = hover;
}
function hover()
{
   this.t += 0.06;
   this._x = this.bx + 60 * Math.sin(this.t / 2);
   this.speed = 1.6 * Math.cos(this.t / 2);
   this._y = this.by + 60 * Math.sin(this.t);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char1.checkHits = true;
   char1.ground = baseGround;
   _root.nextFrame();
}
baseGround = 2500;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Gretchen Helicopter Chase";
roomNo = 0;
_root.makeBackground();
_root.loadSceneChars(0);
