function init()
{
   makePlayers();
   boar.vx = - V_BOAR;
   boar._x = 0.5 * (BOAR_MAX + BOAR_MIN);
   boar.t = 0;
   boar.prev = 1;
   walls = [wall0,wall1];
}
function startGame()
{
   boar.onEnterFrame = doBoar;
   initAI();
   mkWaterfall();
}
function mkWaterfall()
{
   var _loc6_ = new Array(12);
   var _loc1_ = 0;
   while(_loc1_ < 12)
   {
      _loc6_[_loc1_] = {x:20 + 10 * _loc1_ + Math.sin(_loc1_ * 3.141592653589793 / 2),y:4 * _loc1_ * _loc1_,vx:4,vy:2 + 2 * _loc1_};
      _loc1_ = _loc1_ + 1;
   }
   myMatrix = new flash.geom.Matrix();
   myMatrix.createGradientBox(100,100,1.1780972450961724,0,0);
   waterfall.pts = _loc6_;
   waterfall.t = 0;
   waterfall.bot = 0;
   waterfall.onEnterFrame = doWater;
}
function initAI()
{
   var _loc2_;
   var _loc3_ = 1;
   while(_loc3_ < NUM_PLAYERS)
   {
      _loc2_ = players[_loc3_];
      _loc2_.goal = EMPTY;
      _loc2_.baseGround = baseGround;
      _loc2_.checkHits = true;
      _loc2_.ai_id = setInterval(this,"doAI",AI_TIME,_loc2_);
      _loc3_ = _loc3_ + 1;
   }
}
function makePlayers()
{
   this.wells = new Array(NUM_PLAYERS);
   this.jars = new Array(NUM_PLAYERS);
   var _loc2_;
   var _loc5_;
   var _loc4_ = 0;
   while(_loc4_ < NUM_PLAYERS)
   {
      _loc2_ = players[_loc4_];
      _loc2_.id = _loc4_;
      _loc2_.maxSpeed = _loc2_.runMaxSpeed - 12 + 2 * _loc2_.skill;
      _loc2_.fastSpin = _loc2_.slowSpin = 0.5;
      _loc2_.rec = -1;
      RealityTV.updateScore(_loc2_.skill,0);
      _loc5_ = this["well" + _loc4_];
      _loc5_.water._yscale = 0;
      _loc5_.amt = 0;
      wells[_loc4_] = _loc5_;
      _loc4_ = _loc4_ + 1;
   }
   var _loc3_;
   _loc4_ = 0;
   while(_loc4_ < NUM_PLAYERS)
   {
      _loc3_ = this["jar" + _loc4_];
      _loc3_.id = _loc4_;
      _loc3_.amt = 0;
      _loc3_.water._yscale = 0;
      _loc3_.myChar = players[_loc4_];
      _loc3_.onEnterFrame = moveJar;
      _loc3_.updateFunc = jarChecks;
      jars[_loc4_] = _loc3_;
      _loc4_ = _loc4_ + 1;
   }
}
function doAI(p)
{
   var _loc4_ = jars[p.id];
   var _loc3_ = p._x + LookAhead * -10 * (p._xscale / 100);
   if(p.jumping == true)
   {
      clearInterval(p.ai_id);
      p.ai_id = setInterval(this,"doJump",JUMP_TIME,p);
      doJump(p);
      return undefined;
   }
   if(Math.abs(_loc3_ - boar.newX) < 1.5 * boar._width && Math.abs(p._y - boar._y) < boar._height)
   {
      p.clickTarget(p._x - 2 * boar.vx,p._y - 1000);
      clearInterval(p.ai_id);
      p.ai_id = setInterval(this,"doJump",JUMP_TIME,p);
      return undefined;
   }
   if(jumpWalls(_loc3_,p._y) == true)
   {
      p.clickTarget(_loc3_,p._y - 1000);
      clearInterval(p.ai_id);
      p.ai_id = setInterval(this,"doJump",JUMP_TIME,p);
      return undefined;
   }
   if(p.goal == FILL)
   {
      if(_loc4_.amt > 70)
      {
         p.clickTarget(wellHit._x,wellHit._y);
         p.goal = EMPTY;
      }
   }
   else if(p.goal == EMPTY)
   {
      if(_loc4_.amt == 0)
      {
         p.clickTarget(WATERFALL_X - 16,baseGround);
         p.goal = FILL;
      }
   }
}
function doJump(p)
{
   var _loc4_;
   var _loc2_;
   var _loc5_;
   var _loc1_;
   if(p.jumping == false)
   {
      setGoal(p);
   }
   else
   {
      if(p._y < baseGround - 300)
      {
         return undefined;
      }
      _loc4_ = p._x + LookAhead * p.speed;
      _loc5_ = walls.length;
      _loc1_ = 0;
      while(_loc1_ < _loc5_)
      {
         _loc2_ = walls[_loc1_];
         if(Math.abs(_loc4_ - _loc2_._x) < 0.5 * _loc2_._width)
         {
            return undefined;
         }
         _loc1_ = _loc1_ + 1;
      }
      if(Math.abs(_loc4_ - boar.newX) <= 1.5 * boar._width)
      {
         if(p._y <= baseGround - 80)
         {
            p.clickTarget(p._x - 32 * boar.vx,baseGround);
         }
         else
         {
            p.clickTarget(p._x + 32 * boar.vx,baseGround);
         }
      }
   }
}
function jumpWalls(newX, newY)
{
   var _loc1_;
   var _loc3_ = walls.length;
   var _loc2_ = 0;
   while(_loc2_ < _loc3_)
   {
      _loc1_ = walls[_loc2_];
      if(Math.abs(newX - _loc1_._x) < 0.5 * _loc1_._width && Math.abs(newY - _loc1_._y) <= _loc1_._height / 2)
      {
         return true;
      }
      _loc2_ = _loc2_ + 1;
   }
   return false;
}
function setGoal(p)
{
   clearInterval(p.ai_id);
   var _loc3_ = jars[p.id];
   if(_loc3_.amt > 0)
   {
      p.clickTarget(wellHit._x,wellHit._y);
      p.goal = EMPTY;
   }
   else
   {
      p.clickTarget(WATERFALL_X - 16,baseGround);
      p.goal = FILL;
   }
   p.ai_id = setInterval(this,"doAI",AI_TIME,p);
}
function moveJar()
{
   if(this.myChar._xscale > 0)
   {
      this._rotation = this.myChar.avatar._rotation;
   }
   else
   {
      this._rotation = - this.myChar.avatar._rotation;
   }
   this._x = this.myChar._x;
   this._y = this.myChar._y + this.myChar.avatar.head._y * 0.36 - 60;
   this.updateFunc();
}
function fillJar()
{
   if(this._x > WATERFALL_X)
   {
      this.updateFunc = jarChecks;
   }
   else
   {
      this.amt += FILL_RATE;
      if(this.amt >= MAX_WATER)
      {
         this.amt = MAX_WATER;
         overflow(this);
      }
      this.water._yscale = this.amt;
   }
}
function fillWell()
{
   if(this.hitTest(nozzle) == false)
   {
      this.updateFunc = jarChecks;
      return undefined;
   }
   if(this.amt == 0)
   {
      return undefined;
   }
   this.amt -= FILL_RATE;
   if(this.amt <= 0)
   {
      this.amt = 0;
   }
   this.water._yscale = this.amt;
   var _loc2_ = wells[this.id];
   _loc2_.amt += WELL_RATIO * FILL_RATE;
   if(_loc2_.amt >= 100)
   {
      _loc2_.amt = 100;
      doGameEnd(this.myChar.skill);
   }
   RealityTV.updateScore(this.myChar.skill,Math.floor(_loc2_.amt) + "%");
   _loc2_.water._yscale = _loc2_.amt;
}
function jarChecks()
{
   var _loc2_ = 100 - 1.1111111111111112 * Math.abs(this._rotation);
   this.water._rotation = - this._rotation;
   if(this.amt > _loc2_ && this.amt > 0)
   {
      this.amt = _loc2_;
      overflow(this);
      this.water._yscale = this.amt;
   }
   if(this._x <= WATERFALL_X)
   {
      this.updateFunc = fillJar;
   }
   else if(this._x > 2425 && this.hitTest(nozzle) == true)
   {
      this.updateFunc = fillWell;
   }
}
function overflow(b)
{
   var _loc4_ = 0;
   var _loc2_;
   while(_loc4_ < 2)
   {
      _loc2_ = this.attachMovie("Droplet","drop" + objCount,objCount++);
      _loc2_._x = b._x - 10 + 20 * Math.random();
      _loc2_._y = b._y - b._height;
      _loc2_.vy = -2 * Math.random();
      _loc2_.vx = b.myChar.speed + 2 * Math.random() - 1;
      _loc2_.onEnterFrame = doDrop;
      _loc4_ = _loc4_ + 1;
   }
}
function doDrop()
{
   this.vy += 0.5;
   this.vx *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 4;
   if(this._yscale <= 10)
   {
      this.removeMovieClip();
   }
}
function doBoar()
{
   this._x += this.vx;
   animBoar(this);
   if(this._x < BOAR_MIN || this._x > BOAR_MAX)
   {
      this.vx *= -1;
      this._xscale *= -1;
      this._x += this.vx;
   }
   var _loc2_ = players[0];
   if(_loc2_.rec == -1 && this.hitTest(_loc2_.avatar.hit))
   {
      doHit(_loc2_);
   }
   _loc2_ = players[this.prev];
   if(_loc2_.rec == -1 && this.hitTest(_loc2_.avatar.hit))
   {
      doHit(_loc2_);
   }
   if(++this.prev == NUM_PLAYERS)
   {
      this.prev = 1;
   }
   this.newX = this._x + LookAhead * this.vx;
}
function animBoar(b)
{
   b.t += 0.4;
   var _loc2_ = Math.cos(b.t);
   b.head._rotation = -20 + 20 * _loc2_;
   b.fl_leg._rotation = b.fr_leg._rotation = 30 * _loc2_;
   b.bl_leg._rotation = b.br_leg._rotation = -30 * _loc2_;
   b._rotation = (- b._xscale / 10) * _loc2_;
   b.tail._rotation = 20 * _loc2_ - 20;
   b._y = BOAR_Y + 8 * _loc2_;
}
function doHit(p)
{
   if(p != char)
   {
      clearInterval(this.ai_id);
   }
   p.rec = setInterval(this,"recover",2000,p);
   p.hitChar(-6,-10,10);
   var _loc3_ = jars[p.id];
   _loc3_.amt = 0;
   _loc3_.water._yscale = 0;
}
function recover(p)
{
   clearInterval(p.rec);
   p.rec = -1;
   if(p != char)
   {
      setGoal(p);
   }
}
function doGameEnd(id)
{
   this.onEnterFrame = boar.onEnterFrame = null;
   delete bg.onPress;
   delete bg.onRelease;
   var _loc3_;
   var _loc2_ = 1;
   while(_loc2_ < NUM_PLAYERS)
   {
      _loc3_ = players[_loc2_];
      clearInterval(_loc3_.ai_id);
      _loc3_.clickTarget(_loc3_._x,baseGround);
      _loc2_ = _loc2_ + 1;
   }
   this.winner = id;
   this.globalTime = 0;
   this.onEnterFrame = gameOver;
}
function gameOver()
{
   function mySplice(a, i)
   {
      a[i] = a[a.length - 1];
      a.length -= 1;
   }
   var _loc2_;
   var _loc3_;
   if(++globalTime > 80)
   {
      RealityTV.miniGameOver(this.winner);
      delete this.onEnterFrame;
   }
   else
   {
      _loc3_ = players.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = players[_loc3_];
         if(_loc2_.falling == false && _loc2_.jumping == false)
         {
            if(_loc2_.skill == winner)
            {
               _loc2_.avatar.gotoAndPlay("proud");
            }
            else
            {
               _loc2_.avatar.gotoAndPlay("cry");
            }
            mySplice(players,_loc3_);
         }
         _loc3_ = _loc3_ - 1;
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   players = new Array(NUM_PLAYERS);
   players[0] = char;
   char.skill = 0;
   var _loc4_;
   var _loc5_ = 1;
   while(_loc5_ < NUM_PLAYERS)
   {
      _loc4_ = this["char" + _loc5_];
      _loc4_.Static = true;
      _loc4_.interaction = "none";
      _loc4_.skill = gPlayers[_loc5_].skillLevel;
      _loc4_.createNPC(200,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
      _loc4_.avatar.setLook(_global.RealityTV.getlook(_loc4_.skill).split(","));
      _loc4_.avatar.nextFrame();
      delete _loc4_.onPress;
      delete _loc4_.onRelease;
      delete _loc4_.onRollOut;
      delete _loc4_.onRollOver;
      players[_loc5_] = _loc4_;
      _loc5_ = _loc5_ + 1;
   }
   _loc5_ = NUM_PLAYERS;
   while(_loc5_ < 8)
   {
      this["char" + _loc5_]._visible = false;
      this["jar" + _loc5_]._visible = false;
      _loc5_ = _loc5_ + 1;
   }
   _root.nextFrame();
}
function doWater()
{
   this.clear();
   myMatrix.ty = this.bot;
   this.bot = (this.bot + 16) % 40000;
   this.beginGradientFill("linear",[6210266,6605539,7660284],[94,94,94],[40,150,255],myMatrix,"reflect");
   this.moveTo(0,0);
   this.t += 0.1;
   var _loc5_ = this.pts.length - 1;
   var _loc2_;
   var _loc3_ = this.pts[0];
   var _loc4_ = 0;
   while(_loc4_ < _loc5_)
   {
      _loc2_ = _loc3_;
      _loc3_ = this.pts[_loc4_ + 1];
      this.curveTo((_loc2_.x + _loc3_.x) / 2,(_loc2_.y + _loc3_.y) / 2,_loc3_.x,_loc3_.y);
      _loc2_.x += _loc2_.vx;
      _loc2_.y += _loc2_.vy;
      _loc2_.vy += 0.5;
      _loc4_ = _loc4_ + 1;
   }
   _loc3_.x += _loc3_.vx;
   _loc3_.y += _loc3_.vy;
   _loc3_.vy += 1;
   if(_loc2_.y > 400)
   {
      this.pts.pop();
      _loc3_ = {x:10,y:-20,vx:4.5,vy:1 + 0.5 * Math.sin(this.t)};
      this.pts.unshift(_loc3_);
   }
   this.lineTo(100,400);
   this.lineTo(0,400);
   this.lineTo(0,0);
   this.endFill();
}
function initInterface()
{
   function interfaceLoaded()
   {
      holder_mc.attachMovie("interfaceClip","interfaceClip",owner.popunderDepth);
      _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
      thisVar.gPlayers = _global.RealityTV.getPlayers();
      NUM_PLAYERS = gPlayers.length;
      owner.loadSceneChars(NUM_PLAYERS - 1);
   }
   var _loc5_ = new Object();
   var holder_mc = _root.createEmptyMovieClip("holder",_root.popunderDepth);
   var _loc4_ = new MovieClipLoader();
   var owner = _root;
   var thisVar = this;
   _loc5_.onLoadInit = interfaceLoaded;
   _loc4_.loadClip("scenes/islandReality/immunityInterface.swf",holder_mc);
   _loc4_.addListener(_loc5_);
}
baseGround = 780;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2790;
upLimit = 0;
downLimit = 790;
roomName = "Water Jar Race";
roomNo = 251;
hasItems = false;
var NUM_PLAYERS = 8;
var AI_TIME = 200;
var JUMP_TIME = 400;
var LookAhead = 10;
var V_BOAR = 10;
var BOAR_Y = boar._y;
var BOAR_MIN = 700;
var BOAR_MAX = 2300;
var WATERFALL_X = 150;
var FILL = 0;
var EMPTY = 1;
var WELL_RATIO = 0.34;
var MAX_WATER = 100;
var FILL_RATE = 4;
var myMatrix;
_root.navBar._visible = false;
var objCount = 100;
var gPlayers;
var players;
var jars;
var wells;
var walls;
initInterface();
_root.makeBackground();
_root.makeForeground();
