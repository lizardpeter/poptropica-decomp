function loadCountdown()
{
   var _loc3_ = new LoadVars();
   var _loc2_ = new LoadVars();
   _loc2_.onLoad = Delegate.create(this,startCountdown,_loc2_);
   _loc3_.sendAndLoad(rootClip.getPrefix() + "/launch.php",_loc2_,"POST");
}
function startCountdown(success, receiver)
{
   if(success)
   {
      if(receiver.left > 0)
      {
         map.membersPlayIn._visible = true;
         gCountdownTimeRemaining = receiver.left * 1000;
         gCountdownTimer = new GameTimer(rootClip,rootClip,map.countdownTime,1000,gCountdownTimeRemaining,0,false);
         gCountdownTimer.addEventListener("TimesUp",Delegate.create(this,timesUpEvent));
         gCountdownTimer.seperator = " : ";
         gCountdownTimer.range = "day";
         gCountdownTimer.startTimer();
      }
      else
      {
         timesUpEvent();
      }
   }
}
function timesUpEvent()
{
   map.membersPlayIn._visible = map.countdownTime._visible = false;
   map.islandBacklot.turnedOff = false;
   map.islandBacklot.onPress = islandPress;
   map.islandBacklot.onRollOver = islandRollOver;
   map.islandBacklot.onRollOut = islandRollOut;
   if(rootClip.isActiveMember())
   {
      map.comingSoonMembersNow.gotoAndStop(3);
   }
   else
   {
      map.comingSoonMembersNow.gotoAndStop(2);
   }
}
function moveSkullduggeryBall()
{
   this.t += 0.2;
   this._y = this.by + 2 * Math.sin(this.t);
}
function showSkullduggeryPromo()
{
   pointer.gotoAndStop("click");
   this.infoBox._xscale = this.infoBox._yscale = 0;
   this.infoBox._visible = true;
   this.infoBox.onEnterFrame = slideInfoBoxOut;
}
function hideSkullduggeryPromo()
{
   this.infoBox.onEnterFrame = slideInfoBoxIn;
}
function slideInfoBoxOut()
{
   this._xscale = this._yscale += (100 - this._xscale) / 4;
}
function slideInfoBoxIn()
{
   this._xscale = this._yscale += (- this._xscale) / 4;
   if(this._xscale < 1)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function setIslands()
{
   islands = [];
   for(var _loc1_ in map)
   {
      if(map[_loc1_]._name.substr(0,6) == "island")
      {
         curIsland = map[_loc1_];
         islands.push(curIsland);
         rootClip.convertToBitmap(curIsland.vectorArt,true);
         curIsland.startScale = curIsland._xscale;
         if(!curIsland.turnedOff)
         {
            curIsland.onRollOver = islandRollOver;
            curIsland.onRollOut = islandRollOut;
            curIsland.onPress = islandPress;
         }
         curDepth = Math.round(curIsland._y * 100);
         curDepth *= 2;
         while(map.getInstanceAtDepth(curDepth))
         {
            curDepth += 2;
         }
         curIsland.swapDepths(curDepth);
         k = 1;
         while(k <= numPages)
         {
            curPage = map["page" + k];
            if(curIsland._x > curPage._x)
            {
               curIsland.pageNum = k;
            }
            k++;
         }
      }
   }
   bg.onPress = function()
   {
      cancelIsland();
   };
}
function islandRollOver()
{
   pointer.gotoAndStop("click");
   this.targetScale = this.startScale + 15;
   this.onEnterFrame = growIsland;
}
function islandRollOut()
{
   pointer.gotoAndStop("arrow");
   this.onEnterFrame = shrinkIsland;
}
function growIsland()
{
   if(!mapIsStopped)
   {
      return undefined;
   }
   if(this.filters.length < 1)
   {
      this.filters = [islandGlow];
   }
}
function shrinkIsland()
{
   if(targetClip != this)
   {
      this.filters = null;
      if(this._xscale < this.startScale + 0.2)
      {
         this._xscale = this._yscale = this.startScale;
         delete this.onEnterFrame;
      }
   }
}
function islandPress()
{
   if(!mapIsStopped)
   {
      return undefined;
   }
   targetClip = this;
   targeting = true;
   gx = this._x + map._x;
   gy = this._y + map._y;
   this.filters = [islandSelectedGlow];
}
function cancelIsland()
{
   targetClip = null;
   targeting = false;
}
function setScrollButtons()
{
   btnScrollRight._x = w - btnScrollRight._width;
   btnScrollLeft.onRollOver = function()
   {
      pointer.gotoAndStop("exit");
      pointer.exit._xscale = 100;
      fadeMoreIslands(moreIslandsLeft);
   };
   btnScrollRight.onRollOver = function()
   {
      pointer.gotoAndStop("exit");
      pointer.exit._xscale = -100;
      fadeMoreIslands(moreIslandsRight);
   };
   btnScrollLeft.onRollOut = function()
   {
      pointer.gotoAndStop("arrow");
      fadeInMoreIslands(moreIslandsLeft);
   };
   btnScrollRight.onRollOut = function()
   {
      pointer.gotoAndStop("arrow");
      fadeInMoreIslands(moreIslandsRight);
   };
   btnScrollLeft.onRelease = function()
   {
      viewedMoreIslands = true;
      changePage(-1);
      cancelIsland();
      fadeMoreIslands(moreIslandsRight);
   };
   btnScrollRight.onRelease = function()
   {
      viewedMoreIslands = true;
      changePage(1);
      cancelIsland();
      fadeMoreIslands(moreIslandsLeft);
   };
}
function doEnterFrame()
{
   moveBlimp();
   movePaper();
   movePointer();
   doClouds();
   if(_ymouse < 0)
   {
      rootClip.pointer._visible = true;
      pointer._visible = false;
   }
   else
   {
      rootClip.pointer._visible = false;
      pointer._visible = true;
   }
}
function fadeMoreIslands(moreIslandsClip)
{
   if(moreIslandsClip._visible)
   {
      moreIslandsClip.onEnterFrame = function()
      {
         this._alpha -= 5;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      };
   }
}
function fadeInMoreIslands(moreIslandsClip)
{
   if(!viewedMoreIslands)
   {
      moreIslandsClip._visible = true;
      moreIslandsClip.onEnterFrame = function()
      {
         this._alpha += 5;
         if(this._alpha >= 100)
         {
            delete this.onEnterFrame;
         }
      };
   }
}
function changePage(dir)
{
   currentPage += dir;
   if(currentPage > numPages)
   {
      currentPage = numPages;
   }
   else if(currentPage < 1)
   {
      currentPage = 1;
   }
   mapTargetX = curlLeft1._x - map["page" + currentPage]._x;
   if(currentPage == 1)
   {
      btnScrollLeft._visible = false;
   }
   else
   {
      btnScrollLeft._visible = true;
   }
   if(currentPage == numPages)
   {
      btnScrollRight._visible = false;
   }
   else
   {
      btnScrollRight._visible = true;
   }
}
function movePointer()
{
   pointer._x = _xmouse;
   pointer._y = _ymouse;
   if(pointer.labelFld)
   {
      if(pointer._x < pointerFldPadding)
      {
         pointer.labelFld._x = pointerFldX + pointerFldPadding - pointer._x;
      }
      else if(pointer._x > w - pointerFldPadding)
      {
         pointer.labelFld._x = pointerFldX - (pointer._x - (w - pointerFldPadding));
      }
      else
      {
         pointer.labelFld._x = pointerFldX;
      }
   }
}
function movePaper()
{
   map.ax = (mapTargetX - map._x) / 20;
   if(map.ax > map.axMax)
   {
      map.ax = map.axMax;
   }
   else if(map.ax < - map.axMax)
   {
      map.ax = - map.axMax;
   }
   map.vx += map.ax;
   map.vx *= map.damp;
   if(Math.abs(map.vx) < 5)
   {
      mapIsStopped = true;
   }
   else
   {
      mapIsStopped = false;
   }
   map._x += map.vx;
   mapX = map._x - mapLeftX;
   mapPerc = 50 * (mapX / (mapWidth - visibleWidth));
   curlPaper("curlLeft",1);
   curlPaper("curlRight",-1);
   if(Math.abs(mapTargetX - map._x) < 1)
   {
      mapMask.wait++;
      if(mapMask.wait > 10)
      {
         mapMask._width = visibleWidth - maskPadding * 2;
      }
   }
   else
   {
      mapMask.wait = 0;
      mapMask._width = visibleWidth + maskPadding;
   }
}
function curlPaper(paperPrefix, dir)
{
   if(dir == 1)
   {
      curlScale = 50 - mapPerc;
   }
   else
   {
      curlScale = mapPerc;
   }
   if(curlScale < 0)
   {
      curlScale = 0;
   }
   this[paperPrefix + 1]._xscale = this[paperPrefix + 2]._xscale = this[paperPrefix + 3]._xscale = this[paperPrefix + 4]._xscale = dir * curlScale;
   this[paperPrefix + 1]._yscale = this[paperPrefix + 3]._yscale = curlScale;
   this[paperPrefix + 1]._y = this[paperPrefix + 2]._y = by - curlScale / 4;
   this[paperPrefix + 3]._y = this[paperPrefix + 1]._y - mapHeight;
   this[paperPrefix + 1].spiralFlat.spiralSpin._rotation = (- mapX) * dir;
}
function createPaperMask()
{
   attachMovie("MapMask","mapMask",getNextHighestDepth());
   mapMask._x = (curlLeft1._x + curlRight1._x) / 2;
   mapMask._y = map._y + mapHeight / 2;
   mapMask._width = visibleWidth + maskPadding;
   mapMask._height = mapHeight + maskPadding + 2;
   mapMask.wait = 0;
   map.setMask(mapMask);
}
function duplicateCurl()
{
   i = 4;
   while(i >= 1)
   {
      curlLeft = this["curlLeft" + i];
      curlRight = curlLeft.duplicateMovieClip("curlRight" + i,10 - i);
      curlRight._x = w - curlLeft._x;
      curlRight._xscale *= -1;
      i--;
   }
}
function moveBlimp()
{
   if(!targeting && started)
   {
      gx = _xmouse;
      gy = _ymouse;
   }
   if(gx < blimp._width / 2)
   {
      gx = blimp._width / 2;
   }
   else if(gx > w - blimp._width / 2)
   {
      gx = w - blimp._width / 2;
   }
   if(gy < blimp._height)
   {
      gy = blimp._height;
   }
   else if(gy > h)
   {
      gy = h;
   }
   dx = gx - blimp._x;
   dy = gy - blimp._y;
   dr = Math.sqrt(dx * dx + dy * dy);
   radians = Math.atan2(dy,dx);
   if(dr > 50)
   {
      a = 1;
   }
   else
   {
      a = 0;
      if(targeting && targetClip != null && Math.abs(vx) < 0.1 && Math.abs(vy) < 0.1)
      {
         rootClip.trackCampaign("","EnteredIsland",targetClip.island);
         rootClip.camera.scene.char.avatar.FunBrain_so.data.enteringNewIsland = true;
         rootClip.camera.scene.char.exitRoom(targetClip);
         delete this.onEnterFrame;
      }
   }
   vx += a * Math.cos(radians);
   vy += a * Math.sin(radians);
   vx *= damp;
   vy *= damp;
   blimp._x += vx;
   blimp._y += vy;
   if(vx < 0 && blimp.shape._xscale > 0 && blimp.shape._currentframe == 1)
   {
      blimp.shape.play();
   }
   else if(vx > 0 && blimp.shape._xscale < 0 && blimp.shape._currentframe == 1)
   {
      blimp.shape.play();
   }
   blimp.shape._rotation = vx * (blimp._xscale / 100);
   blimp.shape.t += 0.1;
   blimp.shape._y = blimp.shape.by + 4 * Math.sin(blimp.shape.t);
}
function doClouds()
{
   cloudWait++;
   if(cloudWait > 360)
   {
      cloudWait = 0;
   }
   if(cloudWait == 10 || cloudWait == 30 || cloudWait == 50)
   {
      makeCloud();
   }
   if(cloudWait > 120)
   {
      birdsX = blimp._x - map._x;
      birdsY = blimp._y - map._y;
   }
}
function makeCloud()
{
   cloudNum++;
   cloud = map.createEmptyMovieClip("cloud" + cloudNum,map.getNextHighestDepth());
   i = 1;
   while(i <= 3)
   {
      circle = cloud.attachMovie("CloudCircle","circle" + i,i);
      circle._x = Math.random() * 100 - 50;
      circle._y = 0;
      circle._xscale = Math.random() * 50 + 50;
      circle._yscale = circle._xscale * (Math.random() * 0.2 + 0.4);
      i++;
   }
   cloud.filters = [cloudShadow,cloudGlow];
   cloud._alpha = 75;
   cloud._x = - map._x + visibleWidth + 200;
   cloud._y = Math.random() * (mapHeight - 100) + 50;
   cloud.vx = -2 - Math.random() * 2;
   cloud.onEnterFrame = moveCloud;
   cloud.curDepth = cloud.getDepth();
   c = 0;
   while(c < islands.length)
   {
      curIsland = islands[c];
      curDepth = curIsland.getDepth();
      if(cloud._y < curIsland._y - 20 && cloud.curDepth > curDepth)
      {
         curDepth--;
         cloud.curDepth = curDepth;
      }
      c++;
   }
   if(map.getInstanceAtDepth(cloud.curDepth))
   {
      cloud.removeMovieClip();
      cloudTries++;
      if(cloudTries < 10)
      {
         makeCloud();
      }
      else
      {
         cloudTries = 0;
      }
   }
   else
   {
      cloud.swapDepths(cloud.curDepth);
      cloudTries = 0;
   }
}
function moveCloud()
{
   this._x += this.vx;
   if(this._x < - map._x - 200 || this._x > - map._x + visibleWidth + 200)
   {
      this.removeMovieClip();
   }
}
function makeBirds()
{
   birdNum = 0;
   birdsX = 170;
   birdsY = 350;
   if(currentPage > 1)
   {
      birdsX = - map._x + Math.random() * (visibleWidth - 100) + 50;
      birdsY = - map._y + Math.random() * (mapHeight - 100) + 50;
   }
   i = 1;
   while(i <= 7)
   {
      makeBird();
      i++;
   }
}
function makeBird()
{
   birdNum++;
   bird = map.createEmptyMovieClip("bird" + birdNum,map.getNextHighestDepth());
   bird.attachMovie("BirdWing","wing1",1);
   bird.attachMovie("BirdWing","wing2",2);
   bird.wing2._xscale *= -1;
   bird._x = birdsX;
   bird._y = birdsY;
   bird.radius = 50 - birdNum * 6;
   bird.t = birdNum * 10;
   bird.maxA = 0.1 + birdNum / 100;
   bird.ax = 0;
   bird.ay = 0;
   bird.vx = 2;
   bird.vy = 0;
   bird.onEnterFrame = moveBird;
}
function moveBird()
{
   this.t += 0.3;
   this.wing1._rotation = 45 * Math.sin(this.t);
   this.wing2._rotation = - this.wing1._rotation;
   this.gx = birdsX + this.radius * Math.cos(this.t / 10);
   this.gy = birdsY + this.radius * Math.sin(this.t / 10) * 0.5;
   this.ax = (this.gx - this._x) / 100;
   this.ay = (this.gy - this._y) / 100;
   if(this.ax > this.maxA)
   {
      this.ax = this.maxA;
   }
   else if(this.ax < - this.maxA)
   {
      this.ax = - this.maxA;
   }
   if(this.ay > this.maxA)
   {
      this.ay = this.maxA;
   }
   else if(this.ay < - this.maxA)
   {
      this.ay = - this.maxA;
   }
   this.vx += this.ax;
   this.vy += this.ay;
   this.vx *= 0.9;
   this.vy *= 0.9;
   this.vy += this.wing1._rotation / 500;
   this._x += this.vx;
   this._y += this.vy;
}
function initAdIsland()
{
   map.islandAd.onEnterFrame = Delegate.create(this,updateAdIsland);
   map.islandAd.onRelease = Delegate.create(this,clickAdIsland);
   map.islandAd.island = "Trade";
   map.islandAd.desc = ["GlobalIceAge4_Main",1730,878];
   map.islandAd.onRollOver = Delegate.create(this,rollOverAdIsland);
   map.islandAd.onRollOut = Delegate.create(this,rollOutAdIsland);
   map.islandAd.swapDepths(map.getNextHighestDepth());
   if(currentPage > 1)
   {
      map.islandAd._x += (currentPage - 1) * visibleWidth;
   }
   rootClip.trackCampaign("IceAge4","Impressions","Map");
}
function updateAdIsland()
{
   var _loc2_;
   var _loc1_;
   var _loc3_;
   if(_adIslandMoving)
   {
      _loc2_ = -80 + (currentPage - 1) * visibleWidth;
      _loc1_ = 815 + (currentPage - 1) * visibleWidth;
      _loc3_ = 1;
      if((map.islandAd._x > _loc1_ || map.islandAd._x < _loc2_) && Math.abs(mapTargetX - map._x) < 5)
      {
         if(map.islandAd._x > _loc1_)
         {
            _adIslandDirection = -1;
            map.islandAd._x = _loc1_;
         }
         else if(map.islandAd._x < _loc2_)
         {
            _adIslandDirection = 1;
            map.islandAd._x = _loc2_;
         }
      }
      map.islandAd._x += _adIslandDirection * _loc3_;
   }
   map.islandAd._y = _adIslandBaseY + Math.sin(_adIslandTimer) * 2;
   _adIslandTimer += 0.1;
}
function clickAdIsland()
{
   rootClip.trackCampaign("IceAge4","ClickFromTravelMap");
}
function rollOverAdIsland()
{
   pointer.gotoAndStop("click");
   map.islandAd.filters = [islandGlow];
   _adIslandMoving = false;
}
function rollOutAdIsland()
{
   pointer.gotoAndStop("arrow");
   map.islandAd.filters = [null];
   _adIslandMoving = true;
}
map.islandEarly.island = "Early";
map.islandEarly.desc = ["City2",897,560];
map.islandShark.island = "Shark";
map.islandShark.desc = ["Mainstreet",552,495];
map.islandTime.island = "Time";
map.islandTime.desc = ["Present",972,2040];
map.islandCarrot.island = "Carrot";
map.islandCarrot.desc = ["CarrotMain",643,250];
map.islandSuper.island = "Super";
map.islandSuper.desc = ["SuperMain",2440,1270];
map.islandSpy.island = "Spy";
map.islandSpy.desc = ["SpyMain",1270,1600];
map.islandNabooti.island = "Nabooti";
map.islandNabooti.desc = ["NabootiMain",3586,460];
map.islandBigNate.island = "BigNate";
map.islandBigNate.desc = ["BigNateMain",480,560];
map.islandAstro.island = "Astro";
map.islandAstro.desc = ["AstroMain",355,534];
map.islandCounter.island = "Counter";
map.islandCounter.desc = ["CounterMain",2536,990];
map.islandReality.island = "Reality";
map.islandReality.desc = ["RealityMain",3311,330];
map.islandMyth.island = "Myth";
map.islandMyth.desc = ["MythMain",1315,420];
map.islandTrade.island = "Trade";
map.islandTrade.desc = ["TradeMain",1685,830];
map.islandSteam.island = "Steam";
map.islandSteam.desc = ["SteamMain",330,1500];
map.islandPeanuts.island = "Peanuts";
map.islandPeanuts.desc = ["PeanutsMain",1136,100];
map.islandCryptid.island = "Cryptid";
map.islandCryptid.desc = ["CryptidMain",1620,300];
map.islandWest.island = "West";
map.islandWest.desc = ["WestMain",194,540];
map.islandWimpy.island = "Wimpy";
map.islandWimpy.desc = ["WimpyMain",2500,520];
map.islandShrink.island = "Shrink";
map.islandShrink.desc = ["ShrinkMain",1810,530];
map.islandJapan.island = "Japan";
map.islandJapan.desc = ["JapanMain",2273,690];
map.islandTrain.island = "Train";
map.islandTrain.desc = ["TrainMain",4690,850];
map.islandGhost.island = "Ghost";
map.islandGhost.desc = ["GhostMain",1775,720];
map.islandGameShow.island = "GameShow";
map.islandGameShow.desc = ["GameShowMain",3786,750];
map.islandShipwreck.island = "Shipwreck";
map.islandShipwreck.desc = ["ShipwreckMain",5050,1700];
map.islandVampire.island = "Vampire";
map.islandVampire.desc = ["VampireMain",1026,490];
map.islandWoodland.island = "Woodland";
map.islandWoodland.desc = ["WoodlandMain",356,1020];
map.islandTribal.island = "Tribal";
map.islandTribal.desc = ["TribalMain",255,950];
map.islandTribal.turnedOff = true;
map.islandTribal._alpha = 69;
map.islandBoardwalk.island = "Boardwalk";
map.islandBoardwalk.desc = ["BoardwalkMain",360,420];
map.islandMoon.island = "Moon";
map.islandMoon.desc = ["MoonMain",1330,900];
map.islandVillain.island = "Villain";
map.islandVillain.desc = ["VillainMain",2584,1465];
map.islandCharlie.island = "Charlie";
map.islandCharlie.desc = ["CharlieMain",2162,1326];
map.islandZombie.island = "Zombie";
map.islandZombie.desc = ["ZombieMain",2182,680];
map.islandNightWatch.island = "NightWatch";
map.islandNightWatch.desc = ["NightWatchMain",150,660];
map.islandBacklot.island = "Backlot";
map.islandBacklot.desc = ["BacklotMain",3030,575];
map.countdownTime.text = "";
map.membersPlayIn._visible = false;
map.poptropolisSinks.infoBox._visible = false;
map.poptropolisSinks.ball.t = 0;
map.poptropolisSinks.ball.by = map.poptropolisSinks.ball._y;
map.poptropolisSinks.ball.onEnterFrame = moveSkullduggeryBall;
map.poptropolisSinks.onRollOver = showSkullduggeryPromo;
map.poptropolisSinks.onRollOut = hideSkullduggeryPromo;
stop();
rootClip.trackCampaign("","TravelMapLoaded");
var cloudShadow = new flash.filters.DropShadowFilter(15,100,0,0.05,8,8,1,1);
var cloudGlow = new flash.filters.GlowFilter(9073477,1,2,2,2,1);
var islandGlow = new flash.filters.GlowFilter(15983030,1,6,6,4,1);
var islandSelectedGlow = new flash.filters.GlowFilter(16440419,1,6,6,4,1);
var vx = 0;
var vy = 0;
var a = 1;
var damp = 0.88;
blimp.shape.t = 0;
blimp.shape.by = blimp.shape._y;
var targetScale = 100;
var zooming = false;
var gx = blimp._x;
var gy = blimp._y;
w = 800;
h = 480;
mapHeight = map.sizeGuide._height;
mapWidth = map.sizeGuide._width;
map.sizeGuide._visible = false;
cloudNum = 0;
cloudWait = 0;
cloudTries = 0;
maskPadding = 2;
started = false;
pointerFldX = -43;
pointerFldPadding = 35;
duplicateCurl();
rootClip.makeBitmap(map.vectorArt,map,map.bitmapArt,Math.ceil(map.vectorArt._width) + 4,Math.ceil(map.vectorArt._height) + 4,true,16777215);
visibleWidth = curlRight1._x - curlLeft1._x;
mapLeftX = curlLeft1._x - mapWidth + visibleWidth;
mapRightX = curlLeft1._x;
by = map._y + mapHeight;
map.ax = 0;
map.vx = 0;
map.damp = 0.75;
map.axMax = 20;
mapIsStopped = true;
numPages = 0;
for(var p in map)
{
   if(map[p]._name.substr(0,4) == "page")
   {
      numPages++;
      map[p]._visible = false;
   }
}
setIslands();
if(rootClip.island == "Home" || !rootClip.island || !map["island" + rootClip.island])
{
   currentPage = 1;
}
else
{
   startIsland = map["island" + rootClip.island];
   currentPage = startIsland.pageNum;
}
changePage(0);
map._x = mapTargetX;
if(startIsland)
{
   blimp._x = gx = startIsland._x + map._x;
   blimp._y = gy = startIsland._y + map._y;
}
moreIslandsRight.swapDepths(getNextHighestDepth());
moreIslandsLeft.swapDepths(getNextHighestDepth());
blimp.swapDepths(getNextHighestDepth());
pointer.swapDepths(getNextHighestDepth());
if(map.comingSoonMembersNow)
{
   map.comingSoonMembersNow.swapDepths(map.getNextHighestDepth());
}
if(map.skullduggeryPromo)
{
   map.skullduggeryPromo.swapDepths(map.getNextHighestDepth());
}
if(map.poptropolisSinks)
{
   map.poptropolisSinks.swapDepths(map.getNextHighestDepth());
}
if(currentPage == 1)
{
   moreIslandsLeft._visible = false;
}
else if(currentPage == numPages)
{
   moreIslandsRight._visible = false;
}
createPaperMask();
setScrollButtons();
makeBirds();
onEnterFrame = doEnterFrame;
onEnterFrame();
onMouseMove = function()
{
   delete onMouseMove;
   started = true;
};
var _adIslandDirection = 1;
var _adIslandMoving = true;
var _adIslandTimer = 0;
var _adIslandBaseY = map.islandAd._y;
