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
   setCrankPlatform();
   setLadder();
}
function init2()
{
}
function setBreakAways()
{
   i = 1;
   while(i <= 4)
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
function setCrankPlatform()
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
               _root.takeClick._visible = false;
               moveCrankPlatform();
            }
         }
      };
   };
}
function moveCrankPlatform()
{
   cp.by = cp._y - 125;
   cp.t = 0;
   cp.onEnterFrame = function()
   {
      this.t += 0.03;
      this._y = this.by + 125 * Math.cos(this.t);
      cpHit._y = this._y;
      cpWheel._y = this._y + 70;
      cpWheel._rotation -= 5 * Math.sin(this.t);
   };
}
function setLadder()
{
   ladder.setMask(ladderMask);
   ladderBtn.setMask(ladderBtnMask);
   ladder.topY = ladder._y;
   ladder._y += ladder._height;
   ladder.bottomY = ladder._y;
   ladderBtn.topY = ladderBtn._y;
   ladderBtn.bottomY = ladderBtn._y + 20;
   switchLadderPlatforms(null);
   pressingBtn = false;
   ladderBtn.wait = 0;
   ladderBtn.onEnterFrame = function()
   {
      if(char.currentHit == ladderBtnHit)
      {
         this._y += (this.bottomY - this._y) / 4;
         if(!pressingBtn)
         {
            this.wait = 0;
            pressingBtn = true;
            switchLadderPlatforms("hit");
         }
      }
      else
      {
         this._y += (this.topY - this._y) / 4;
         this.wait++;
         if(this.wait > 80)
         {
            if(pressingBtn)
            {
               pressingBtn = false;
               switchLadderPlatforms(null);
            }
         }
      }
      if(pressingBtn)
      {
         ladder._y += (ladder.topY - ladder._y) / 12;
      }
      else if(ladder._y < ladder.bottomY)
      {
         ladder._y += 10;
      }
      ladderBtnHit._y = this._y;
   };
}
function switchLadderPlatforms(idValue)
{
   i = 1;
   while(i <= 4)
   {
      ladderHit = this["ladderHit" + i];
      ladderHit.id = idValue;
      if(char.currentHit == ladderHit)
      {
         char.currentHit = null;
         char.ground = baseGround;
      }
      i++;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1412;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Living Quarters";
roomNo = 335;
hasItems = false;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
