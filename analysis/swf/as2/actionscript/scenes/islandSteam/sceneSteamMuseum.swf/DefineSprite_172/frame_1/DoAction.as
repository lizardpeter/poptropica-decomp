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
   setBreakAways();
   setDozer();
   if(char.avatar.checkItem(BEAKER_NUM) || char.avatar.checkEvent("steam_usedMixture"))
   {
      beaker._visible = false;
      beaker.id = null;
   }
}
function init2()
{
}
function initSprocketTalk()
{
   sprocket.interaction = "phrase";
   sprocket.talkyText = "Be careful. Some of\nthose platforms look like\nthey might collapse!";
   delete sprocket.targetFunction;
}
function setBreakAways()
{
   i = 1;
   while(i <= 7)
   {
      breakAway = this["breakAway" + i];
      bp = this["bp" + i];
      breakAway.bp = bp;
      breakAway.onEnterFrame = checkBreakAway;
      i++;
   }
}
function checkBreakAway()
{
   if(char.currentHit == this.bp && char.vSpeed == 0)
   {
      this.vy = 0;
      this.onEnterFrame = dropBreakAway;
   }
}
function dropBreakAway()
{
   this._rotation = Math.random() * 6 - 3;
   this.vy += 1;
   this._y += this.vy;
   this.bp._y = this._y;
   if(this._y > downLimit)
   {
      delete this.onEnterFrame;
      this._visible = false;
      this.bp.id = null;
   }
}
function setDozer()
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
               moveDozer();
            }
         }
      };
   };
}
function moveDozer()
{
   arm.onEnterFrame = function()
   {
      if(this._rotation < 80)
      {
         this._rotation += 0.5;
         this.forearm._x -= 0.95;
         this.forearm.bucket._rotation = - this._rotation;
      }
      else
      {
         delete this.onEnterFrame;
         dp._x = 2150;
         dp._y = 1285;
         _root.takeClick._visible = false;
      }
      s = steam.attachMovie("Steam",steam.getNextHighestDepth(),steam.getNextHighestDepth());
      s._xscale = s._yscale = 0;
      s._rotation = Math.random() * 360;
      s.vx = (- Math.random()) * 4 - 8;
      s.vy = 0;
      s._alpha = 75;
      s.onEnterFrame = moveSteam;
   };
}
function moveSteam()
{
   this.vy += -0.2;
   this.vx *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 5;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1886;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Steamworks Museum";
roomNo = 321;
hasItems = false;
BEAKER_NUM = 203;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
