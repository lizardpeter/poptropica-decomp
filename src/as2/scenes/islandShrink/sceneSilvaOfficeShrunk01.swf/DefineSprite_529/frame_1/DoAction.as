function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 7686703, 0, "casual", "SRcj", 1, 1, "SRcj", "SRcj", "astroChance", 1, 1, "SRcj", 1);
   char1.avatar.nextFrame();
   char1.isMasked = true;
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "angry", "skiMask", 1, "SRsilva", "SRsilva", "SRsilva", "frenchman", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.isMasked = true;
   char2._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   setPan();
   setSilva();
   setShrinkables();
   setGun();
   setAnts();
}
function init2()
{
}
function doRetry()
{
   char.loadScene(_root.desc, 3320, 1290);
}
function doQuit()
{
   char.loadScene("SilvaOfficeShrunk02", 1200, 420);
}
function setPan()
{
   createEmptyMovieClip("panClip", getNextHighestDepth());
   panChar = panClip;
   panClip.onEnterFrame = function()
   {
      this._x = char._x;
      this._y = char._y - 100;
   };
}
function setSilva()
{
   char2._visible = false;
}
function setShrinkables()
{
   shrinkablesArray = new Array();
   numShrinkables = 18;
   for(i = 1; i <= numShrinkables; i++)
   {
      s = this["shrinkable" + i];
      _root.convertToBitmap(s.vectorArt, true);
      s.hit = this["shrinkHit" + i];
      s.hit._alpha = 0;
      shrinkablesArray.push(s);
   }
   onEnterFrame = checkShrinkableHits;
   mirror = shrinkable18;
   globe = shrinkable13;
   shrinkTarget._visible = false;
}
function checkShrinkableHits()
{
   char.currentShrinkable = null;
   shrinkTarget._x = char._x;
   shrinkTarget._y = char._y;
   for(i = 0; i < shrinkablesArray.length; i++)
   {
      s = shrinkablesArray[i];
      if(s.hit && s.hit.hitTest(char.coordinates.x, char.coordinates.y - 50, true))
      {
         char.currentShrinkable = s;
         curShrinkablesIndex = i;
         shrinkTarget._x = s._x;
         shrinkTarget._y = s._y;
         return;
      }
   }
}
function setGun()
{
   _root.convertToBitmap(gun.vectorArt, true);
   gun.vx = 0;
   gun.vy = 0;
   gun.damp = 0.8;
   gun.aiming = false;
   gun.wait = 90;
   gun.laserWidth = 0;
   gun.onEnterFrame = moveGun;
}
function moveGun()
{
   this.dx = char._x - this._x;
   this.dy = char._y - 80 - this._y;
   this.theta = Math.atan2(this.dy, this.dx);
   this._rotation = 180 * this.theta / 3.141592653589793;
   if(this.firing)
   {
      fireGun();
      this.gx = char._x - 120;
      this.gy = char._y - 290;
   }
   else if(this.aiming)
   {
      powerUp();
      this.gx = char._x - 100;
      this.gy = char._y - 250;
      if(this.gx < 50)
      {
         this.gx = 50;
      }
   }
   else
   {
      this.gx = char._x - 300;
      this.gy = char._y - 600;
      this.wait++;
      if(this.wait > 140)
      {
         this.wait = 0;
         this.aiming = true;
      }
   }
   this.vx += (this.gx - this._x) / 40;
   this.vy += (this.gy - this._y) / 40;
   this.vx *= this.damp;
   this.vy *= this.damp;
   this._x += this.vx;
   this._y += this.vy;
}
function powerUp()
{
   if(gun.powerGlow._alpha < 100)
   {
      gun.powerGlow._alpha += 2;
   }
   else
   {
      gun.firing = true;
   }
   pp = gun.attachMovie("PowerParticle", "pp" + gun.getNextHighestDepth(), gun.getNextHighestDepth());
   pp._x = Math.random() * 400 - 200;
   pp._y = Math.random() * 400 - 200;
   pp._xscale = pp._yscale = 0;
   pp._rotation = Math.random() * 360;
   pp._alpha = Math.random() * 30 + 30;
   pp.onEnterFrame = movePowerParticle;
}
function fireGun()
{
   explode();
   if(gun.laserWidth < 20)
   {
      gun.laserWidth += 3;
   }
   fg.clear();
   fg.lineStyle(gun.laserWidth, 59034, 75);
   fg.moveTo(gun._x, gun._y);
   fg.lineTo(gun._x + gun.dx, gun._y + gun.dy);
   if(char.currentShrinkable == mirror)
   {
      fg.lineTo(gun._x - 400, gun._y - 300);
      gun.powerGlow._alpha += 18;
   }
   if(gun.powerGlow._alpha > 0)
   {
      gun.powerGlow._alpha -= 20;
   }
   else
   {
      gun.firing = false;
      gun.aiming = false;
      fg.clear();
      gun.laserWidth = 0;
      if(char.currentShrinkable == null)
      {
         shrinkClip(char);
      }
      else if(char.currentShrinkable == mirror)
      {
         shrinkSilva();
      }
      else
      {
         shrinkClip(char.currentShrinkable);
      }
   }
}
function movePowerParticle()
{
   this._xscale = this._yscale += 3;
   this._x += -this._x / 12;
   this._y += -this._y / 12;
   if(Math.abs(this._x) < 5 && Math.abs(this._y) < 5)
   {
      this.removeMovieClip();
   }
}
function explode()
{
   for(i = 1; i <= 4; i++)
   {
      dot = fg.attachMovie("PowerParticle", "pp" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
      dot._x = char._x;
      dot._y = char._y - 80;
      dot._xscale = dot._yscale = Math.random() * 50 + 50;
      dot.vx = Math.random() * 40 - 20;
      dot.vy = Math.random() * 40 - 20;
      dot.onEnterFrame = moveExplosion;
   }
}
function moveExplosion()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 5;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function shrinkClip(clip)
{
   shrinkGlow.strength = 2;
   clip.filters = [shrinkGlow];
   shrinkablesArray.splice(curShrinkablesIndex, 1);
   clip.onEnterFrame = shrink;
   if(clip == shrinkable12)
   {
      shrinkGlobe();
   }
   else if(clip == char)
   {
      char.action("falling");
      _root.takeClick._visible = true;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 40)
         {
            delete onEnterFrame;
            _root.popup("Shrink/loseScreen.swf", true, false, true);
         }
      };
   }
}
function shrink()
{
   shrinkGlow.strength -= 0.2;
   this.filters = [shrinkGlow];
   this._xscale = this._yscale += (25 - this._xscale) / 8;
   if(this._xscale <= 26)
   {
      this.filters = null;
      delete this.onEnterFrame;
   }
}
function shrinkGlobe()
{
   globe.wall = attachMovie("WallHit", "globeWall", getNextHighestDepth());
   globe.platform = attachMovie("PlatformHit", "globePlatform", getNextHighestDepth());
   globe.wall._alpha = 0;
   globe.platform._alpha = 0;
   globe.vx = 9;
   globe.vy = -5;
   globe.ground = 1180;
   globe.radius = 230;
   globe.wall._width = globe.radius - 20;
   globe.wall._height = globe.radius;
   globe.platform._width = globe.radius - 60;
   globe.onEnterFrame = moveGlobe;
}
function moveGlobe()
{
   this._xscale = this._yscale += (50 - this._xscale) / 8;
   if(this._y < this.ground)
   {
      this.vy += gravity;
      this._y += this.vy;
   }
   else
   {
      this._y = this.ground;
      this.vx *= 0.9;
   }
   this._x += this.vx;
   this._rotation += this.vx / 2;
   this.wall._x = this._x;
   this.wall._y = this._y + 20;
   this.platform._x = this._x;
   this.platform._y = this._y - this.radius / 2 + 18;
   if(char.currentWallHit == this.wall && (char.pushLeft || char.pushRight))
   {
      this.vx = -char.dir * 2;
   }
}
function shrinkSilva()
{
   _root.takeClick._visible = true;
   gun.vx = 0;
   gun.vy = 0;
   gun.powerGlow._visible = false;
   gun.onEnterFrame = dropGun;
   char2._visible = true;
   panChar = char2;
   char2._y = -1000;
   createEmptyMovieClip("cryCheck", getNextHighestDepth());
   cryCheck.onEnterFrame = function()
   {
      if(char2.charState == "stand" && !char2.engaged)
      {
         char2.action("cry");
      }
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 100)
      {
         delete onEnterFrame;
         panChar = char;
         char.clickClipTarget(silvaTarget);
         silvaTarget.targetFunction = talkToSilva;
      }
   };
}
function talkToSilva()
{
   _root.manualSay(char, "Welcome to my world!\nI hope you like your new\nhome with the ants.");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char2, "Let me out of heeeeeere!");
      char2.sayFunction = function()
      {
         char1.onPress();
         char1._x = char1.targetX = 2500;
         char1.interaction = "phrase";
         char1.talkyText = "Great work! Now flip the shrink\nray switch to ''grow''!";
         char1.sayFunction = function()
         {
            _root.takeClick._visible = false;
            char1.talkyText = "Once we're back to normal\nsize, I have an idea for a\nnew science project.";
            _root.manualSay(char1, char1.talkyText);
            char1.sayFunction = function()
            {
               char1.action("proud");
            };
            setSwitch();
         };
         delete this.sayFunction;
         this.onPress = function()
         {
            _root.manualSay(this, "Let me out of heeeeeere!");
         };
      };
   };
}
function dropGun()
{
   this._rotation -= 1;
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > 1200)
   {
      delete this.onEnterFrame;
      this._y = 1190;
      this._x = 2650;
      this._rotation = 173;
      this.swapDepths(char1);
      shrinkable1._visible = shrinkable2._visible = false;
   }
}
function setSwitch()
{
   gun.handHit.onRollOver = _root.useArrow;
   gun.handHit.onRelease = function()
   {
      char.clickClipTarget(switchTarget);
   };
   switchTarget.targetFunction = function()
   {
      _root.takeClick._visible = true;
      createEmptyMovieClip("blueOverlay", getNextHighestDepth());
      blueOverlay.lineStyle(0, 0, 0);
      blueOverlay.beginFill(33778);
      blueOverlay.moveTo(0, 0);
      blueOverlay.lineTo(rightLimit, 0);
      blueOverlay.lineTo(rightLimit, downLimit);
      blueOverlay.lineTo(0, downLimit);
      blueOverlay.endFill();
      blueOverlay._alpha = 0;
      useTargetControl = true;
      char.clickTarget(char1._x + 100, char1._y);
      char.avatar.completeEvent("shrink_capturedSilva");
      gun.hand.onEnterFrame = function()
      {
         if(this._rotation < 15)
         {
            this._rotation += 2;
         }
         else
         {
            powerUp();
            blueOverlay._alpha += 1;
            if(blueOverlay._alpha > 100)
            {
               delete this.onEnterFrame;
               char.loadScene("SchoolCafetorium", 2280, 676);
            }
         }
      };
   };
}
function setAnts()
{
   for(i = 1; i <= 12; i++)
   {
      ant = antContainer.ants.attachMovie("Ant", "ant" + i, i);
      ant._x = Math.random() * antContainer.antMask._width;
      ant._y = Math.random() * antContainer.antMask._height;
      ant._xscale = ant._yscale = Math.random() * 50 + 50;
      ant._rotation = Math.random() * 360;
      ant.vr = 0;
      ant.v = Math.random() * 1 + 1;
      ant._alpha = 50;
      ant.t = 0;
      ant.onEnterFrame = moveAnt;
   }
}
function moveAnt()
{
   if(Math.random() * 30 < 1)
   {
      this.vr = Math.random() * 4 - 2;
   }
   this._rotation += this.vr;
   this.radians = 3.141592653589793 * this._rotation / 180;
   this._x += -this.v * Math.cos(this.radians);
   this._y += -this.v * Math.sin(this.radians);
   if(this._x > antContainer.antMask._width + 10)
   {
      this._x = -10;
   }
   else if(this._x < -10)
   {
      this._x = antContainer.antMask._width + 10;
   }
   if(this._y > antContainer.antMask._height - 20)
   {
      this._rotation += (90 - this._rotation) / 8;
   }
   else if(this._y < 80)
   {
      this._rotation += (-90 - this._rotation) / 8;
   }
   this.t += this.v / 5;
   this._rotation += 2 * Math.sin(this.t);
   this.clear();
   this.lineStyle(1, 0, 70);
   for(i = 1; i <= 6; i++)
   {
      this.moveTo(0, 0);
      if(i > 3)
      {
         this.lineTo(8 * Math.sin(this.t + i), 6);
      }
      else
      {
         this.lineTo(8 * Math.sin(this.t + i), -6);
      }
   }
}
baseGround = 1290;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Silvas Office Chase";
roomNo = 475;
var shrinkGlow = new flash.filters.GlowFilter(59034, 100, 20, 20, 2);
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(2);
