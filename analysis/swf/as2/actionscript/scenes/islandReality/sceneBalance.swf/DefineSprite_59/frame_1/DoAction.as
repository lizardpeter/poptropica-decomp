function init()
{
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   delete bg.onPress;
   delete bg.onRelease;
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
      npc.avatar.gotoAndPlay("read");
      i++;
   }
   char._xscale = char.charScale;
}
function init2()
{
}
function startGame()
{
   wait = 0;
   curTime = 3;
   circle.fldTime.text = curTime;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         wait = 0;
         curTime--;
         circle.fldTime.text = curTime;
         if(curTime == 0)
         {
            onEnterFrame = timer;
            pt.onEnterFrame = movePt;
            started = true;
            circle.fldTime._visible = false;
         }
      }
   };
}
function movePt()
{
   vx += ax;
   vy += ay;
   vx += this._xmouse / 100;
   vy += this._ymouse / 100;
   vx *= damp;
   vy *= damp;
   this._x += vx * scaleDown;
   this._y += vy * scaleDown;
   dx = this._x - circle._x;
   dy = this._y - circle._y;
   r = Math.sqrt(dx * dx + dy * dy);
   pole0.wobble = r / 4;
   if(r > circle._width / 2)
   {
      pole0.startFall();
      hideCircle();
   }
}
function hideCircle()
{
   delete pt.onEnterFrame;
   pt._visible = false;
   circle.onEnterFrame = function()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         this._visible = false;
         delete this.onEnterFrame;
      }
   };
}
function timer()
{
   wait++;
   if(wait > 120)
   {
      wait = 0;
      addFruits();
   }
}
function addFruits()
{
   mag += 4;
   charMag = mag / 40;
   rad = prevRad + 3.141592653589793 + Math.random() * 2 - 1;
   prevRad = rad;
   ax = charMag * Math.cos(rad);
   ay = charMag * Math.sin(rad);
   i = 0;
   while(i <= numChars)
   {
      pole = this["pole" + i];
      pole.addFruit();
      i++;
   }
}
function checkWin()
{
   numLeft = numChars + 1;
   polesLeft = [];
   i = 0;
   while(i <= numChars)
   {
      pole = this["pole" + i];
      if(pole.fallen)
      {
         numLeft--;
      }
      else
      {
         polesLeft.push(pole);
      }
      i++;
   }
   if(numLeft == 1)
   {
      hideCircle();
      winningPole = polesLeft[0];
      delete onEnterFrame;
      winningPole.onEnterFrame = function()
      {
         this._rotation += (- this._rotation) / 4;
      };
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 60)
         {
            delete onEnterFrame;
            _global.RealityTV.miniGameOver(winningPole.player.num);
         }
      };
   }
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
   spacing = 500 / numChars;
   i = 1;
   while(i <= numChars)
   {
      npc = char.duplicateMovieClip("char" + i,getNextHighestDepth());
      npc._x += spacing * i;
      npc._y += spacing * i / 10;
      pole = pole0.duplicateMovieClip("pole" + i,getNextHighestDepth());
      pole._x += spacing * i;
      pole._y += spacing * i / 10;
      pole.npcPole = true;
      pole.difficulty = gPlayers[i].skillLevel;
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
         npc.pole = this["pole" + (i + 1)];
      }
      else
      {
         npc = char;
         npc.num = 0;
      }
      npc.isPlayer = false;
      this["pole" + i].player = npc;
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
roomName = "Totem Hop Game";
roomNo = 247;
hasItems = false;
numTotems = 14;
totemGround = 480;
useTargetControl = true;
look = "1,0xFFE271,0x42321C,13415514,56,squint,beardHippie,hippie,4,hippie,hippie,1,1,1,1,hippie,1,none:";
vx = 0;
vy = 0;
ax = 0;
ay = 0;
damp = 0.98;
mag = 2;
prevRad = 0;
scaleDown = 0.65;
_root.navBar._visible = false;
initInterface();
_root.makeBackground();
