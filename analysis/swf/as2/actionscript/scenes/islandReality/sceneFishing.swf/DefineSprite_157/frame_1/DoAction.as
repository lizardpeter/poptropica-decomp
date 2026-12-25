function init()
{
   i = 0;
   while(i <= numChars)
   {
      npc = this["char" + i];
      if(i == 0)
      {
         npc = char;
      }
      npc.action("sit");
      npc.avatar.head.eyes.pupils.gotoAndStop("down");
      npc.avatar.item._visible = false;
      npc.avatar.foot1._rotation = -45;
      npc.avatar.foot2._rotation = -30;
      _global.RealityTV.updateScore(npc.num,0);
      i++;
   }
   panChar = h;
   drawLine();
   delete bg.onRollOver;
   bg.onPress = initHook;
   _root.useArrow();
   char._xscale = char.charScale;
}
function init2()
{
}
function startGame()
{
   onEnterFrame = populate;
}
function populate()
{
   wait++;
   if(wait > 30)
   {
      wait = 0;
      addFish();
   }
   npcWait++;
   if(npcWait > 120)
   {
      i = 1;
      while(i <= numChars)
      {
         npc = this["char" + i];
         if(Math.random() * (1 + (8 - npc.num) / 4) * 200 < 1)
         {
            score(npc);
            if(npc._x > char._x)
            {
               splash(npc._x + 100,waterLevel);
            }
            else
            {
               splash(npc._x - 100,waterLevel);
            }
         }
         i++;
      }
   }
}
function addFish()
{
   fishCount++;
   fish = attachMovie("Fish","fish" + fishCount,fishCount);
   fish.gotoAndStop(Math.ceil(Math.random() * fish._totalframes));
   fish._y = 1000 + Math.random() * 1100;
   fish.by = fish._y;
   fish._x = -50;
   fish.vx = Math.random() * 3 + 3;
   fish._xscale = fish._yscale = Math.random() * 30 + 70;
   fish.dir = 1;
   if(Math.random() < 0.5)
   {
      fish._x = rightLimit + 50;
      fish._xscale *= -1;
      fish.vx *= -1;
      fish.dir *= -1;
   }
   fish.t = 0;
   fish.onEnterFrame = moveFish;
}
function moveFish()
{
   this._x += this.vx;
   this.t += this.vx / 20;
   this._y = this.by + 4 * Math.sin(this.t);
   this._rotation = 4 * Math.sin(this.t + 1.5);
   if(this._x < -200 || this._x > rightLimit + 200)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
   if(!catching && this.hit.hitTest(h))
   {
      catching = true;
      initHook();
      this.onEnterFrame = catchFish;
   }
}
function catchFish()
{
   this.t += 0.5;
   this._x = h._x;
   this._y = h._y;
   this._rotation += ((- this.dir) * 90 - this._rotation) / 4 + 4 * Math.sin(this.t);
   if(this._y < by + 10)
   {
      catching = false;
      score(char);
      this.onEnterFrame = throwFish;
      splash(this._x,waterLevel);
   }
}
function throwFish()
{
   this._y -= 20;
   this._xscale *= 1.05;
   this._yscale *= 1.05;
   this._alpha -= 10;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function score(player)
{
   if(!gameOver)
   {
      player.score++;
      _global.RealityTV.updateScore(player.num,player.score);
      player.action("score");
      player.onEnterFrame = function()
      {
         if(this.charState == null)
         {
            delete this.onEnterFrame;
            this.action("sit");
            this.avatar.head.eyes.pupils.gotoAndStop("down");
            this.avatar.head.mouth.gotoAndStop(this.avatar.mouthFrame);
         }
      };
      if(player.score >= maxScore)
      {
         winner = player;
         gameOver = true;
         wait = 0;
         delete h.onEnterFrame;
         delete bg.onPress;
         _root.pointer.gotoAndStop("loading");
         onEnterFrame = function()
         {
            wait++;
            if(wait > 30)
            {
               delete onEnterFrame;
               _global.RealityTV.miniGameOver(winner.num);
            }
         };
      }
   }
}
function initHook()
{
   if(h.curState == "stopped")
   {
      vy = 0;
      h.onEnterFrame = dropHook;
      h.curState = "dropping";
   }
   else if(h.curState == "dropping")
   {
      h.onEnterFrame = pullHook;
      h.curState = "pulling";
      _root.pointer.gotoAndStop("loading");
   }
}
function dropHook()
{
   vy += 1;
   vy *= damp;
   this._y += vy;
   if(this._y > downLimit)
   {
      vy = 0;
      this.onEnterFrame = pullHook;
      this.curState = "pulling";
      _root.pointer.gotoAndStop("loading");
   }
   drawLine();
}
function pullHook()
{
   vy += -2;
   vy *= damp;
   this._y += vy;
   if(this._y < by)
   {
      this._y = by;
      delete this.onEnterFrame;
      this.curState = "stopped";
      _root.useArrow();
   }
   drawLine();
}
function drawLine()
{
   hLine.clear();
   hLine.lineStyle(1,16777215,50);
   hLine.moveTo(h._x,by - 40);
   hLine.lineTo(h._x,h._y);
}
function splash(px, py)
{
   s = 1;
   while(s <= 10)
   {
      dropCount++;
      drop = attachMovie("Drop","drop" + dropCount,dropCount);
      drop._x = px + Math.random() * 10 - 5;
      drop._y = py + Math.random() * 10 - 5;
      drop._rotation = Math.random() * 360;
      drop._xscale = drop._yscale = Math.random() * 50 + 50;
      drop.vx = Math.random() * 14 - 7;
      drop.vy = (- Math.random()) * 15 - 10;
      drop.onEnterFrame = moveDrop;
      s++;
   }
}
function moveDrop()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this.vy > 0 && this._y > waterLevel)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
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
   spacing = 10;
   dir = -1;
   i = 1;
   while(i <= numChars)
   {
      dir *= -1;
      highDepth--;
      pole = pole0.duplicateMovieClip("pole" + i,highDepth);
      pole._x = stageWidth / 2 + dir * 200 + dir * spacing * i;
      pole._rotation = Math.random() * 30 - 15;
      highDepth--;
      npc = char.duplicateMovieClip("char" + i,highDepth);
      npc._x = stageWidth / 2 + dir * 200 + dir * spacing * i;
      if(npc._x > char._x)
      {
         npc._xscale *= -1;
         pole._xscale *= -1;
      }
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
      npc.score = 0;
      npc.isPlayer = false;
      npc.pole = this["pole" + i];
      i++;
   }
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
baseGround = 572;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fishing Game";
roomNo = 250;
hasItems = false;
poleLength = 156;
highDepth = 2000;
fishCount = 3000;
dropCount = 20000;
h.curState = "stopped";
by = h._y;
vy = 0;
damp = 0.9;
createEmptyMovieClip("hLine",50);
wait = 0;
catching = false;
npcWait = 0;
waterLevel = 640;
maxScore = 5;
_root.makeBackground();
initInterface();
