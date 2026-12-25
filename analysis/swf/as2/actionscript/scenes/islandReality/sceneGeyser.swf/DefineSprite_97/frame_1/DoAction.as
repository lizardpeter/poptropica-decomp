function init()
{
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   delete bg.onPress;
   delete bg.onRelease;
   i = 0;
   while(i <= 7)
   {
      hole = this["hole" + i];
      hole.num = i;
      hole.onRollOver = _root.useArrow;
      hole.onRelease = function()
      {
         clickHole(this);
      };
      i++;
   }
}
function init2()
{
}
function startGame()
{
   selectGeyserText._visible = true;
}
function clickHole(hole)
{
   curHoles = [hole0,hole1,hole2,hole3,hole4,hole5,hole6,hole7];
   activeHoles = [];
   selectGeyserText._visible = false;
   if(char._visible)
   {
      chooseHole(char,hole);
      curHoles.splice(hole.num,1);
   }
   chooseRandomHoles();
   startSelection();
}
function chooseHole(player, hole)
{
   activeHoles.push(hole);
   hole.player = player;
   player.clickTarget(hole._x,hole._y);
}
function chooseRandomHoles()
{
   i = 0;
   while(i < curPlayers.length)
   {
      player = curPlayers[i];
      if(player._visible)
      {
         randNum = Math.floor(Math.random() * curHoles.length);
         curHole = curHoles[randNum];
         chooseHole(player,curHole);
         curHoles.splice(randNum,1);
      }
      i++;
   }
}
function startSelection()
{
   wait = 0;
   _root.takeClick._visible = true;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         startGeysers();
      }
   };
}
function startGeysers()
{
   mag = 0;
   wait = 0;
   t = 0.5;
   onEnterFrame = function()
   {
      mag += 0.05;
      t += 1.5;
      this._x = mag * Math.sin(t);
      if(Math.random() * 30 < 1)
      {
         randHole = activeHoles[Math.floor(Math.random() * activeHoles.length)];
         shakeHole(randHole);
      }
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         wait = 0;
         selectGeyser();
      }
   };
}
function shakeHole(hole)
{
   hole.bx = hole._x;
   hole.t = 0;
   hole.onEnterFrame = function()
   {
      this.t += 1.5;
      this._x = this.bx + Math.sin(this.t);
   };
}
function selectGeyser()
{
   randHole = activeHoles[Math.floor(Math.random() * activeHoles.length)];
   randHole.player.action("falling");
   randHole.player.onEnterFrame = function()
   {
      this._y -= 50;
      if(this._y < 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
         _global.RealityTV.removePlayer(this.num);
      }
   };
   steam._x = randHole._x;
   steam.init();
   this._x = 0;
   i = 0;
   while(i <= 7)
   {
      hole = this["hole" + i];
      hole._x = hole.bx;
      delete hole.onEnterFrame;
      i++;
   }
   onEnterFrame = function()
   {
      if(!steam._visible)
      {
         delete onEnterFrame;
         numLeft--;
         if(numLeft == 1)
         {
            checkWin();
         }
         else if(!char._visible)
         {
            randHole = curHoles[Math.floor(Math.random() * curHoles.length)];
            clickHole(randHole);
         }
         else
         {
            _root.takeClick._visible = false;
            selectGeyserText._visible = true;
         }
      }
   };
}
function checkWin()
{
   i = 0;
   while(i <= numChars)
   {
      player = this["char" + i];
      if(i == 0)
      {
         player = char;
      }
      if(player._visible)
      {
         win(player.num);
         return undefined;
      }
      i++;
   }
}
function win(num)
{
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         _global.RealityTV.miniGameOver(num);
      }
   };
}
function initInterface()
{
   function interfaceLoaded()
   {
      gPlayers = _global.RealityTV.getPlayers();
      numChars = gPlayers.length - 1;
      numLeft = numChars + 1;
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
   spacing = 470 / numChars;
   i = 1;
   while(i <= numChars)
   {
      npc = char.duplicateMovieClip("char" + i,getNextHighestDepth());
      npc._x += spacing * i;
      curPlayers.push(npc);
      i++;
   }
   circle.swapDepths(getNextHighestDepth());
   pt.swapDepths(getNextHighestDepth());
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   i = 0;
   while(i <= numChars)
   {
      if(i > 0)
      {
         npc = this["char" + i];
         npc.num = gPlayers[i].skillLevel;
         look = _global.RealityTV.getlook(npc.num);
         npc.avatar.setLook(look.split(","));
         npc.avatar.nextFrame();
         delete npc.onRollOver;
         delete npc.onRelease;
         delete npc.onPress;
      }
      else
      {
         npc = char;
         npc.num = 0;
      }
      i++;
   }
   _root.nextFrame();
}
baseGround = 412;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Geyser Guess Game";
roomNo = 258;
hasItems = false;
useTargetControl = true;
var curHoles = new Array();
var activeHoles = new Array();
var curPlayers = new Array();
_root.navBar._visible = false;
selectGeyserText._visible = false;
_root.makeBackground();
initInterface();
