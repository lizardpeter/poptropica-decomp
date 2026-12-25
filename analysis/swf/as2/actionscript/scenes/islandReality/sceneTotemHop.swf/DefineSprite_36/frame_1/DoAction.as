function init()
{
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   delete bg.onPress;
   delete bg.onRelease;
}
function init2()
{
}
function startGame()
{
   startWait = 0;
   onEnterFrame = function()
   {
      startWait++;
      if(startWait > 30)
      {
         delete onEnterFrame;
         started = true;
      }
   };
}
function initTotems()
{
   i = 1;
   while(i <= numTotems)
   {
      totem = this["totem" + i];
      totem.bx = totem._x;
      totem.by = totem._y;
      totem.t = 0;
      totem.hit = this["p" + i];
      totem.curState = "wait";
      totem.onEnterFrame = moveTotem;
      totem.onRollOver = _root.useArrow;
      totem.onPress = function()
      {
         chooseTotem(char,this);
      };
      i++;
   }
}
function newJump()
{
   this.ground = baseGround;
   this.jumping = true;
   this.vSpeed = -20;
   if(this.targetY > this._y)
   {
      this.vSpeed = -10;
   }
   else if(this.targetY < this._y - 180)
   {
      this.vSpeed = -25;
   }
   if(_xmouse > this._x)
   {
      this._xscale = - this.charScale;
   }
   else
   {
      this._xscale = this.charScale;
   }
   this.spin = 0;
}
function chooseTotem(player, choice)
{
   if(!player.jumping)
   {
      player.clickTarget(choice._x,choice._y);
      player.charState = "jump";
      player.avatar.gotoAndPlay("treadjump");
      player.jumpSpeed = Math.abs(player.speed);
      player.curTotem = choice;
   }
}
function chooseRandomTotem(player)
{
   tot = this["totem" + Math.ceil(Math.random() * numTotems)];
   if(tot.curState != "wait")
   {
      chooseRandomTotem(player);
      return undefined;
   }
   chooseTotem(player,tot);
}
function moveTotem()
{
   if(this.curState == "wait")
   {
      if(Math.random() * maxWait < 1 && started)
      {
         this.t = 0;
         this.curState = "shake";
      }
   }
   else if(this.curState == "shake")
   {
      this.t += 1.5;
      this._x = this.bx + 2 * Math.sin(this.t);
      if(this.t > 30)
      {
         this._x = this.bx;
         this.curState = "fall";
         this.hit._y = baseGround;
         this.hit.id = null;
      }
   }
   else if(this.curState == "fall")
   {
      this._y += (totemGround + 20 - this._y) / 8;
      if(this._y > totemGround)
      {
         this._visible = false;
         this._y = totemGround;
         this.curState = "wait2";
      }
   }
   else if(this.curState == "wait2")
   {
      if(Math.random() * 60 < 1)
      {
         this._visible = true;
         this.curState = "rise";
      }
   }
   else if(this.curState == "rise")
   {
      this._y += (this.by - 20 - this._y) / 4;
      if(this._y < this.by)
      {
         this._y = this.by;
         this.curState = "wait";
         this.hit._y = this.by;
         this.hit.id = "hit";
      }
   }
}
function checkWin()
{
   numLeft--;
   if(numLeft == 1)
   {
      i = 0;
      while(i < charsLeft.length)
      {
         npc = charsLeft[i];
         if(npc._visible)
         {
            started = false;
            npc.action("score");
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 60)
               {
                  delete onEnterFrame;
                  _global.RealityTV.miniGameOver(npc.num);
               }
            };
            return undefined;
         }
         i++;
      }
   }
}
function splash(clip)
{
   s = 1;
   while(s <= 10)
   {
      drop = attachMovie("Drop","drop" + s,getNextHighestDepth());
      drop._x = clip._x + Math.random() * 10 - 5;
      drop._y = clip._y - 50 - Math.random() * 10;
      drop._rotation = Math.random() * 360;
      drop._xscale = drop._yscale = Math.random() * 50 + 50;
      drop.vx = Math.random() * 10 - 5;
      drop.vy = (- Math.random()) * 10 - 10;
      drop.onEnterFrame = moveDrop;
      s++;
   }
}
function moveDrop()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this.vy > 0 && this._y > water._y)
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
   i = 1;
   while(i <= numChars)
   {
      npc = char.duplicateMovieClip("char" + i,getNextHighestDepth());
      npc._x = this["totem" + (i + 1)]._x;
      npc._y = this["totem" + (i + 1)]._y;
      i++;
   }
   water.swapDepths(getNextHighestDepth());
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
         npc.curTotem = this["totem" + (i + 1)];
      }
      else
      {
         npc = char;
         npc.num = 0;
         npc.currentHit = p1;
         npc._x = p1._x;
         npc._y = p1._y;
         npc.speed = 0;
         npc.vSpeed = 0;
         npc.jumping = false;
      }
      charsLeft.push(npc);
      npc.jump = newJump;
      npc.airControl = true;
      checkClip = createEmptyMovieClip("charCheckClip" + i,getNextHighestDepth());
      checkClip.player = npc;
      checkClip.onEnterFrame = function()
      {
         if(this.player._y > 500)
         {
            delete this.onEnterFrame;
            delete this.player.onEnterFrame;
            this.player._visible = false;
            splash(this.player);
            _global.RealityTV.removePlayer(this.player.num);
            checkWin();
            if(this.player == char)
            {
               _root.takeClick._visible = true;
               maxWait = 50;
            }
         }
         if(this.player != char && this.player.curTotem.curState == "shake" && !this.player.jumping)
         {
            if(Math.random() * (8 - this.player.num) * 3 < 1)
            {
               chooseRandomTotem(this.player);
            }
         }
      };
      i++;
   }
   _root.nextFrame();
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = 640;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Totem Hop Game";
roomNo = 256;
hasItems = false;
numTotems = 14;
totemGround = 480;
useTargetControl = true;
charsLeft = [];
maxWait = 200;
_root.navBar._visible = false;
initTotems();
initInterface();
_root.makeBackground();
water2.t = 0;
water2.by = water2._y;
water2.onEnterFrame = function()
{
   this.t += 0.1;
   this._rotation = 1 * Math.sin(this.t);
   this._y = this.by + 1 * Math.sin(this.t - 1.5);
};
