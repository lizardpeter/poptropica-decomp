function interfaceLoaded()
{
   holder_mc.attachMovie("interfaceClip","interfaceClip",holder_mc.getNextHighestDepth());
   _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
   _global.RealityTV.setInterfaceAlpha(65);
   thisVar.playerArray = _global.RealityTV.getPlayers();
   thisVar.playaz = thisVar.playerArray.length;
   thisVar.numChars = thisVar.playaz - 1;
   owner.loadSceneChars(thisVar.numChars);
   thisVar.createGliders();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.isPlayer = false;
   gPlayers = _global.RealityTV.getPlayers();
   j = 0;
   while(j < 8)
   {
      this["char" + j]._alpha = 0;
      j++;
   }
   i = 0;
   while(i <= numChars)
   {
      this.winners.push(gPlayers[i].skillLevel);
      npc = this["char" + i];
      npc._alpha = 100;
      npc.num = gPlayers[i].skillLevel;
      look = _global.RealityTV.getlook(npc.num);
      npc.avatar.setLook(look.split(","));
      npc.avatar.nextFrame();
      npc.nextFrame();
      npc._xscale *= -1;
      delete npc.onRollOver;
      delete npc.onRelease;
      delete npc.onPress;
      if(i == 0)
      {
         npc = char;
         npc.num = 0;
      }
      npc.isPlayer = false;
      i++;
   }
   _root.nextFrame();
}
function init2()
{
   char._xscale = - char.charScale;
   char.onEnterFrame = null;
   char.action("glide");
   i = 1;
   while(i <= playerArray.length)
   {
      var char = this["char" + i];
      char.avatar._x = -50;
      char.avatar._y = 50;
      char.onEnterFrame = null;
      char.action("glide");
      i++;
   }
   this._x = 8000;
}
function createGliders()
{
   var _loc2_ = playerArray.length - 1;
   while(_loc2_ > -1)
   {
      g = attachMovie("Glider","g" + _loc2_,this.getNextHighestDepth());
      if(_loc2_ == 0)
      {
         g.nextFrame();
         char.avatar._x = -50;
         char.avatar._y = 50;
      }
      if(_loc2_ > 0)
      {
         g.char = this["char" + _loc2_];
      }
      else
      {
         g.char = this.char;
      }
      g.id = _loc2_;
      g.char.swapDepths(this.getNextHighestDepth());
      g.hitState = false;
      g._x = Math.random() * 100;
      g._y = Math.random() * 400;
      g.gx = g._x;
      g.gy = g._y;
      g.ax = 0;
      g.ay = 0;
      g.vx = 0;
      g.vy = 0;
      g.onEnterFrame = moveGlider;
      g.char._xscale = 50;
      g.char._yscale = 50;
      g.range = 30 + playerArray[_loc2_].skillLevel;
      g.colliding = false;
      _loc2_ = _loc2_ - 1;
   }
}
function moveGlider()
{
   var _loc6_;
   if(this == g0)
   {
      if(begun)
      {
         this.gx = _xmouse;
         this.gy = _ymouse;
      }
   }
   else
   {
      _loc6_ = seagull._y - this._y;
      if(Math.sqrt(_loc6_ * _loc6_) < this.range)
      {
         if(_loc6_ > 2)
         {
            this.gx = Math.random() * 300 + 100;
            this.gy -= 10;
         }
         else
         {
            this.gx = Math.random() * 300 + 100;
            this.gy += 10;
         }
      }
      else if(Math.random() * (60 - this.id) < 1)
      {
         this.gx = Math.random() * 300 + 100;
         this.gy = Math.random() * 260 + 100;
      }
   }
   var _loc4_;
   var _loc5_;
   if(!this.hitState)
   {
      if(this._parent.canKill || this.id == 0)
      {
         if(this.hitClip.hitTest(seagull.hitClip) || this.hitClip.hitTest(gLiquidHotMagma))
         {
            this._parent.canKill = false;
            this.hitState = true;
            if(this.id == 0)
            {
               _global.RealityTV.removePlayer(0);
            }
            else
            {
               _global.RealityTV.removePlayer(this._parent["char" + this.id].num);
            }
            this._parent.winners[this.id] = null;
            this._parent.playaz--;
            if(this._parent.playaz == 1)
            {
               _loc4_ = 0;
               while(_loc4_ < this._parent.winners.length)
               {
                  _root.trc(this._parent.winners[_loc4_] + " " + this._parent.winners);
                  if(this._parent.winners[_loc4_] != null)
                  {
                     var winner = this._parent.winners[_loc4_];
                     _loc5_ = function()
                     {
                        _global.RealityTV.miniGameOver(winner);
                     };
                     _global.setTimeout(mx.utils.Delegate.create(this,_loc5_),3000);
                  }
                  _loc4_ = _loc4_ + 1;
               }
            }
         }
      }
   }
   else
   {
      this.gy = 600;
      if(this._y > 590)
      {
      }
   }
   this.dx = this.gx - this._x;
   this.dy = this.gy - this._y;
   this._rotation += (this.dy / 2 - this._rotation) / 4;
   if(this._rotation < -30)
   {
      this._rotation += (-30 - this._rotation) / 4;
   }
   else if(this._rotation > 30)
   {
      this._rotation += (30 - this._rotation) / 4;
   }
   if(this.gx > this._x + 50)
   {
      this.ax = 1;
   }
   else if(this.gx < this._x - 50)
   {
      this.ax = -1;
   }
   else
   {
      this.ax = 0;
   }
   this.vx += this.ax;
   this.vx *= damp;
   this._x += this.vx;
   this.ay = this._rotation / 20;
   this.vy += this.ay + gravity;
   this.vy *= damp;
   this._y += this.vy;
   this.char._x = this._x;
   this.char._y = this._y;
   this.char._rotation = this._rotation + 80;
}
function startGame()
{
   showCountdown();
   begun = true;
   this._x = 0;
   char.avatar._x = -50;
   char.avatar._y = 50;
}
function showCountdown()
{
   utils.Utils.showBanner(_root,"3",1.2,true,true,40);
   var _loc4_ = function()
   {
      utils.Utils.showBanner(_root,"2",1.2,true,true,50);
   };
   var _loc6_ = function()
   {
      utils.Utils.showBanner(_root,"1",1.2,true,true,60);
   };
   var _loc5_ = function()
   {
      this._x = 0;
      this.enter1.onEnterFrame = enterFrame;
      utils.Utils.showBanner(_root,"GO!",1.2,true,true,80);
   };
   _global.setTimeout(mx.utils.Delegate.create(this,_loc4_),1200);
   _global.setTimeout(mx.utils.Delegate.create(this,_loc6_),2400);
   _global.setTimeout(mx.utils.Delegate.create(this,_loc5_),3600);
}
function enterFrame()
{
   seagullRate--;
   volcanoRate--;
   cloudRate--;
   if(cloudRate < 0)
   {
      releaseCloud();
      cloudRate = 100 + Math.random() * 100;
   }
   if(volcanoRate < 0)
   {
      releaseVolcano();
      volcanoRate = 450;
   }
   if(seagullRate < 0)
   {
      releaseSeagull();
      seagullRate = 80;
   }
   if(!this._parent.canKill)
   {
      this._parent.killTimer--;
      if(this._parent.killTimer < 0)
      {
         this._parent.canKill = true;
         this._parent.killTimer = 45;
      }
   }
}
function releaseSeagull()
{
   var _loc2_ = getNextHighestDepth();
   var gull = attachMovie("seagull","seagull",_loc2_);
   gull._xscale = gull._yscale = 50;
   gull._x = 800 + Math.random() * 100;
   gull._y = Math.random() * 400 + 30;
   gull.vx = 6;
   gull.t = Math.random() * 3;
   gull.onEnterFrame = function()
   {
      gull.t += 0.3;
      gull.vx += Math.sin(this.t / 2);
      if(gull.vx > 20)
      {
         gull.vx = 20;
      }
      if(gull.vx < 16)
      {
         gull.vx = 16;
      }
      gull._x -= gull.vx;
      if(gull._x < -50)
      {
         gull.onEnterFrame = null;
         gull.removeMovieClip();
      }
   };
}
function releaseVolcano()
{
   var _loc2_ = getNextHighestDepth();
   var volcano = attachMovie("volcano","volcano",_loc2_);
   volcano._x = 800;
   volcano._y = 400;
   volcano.vx = 6;
   volcano.bubbleRate = 10 + Math.random() * 30;
   volcano.onEnterFrame = function()
   {
      volcano.bubbleRate--;
      if(volcano.bubbleRate < 0)
      {
         volcano.bubbleRate = 10000;
         this._parent.addBubble(volcano);
      }
      volcano._x -= volcano.vx;
      if(volcano._x < -500)
      {
         volcano.onEnterFrame = null;
         volcano.removeMovieClip();
      }
   };
}
function releaseCloud()
{
   var _loc1_ = clouds.getNextHighestDepth();
   var _loc2_ = "cloud" + Math.ceil(Math.random() * 2);
   var cloud = clouds.attachMovie(_loc2_,"cloud" + _loc1_,_loc1_);
   cloud._x = 700;
   cloud._y = Math.random() * 460;
   cloud.vx = 3;
   cloud.onEnterFrame = function()
   {
      cloud._x -= cloud.vx;
      if(cloud._x < -400)
      {
         cloud.onEnterFrame = null;
         cloud.removeMovieClip();
      }
   };
}
function addBubble(scope)
{
   var _loc1_ = scope.attachMovie("Bubble","bubble",scope.getNextHighestDepth());
   _loc1_.swapDepths(scope.vol);
   _loc1_._y = 50;
   _loc1_._x = 0;
   _loc1_._xscale = _loc1_._yscale = 0;
   _loc1_.onEnterFrame = expandBubble;
}
function expandBubble()
{
   this._xscale = this._yscale += 3;
   if(this._xscale > 150)
   {
      makeSplash(this._x,this._y,this._parent);
      this._y = 700;
      delete this.onEnterFrame;
   }
}
function makeSplash(px, py, scope)
{
   var _loc1_;
   if(gLiquidHotMagma != null)
   {
      gLiquidHotMagma.removeMovieClip();
   }
   gLiquidHotMagma = scope.createEmptyMovieClip("magmaClip",scope.getNextHighestDepth());
   i = 1;
   while(i <= 10)
   {
      _loc1_ = gLiquidHotMagma.getNextHighestDepth();
      drop = gLiquidHotMagma.attachMovie("Drop","drop" + _loc1_,_loc1_);
      drop._xscale = drop._yscale = Math.random() * 100 + 50;
      drop._rotation = Math.random() * 360;
      drop._x = px + Math.random() * 20 - 10;
      drop._y = py + Math.random() * 60 - 30;
      drop.vy = -22 - (60 - drop._xscale) / 10;
      drop.onEnterFrame = moveDrop;
      i++;
   }
}
function moveDrop()
{
   this.vy += 1;
   this._y += this.vy;
   if(this.vy > 0 && this._y > volcano._y)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
this.scene = this;
roomName = "Hang Glider Game";
roomNo = 259;
var SRATE = 120;
var VRATE = 250;
var damp = 0.9;
var gravity = 0.5;
var seagullRate = SRATE;
var volcanoRate = VRATE;
var cloudRate = 31;
var winners = new Array();
var canKill = true;
var killTimer = 45;
var playerArray = new Array();
var mcListener = new Object();
var holder_mc = _root.createEmptyMovieClip("holder",_root.popunderDepth);
var mcLoader = new MovieClipLoader();
var loadingChars = new Array();
var loadedChars = 0;
var playaz = 0;
var owner = _root;
var thisVar = this;
var numChars = 0;
var begun = false;
mcLoader.loadClip("scenes/islandReality/immunityInterface.swf",holder_mc);
mcLoader.addListener(mcListener);
mcListener.onLoadInit = function()
{
   thisVar.interfaceLoaded();
};
_root.navBar._visible = false;
delete _root.pan;
delete _root.setPosition;
this.createEmptyMovieClip("enter1",this.getNextHighestDepth());
this.createEmptyMovieClip("enter2",this.getNextHighestDepth());
var gLiquidHotMagma = null;
