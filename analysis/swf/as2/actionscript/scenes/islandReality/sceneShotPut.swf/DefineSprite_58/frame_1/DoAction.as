function init()
{
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   delete bg.onPress;
   delete bg.onRelease;
   char._xscale = - char.charScale;
}
function init2()
{
}
function startGame()
{
   i = 1;
   while(i <= numChars)
   {
      npc = this["char" + i];
      npc.wait = Math.random() * 50 * numChars;
      npc.onEnterFrame = waitForThrow;
      i++;
   }
   showAngle();
}
function waitForThrow()
{
   this.wait--;
   if(this.wait < 0)
   {
      delete this.onEnterFrame;
      this.boulder.vx = Math.random() * 8 + 10 + this.num * 0.6;
      this.boulder.vy = (- Math.random()) * 8 - 10 - this.num * 0.6;
      throwBoulder(this);
   }
}
function throwBoulder(clip)
{
   clip.action("hurl");
   clip.boulder.wait = 0;
   clip.boulder.onEnterFrame = followThrower;
}
function followThrower()
{
   this._x += (this.npc._x - 20 - this._x) / 4;
   this._y += (this.npc._y - 90 - this._y) / 4;
   this.wait++;
   if(this.wait > 20)
   {
      this.onEnterFrame = moveBoulder;
   }
}
function moveBoulder()
{
   this.vy += 1.5;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y >= this.npc._y - 25)
   {
      this._y = this.npc._y - 25;
      delete this.onEnterFrame;
      this.nextFrame();
      this.npc.avatar.head.mouth.gotoAndStop(this.npc.avatar.mouthFrame);
      this.dist = (this._x - 46) / 10;
      _global.RealityTV.updateScore(this.npc.num,Math.round(this.dist));
      numLanded++;
      if(this._x > winner._x)
      {
         winner = this;
         this.npc.action("proud");
      }
      checkWin();
   }
}
function showAngle()
{
   anglePower._visible = true;
   bg.onPress = selectAngle;
   _root.useArrow();
   bg.onRollOver = _root.useArrow;
   anglePower._y = char._y;
}
function selectAngle()
{
   anglePower.nextFrame();
   bg.onPress = selectPower;
}
function selectPower()
{
   delete bg.onPress;
   _root.pointer.gotoAndStop("loading");
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   radians = 3.141592653589793 * anglePower.pointer._rotation / 180;
   power = anglePower.bar._yscale / 3.5;
   boulder0.vx = (- power) * Math.cos(radians);
   boulder0.vy = (- power) * Math.sin(radians);
   throwBoulder(char);
   anglePower.onEnterFrame = function()
   {
      this._alpha -= 5;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
}
function checkWin()
{
   if(numLanded >= numChars + 1)
   {
      setWin();
   }
}
function setWin()
{
   i = 0;
   while(i <= numChars)
   {
      npc = this["char" + i];
      if(i == 0)
      {
         npc = char;
      }
      if(winner == npc.boulder)
      {
         npc.action("score");
      }
      else if(Math.random() < 0.3)
      {
         npc.action("stomp");
      }
      else if(Math.random() < 0.7)
      {
         npc.action("grief");
      }
      else
      {
         npc.action("cry");
      }
      i++;
   }
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         _global.RealityTV.miniGameOver(winner.npc.num);
      }
   };
}
function initInterface()
{
   function interfaceLoaded()
   {
      gPlayers = _global.RealityTV.getPlayers();
      numChars = gPlayers.length - 1;
      positionPlayers();
      holder_mc.attachMovie("interfaceClip","interfaceClip",owner.popunderDepth);
      _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
      owner.loadSceneChars(numChars);
   }
   var _loc4_ = new Object();
   var holder_mc = _root.createEmptyMovieClip("holder",_root.popunderDepth);
   var _loc3_ = new MovieClipLoader();
   var owner = _root;
   _loc4_.onLoadInit = interfaceLoaded;
   _loc3_.loadClip("scenes/islandReality/immunityInterface.swf",holder_mc);
   _loc3_.addListener(_loc4_);
}
function positionPlayers()
{
   offset = 140 - numChars * 20;
   char._y -= offset;
   boulder0._y -= offset;
   boulder0.swapDepths(highDepth);
   highDepth--;
   char.swapDepths(highDepth);
   spacing = 35;
   char.boulder = boulder0;
   boulder0.npc = char;
   i = 1;
   while(i <= numChars)
   {
      highDepth--;
      boulder = boulder0.duplicateMovieClip("boulder" + i,highDepth);
      highDepth--;
      npc = char.duplicateMovieClip("char" + i,highDepth);
      npc._x += 0;
      npc._y += (- spacing) * i;
      npc.boulder = boulder;
      boulder._x = npc._x + 40;
      boulder._y = npc._y - 13;
      boulder.npc = npc;
      i++;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   i = 0;
   while(i <= numChars)
   {
      npc = this["char" + i];
      npc.num = gPlayers[i].skillLevel;
      look = _global.RealityTV.getlook(npc.num);
      npc.avatar.setLook(look.split(","));
      npc.avatar.nextFrame();
      delete npc.onRollOver;
      delete npc.onRelease;
      delete npc.onPress;
      if(i == 0)
      {
         npc = char;
         npc.num = 0;
      }
      npc.isPlayer = false;
      npc._xscale = - npc.charScale;
      npc.boulder = this["boulder" + i];
      i++;
   }
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Shot Put Game";
roomNo = 257;
hasItems = false;
highDepth = 700;
aScale = 0.36;
anglePower._visible = false;
anglePower.swapDepths(highDepth + 100);
numLanded = 0;
var winner = char;
_root.navBar._visible = false;
_root.makeBackground();
initInterface();
