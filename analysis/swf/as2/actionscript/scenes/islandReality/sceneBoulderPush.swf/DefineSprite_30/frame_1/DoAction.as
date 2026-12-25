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
function startGame()
{
   wait = 0;
   curTime = 3;
   fldTime.text = curTime;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         wait = 0;
         curTime--;
         fldTime.text = curTime;
         if(curTime == 0)
         {
            wait = 0;
            onEnterFrame = monitorClicks;
            fldTime._visible = false;
            begin();
         }
      }
   };
}
function init2()
{
}
function begin()
{
   i = 0;
   while(i <= numChars)
   {
      if(i > 0)
      {
         npc = this["char" + i];
      }
      else
      {
         npc = char;
      }
      npc.avatar.gotoAndPlay("push");
      npc.vx = 0;
      npc.onEnterFrame = movePlayers;
      bg.onPress = clickDown;
      _root.useArrow();
      bg.onRollOver = _root.useArrow;
      i++;
   }
}
function clickDown()
{
   if(clickAllowed)
   {
      clickAllowed = false;
      char.vx += 1;
   }
}
function monitorClicks()
{
   wait++;
   if(wait > 3)
   {
      wait = 0;
      clickAllowed = true;
   }
}
function movePlayers()
{
   this.vx *= 0.9;
   this._x += this.vx;
   this.boulder._x = this._x;
   if(this != char)
   {
      if(Math.random() * (1.5 - this.num / 14) < 0.2)
      {
         this.vx += 1;
      }
   }
   if(this._x >= finishLine)
   {
      winner = this;
      setWin();
   }
}
function setWin()
{
   delete bg.onPress;
   _root.pointer.gotoAndStop("loading");
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   i = 0;
   while(i <= numChars)
   {
      npc = this["char" + i];
      if(i == 0)
      {
         npc = char;
      }
      delete npc.onEnterFrame;
      if(winner == npc)
      {
         npc.action("proud");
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
      if(wait > 60)
      {
         delete onEnterFrame;
         _global.RealityTV.miniGameOver(winner.num);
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
   char.swapDepths(highDepth);
   highDepth--;
   boulder0.swapDepths(highDepth);
   spacing = 35;
   i = 1;
   while(i <= numChars)
   {
      highDepth--;
      npc = char.duplicateMovieClip("char" + i,highDepth);
      npc._x += 0;
      npc._y += (- spacing) * i;
      highDepth--;
      boulder = boulder0.duplicateMovieClip("boulder" + i,highDepth);
      boulder._x = npc._x;
      boulder._y = npc._y;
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
roomName = "Boulder Push Game";
roomNo = 248;
hasItems = false;
highDepth = 700;
finishLine = 540;
clickAllowed = true;
_root.navBar._visible = false;
_root.makeBackground();
initInterface();
