function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed",10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris",11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
   setFalls();
   if(char.avatar.checkEvent("west_fixedClock"))
   {
      finishClock();
   }
   else
   {
      setClock();
   }
   onEnterFrame = makeRandomMotes;
}
function init2()
{
}
function finishClock()
{
   finishedClock = true;
   gear1.onEnterFrame = function()
   {
      this._rotation += 1;
      gear2._rotation -= 1;
   };
}
function setClock()
{
   clockHit.onRollOver = _root.useArrow;
   clockHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   clockHit.targetFunction = function()
   {
      _root.manualSay(char,"These gears are rusted\nin place. I\'d need oil to\nloosen them up.");
   };
}
function useOil()
{
   if(finishedClock)
   {
      _root.manualSay(char,"It\'s already fixed.");
   }
   else if(char._x < 700 && char._y < 440)
   {
      clockHit.onRelease();
      clockHit.targetFunction = function()
      {
         _root.takeClick._visible = true;
         _root.manualSay(char,"Let\'s take a closer look\ninside this machinery.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            _root.popup("West/clockGears.swf",true);
         };
      };
   }
   else
   {
      _root.manualSay(char,"I might be able to use this\non those gears, but I\'ll need\nto get up there first.");
   }
}
function winGears()
{
   _root.takeClick._visible = false;
   _root.manualSay(char,"That did the trick!");
   char.avatar.completeEvent("west_fixedClock");
   finishClock();
   delete clockHit.onRollOver;
   delete clockHit.onRelease;
   _root.popupBack.btnClose.onRelease();
}
function loseGears()
{
   _root.takeClick._visible = false;
   _root.manualSay(char,"That didn\'t work. Maybe\nI should try again.");
   _root.popupBack.btnClose.onRelease();
}
function makeRandomMotes()
{
   if(Math.random() < 0.5)
   {
      return undefined;
   }
   makeMote(- _root.camera._x + Math.random() * 640,- _root.camera._y + Math.random() * 480,Math.random() * 4 - 2,Math.random() * 2);
}
function makeMote(moteX, moteY, moteVX, moteVY)
{
   mote = bg.createEmptyMovieClip("mote" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
   mote.attachBitmap(moteBitmap,1);
   mote._x = moteX;
   mote._y = moteY;
   mote._alpha = 50;
   mote.vx = moteVY;
   mote.vy = moteVY;
   mote.onEnterFrame = moveMote;
}
function moveMote()
{
   this.vy += 0.2;
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 0.5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function setFalls()
{
   i = 1;
   while(i <= 8)
   {
      fallHit = this["fallHit" + i];
      fallHit.clip = this["fallPlatform" + i];
      fallHit.by = fallHit._y;
      fallHit.onEnterFrame = checkFallHit;
      i++;
   }
   i = 1;
   while(i <= 2)
   {
      beamPlatform = this["beamPlatform" + i];
      beamPlatform.hit = this["beamHit" + i];
      beamPlatform.hit.id = null;
      beamPlatform.ground = beamPlatform.hit._y;
      beamPlatform.vy = 0;
      beamPlatform.pulley = this["pulley" + i];
      beamPlatform.fallFunction = function()
      {
         this.hit.id = "hit";
         _root.takeClick._visible = false;
         panChar = char;
         if(this.hit._name == "beamHit2")
         {
            this.onEnterFrame = tiltBeam;
         }
      };
      tie = this["tie" + i];
      tie.clip = beamPlatform;
      tie.onRollOver = _root.useArrow;
      tie.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      tie.targetFunction = function()
      {
         delete this.onRollOver;
         delete this.onRelease;
         _root.takeClick._visible = true;
         char.action("place");
         curClip = this.clip;
         placeFunction = function()
         {
            panChar = curClip;
            curClip.wait = 0;
            curClip.onEnterFrame = function()
            {
               this.wait++;
               if(this.wait > 20)
               {
                  this.onEnterFrame = dropPlatform;
               }
            };
            curClip.pulley.onEnterFrame = function()
            {
               if(this._alpha > 0)
               {
                  this._alpha -= 5;
               }
               else
               {
                  delete this.onEnterFrame;
                  this._visible = false;
               }
            };
         };
      };
      i++;
   }
}
function tiltBeam()
{
   if(char.currentHit == this.hit)
   {
      this._rotation += ((char._x - this._x) / 10 - this._rotation) / 4;
   }
   else
   {
      this._rotation += (- this._rotation) / 4;
   }
   if(this._rotation < 0)
   {
      this._rotation = 0;
   }
   this.hit._rotation = this._rotation;
}
function checkFallHit()
{
   if(char.currentHit == this)
   {
      this.wait++;
      this._y = this.clip._y = this.by + 1 * Math.sin(this.wait * 2);
      if(this.wait > 7)
      {
         delete this.onEnterFrame;
         char.platformOff();
         this.id = null;
         this.clip.vy = 0;
         this.clip.ground = baseGround + 4;
         this.clip.onEnterFrame = dropPlatform;
      }
   }
   else
   {
      this.wait = 0;
   }
}
function dropPlatform()
{
   this.vy += gravity;
   this._y += this.vy;
   if(this._y >= this.ground)
   {
      delete this.onEnterFrame;
      this._y = this.ground;
      this.fallFunction();
      i = 1;
      while(i <= 200)
      {
         makeMote(this._x + Math.random() * this._width - this._width / 2,this._y,Math.random() * 20 - 10,Math.random() * 20 - 10);
         i++;
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1214;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Clock Tower Interior";
roomNo = 401;
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
var moteBitmap = new flash.display.BitmapData(2,2,false,4294967295);
_root.makeBackdrop();
_root.makeForeground();
_root.makeBackground();
_root.loadSceneChars(0);
