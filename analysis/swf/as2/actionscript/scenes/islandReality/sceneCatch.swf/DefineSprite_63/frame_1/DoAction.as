function init()
{
   this._xscale = this._yscale = 100 * scaleFactor;
}
function startGame()
{
   hitY = char._y - 260;
   pq = new BHeap();
   bombs = new BHeap();
   globalTime = 0;
   throwID = setInterval(this,"monkeyThrow",THROW_TIME);
   startChars();
   this.onEnterFrame = doUpdate;
}
function startChars()
{
   this.scores = new Array(NUM_PLAYERS);
   scores[0] = 0;
   char.skill = 0;
   RealityTV.updateScore(0,0);
   var _loc2_;
   var _loc3_ = 1;
   while(_loc3_ < NUM_PLAYERS)
   {
      _loc2_ = players[_loc3_];
      _loc2_.baseGround = baseGround;
      _loc2_.maxSpeed = _loc2_.runMaxSpeed - 21 + 3 * _loc2_.skill;
      _loc2_.maxVSpeed += -12 + 2 * _loc2_.skill;
      scores[_loc3_] = 0;
      RealityTV.updateScore(_loc2_.skill,0);
      _loc2_.thinkID = setInterval(this,"doThink",Math.ceil(THINK_TIME / _loc2_.skill),_loc2_);
      _loc3_ = _loc3_ + 1;
   }
}
function doUpdate()
{
   globalTime++;
}
function doThink(p)
{
   if(p.evadeItem._x == undefined || p.evadeItem.landT < globalTime)
   {
      pickEvade(p,p.evadeItem);
   }
   if(p.chaseItem._x == undefined)
   {
      pickTarget(p);
      testCollide(p,p.evadeItem);
   }
}
function testCollide(p, mc)
{
   var _loc7_ = mc.landT - globalTime;
   var _loc6_ = p.speed * _loc7_;
   if(Math.abs(mc.landX - _loc6_) >= 80)
   {
      return undefined;
   }
   var _loc2_ = mc.landX - p._x;
   var _loc3_ = p.chaseItem;
   if(_loc3_._x == undefined)
   {
      p.clickTarget(p._x - 128 * _loc2_,hitY);
      return undefined;
   }
   var _loc5_ = mc.landX - _loc3_.landX;
   if(_loc5_ * _loc2_ >= 0)
   {
      if(Math.abs(_loc5_) < 70)
      {
         p.clickTarget(p._x - 128 * _loc2_,hitY);
      }
   }
   else
   {
      p.clickTarget(p._x - 128 * _loc2_,baseGround);
      _loc3_.watchers--;
      pickTarget(p,_loc3_);
   }
}
function pickEvade(p, exclude)
{
   var _loc1_;
   var _loc2_ = -1;
   var _loc3_ = 0;
   while(true)
   {
      _loc1_ = MovieClip(bombs.peek(_loc3_++));
      if(_loc1_ == null)
      {
         break;
      }
      if(_loc1_ != exclude)
      {
         _loc2_ = _loc1_.landT - globalTime;
      }
      if(_loc2_ >= 0)
      {
         p.evadeItem = _loc1_;
         testCollide(_loc1_);
         return;
      }
   }
   return undefined;
}
function pickTarget(p, exclude)
{
   var _loc1_;
   var _loc2_ = -1;
   var _loc4_ = 0;
   while(true)
   {
      _loc1_ = MovieClip(pq.peek(_loc4_++));
      if(_loc1_ == null)
      {
         break;
      }
      if(_loc1_ != exclude)
      {
         _loc2_ = _loc1_.landT - globalTime;
      }
      if(!(_loc2_ < 0 || p.runMaxSpeed * _loc2_ < Math.abs(_loc1_.landX - char1._x)))
      {
         p.chaseItem = _loc1_;
         _loc1_.watchers++;
         if(_loc1_.watchers == MAX_WATCHERS)
         {
            pq.deleteObj(_loc1_);
         }
         p.clickTarget(_loc1_.landX,hitY);
         return;
      }
   }
   return undefined;
}
function getLandT(mc)
{
   var _loc2_ = 0.5 * AY;
   var _loc1_ = mc.vy;
   var _loc3_ = mc._y - hitY;
   return (- _loc1_ + Math.sqrt(_loc1_ * _loc1_ - 4 * _loc2_ * _loc3_)) / (2 * _loc2_);
}
function mkObject()
{
   var _loc1_ = new Object();
   var _loc2_ = Math.random();
   if(_loc2_ < 0.6)
   {
      _loc1_.myType = "Coconut";
      _loc1_.hitFunc = "doCatch";
      _loc1_.watchers = 0;
      _loc1_.util = 1;
   }
   else if(_loc2_ < 0.7)
   {
      _loc1_.myType = "BigBunch";
      _loc1_.hitFunc = "doCatch";
      _loc1_.watchers = 0;
      _loc1_.util = 3;
   }
   else if(_loc2_ < 1)
   {
      _loc1_.myType = "Bomb";
      _loc1_.hitFunc = "doHit";
      _loc1_.util = -2;
   }
   return _loc1_;
}
function monkeyThrow()
{
   var _loc3_ = mkObject();
   var _loc2_ = this.attachMovie(_loc3_.myType,"c" + objCount,objCount,_loc3_);
   objCount++;
   _loc2_._x = monkey._x;
   _loc2_._y = monkey._y;
   _loc2_.vx = 2 + 20 * Math.random();
   _loc2_.vy = -4 + -12 * Math.random();
   var _loc4_ = getLandT(_loc2_);
   _loc2_.landT = globalTime + _loc4_;
   _loc2_.landX = _loc2_._x + _loc2_.vx * _loc4_;
   if(_loc2_.util > 0)
   {
      pq.addObj(_loc2_.landT - _loc2_.util,_loc2_);
   }
   else
   {
      bombs.addObj(_loc2_.landT,_loc2_);
   }
   _loc2_.onEnterFrame = objDrop;
   monkeyChar.gotoAndPlay(2);
}
function objDrop()
{
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += 11;
   this.vy += AY;
   var _loc3_;
   var _loc2_;
   if(this._y >= baseGround)
   {
      destruct(this);
   }
   else
   {
      _loc2_ = 0;
      while(_loc2_ < NUM_PLAYERS)
      {
         _loc3_ = players[_loc2_];
         if(this.hitTest(_loc3_.avatar.hit) == true)
         {
            base[this.hitFunc](this,_loc2_);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
function destruct(item)
{
   if(item.util > 0)
   {
      pq.deleteObj(item);
   }
   else
   {
      bombs.deleteObj(item);
   }
   item.removeMovieClip();
}
function doHit(item, playerID)
{
   this.doExplode(item);
   var _loc2_ = players[playerID];
   _loc2_.hitChar(-6,-10,10);
}
function doCatch(item, pid)
{
   var _loc2_ = players[pid];
   makeScore(_loc2_,item);
   var _loc0_;
   var _loc1_ = scores[pid] += item.util;
   RealityTV.updateScore(_loc2_.skill,_loc1_);
   destruct(item);
   if(_loc1_ >= MAX_SCORE)
   {
      doGameEnd(players[pid]);
   }
}
function doExplode(item)
{
   function fade()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy *= 0.7;
      this.vx *= 0.7;
      this._alpha -= 9;
      this._xscale = this._yscale += 8;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
         count--;
         if(count <= 0)
         {
            boom.removeMovieClip();
         }
      }
   }
   var boom = this.createEmptyMovieClip("boom" + objCount,objCount++);
   boom._x = item._x;
   boom._y = item._y;
   var count = 12;
   var _loc2_;
   var _loc3_ = 0;
   while(_loc3_ < count)
   {
      _loc2_ = boom.attachMovie("Boom","b" + _loc3_,_loc3_);
      _loc2_._x = 4 * Math.random() - 2;
      _loc2_._y = 4 * Math.random() - 2;
      _loc2_.vx = 48 * Math.random() - 24;
      _loc2_.vy = 48 * Math.random() - 24;
      _loc2_._xscale = _loc2_._yscale = 8 * Math.random();
      if(_loc3_ % 3 == 0)
      {
         _loc2_.stop();
      }
      else
      {
         _loc2_.nextFrame();
      }
      _loc2_.onEnterFrame = fade;
      _loc3_ = _loc3_ + 1;
   }
   destruct(item);
}
function makeScore(p, it)
{
   var _loc2_ = this.attachMovie("ScoreNum","sc" + scoreCnt,scoreCnt++);
   if(p != char)
   {
      _loc2_.num.textColor = 16711680;
   }
   _loc2_.num.text = "+" + it.util;
   _loc2_._x = it._x;
   _loc2_._y = it._y;
   _loc2_.t = 0;
   _loc2_.onEnterFrame = function()
   {
      this._y -= 2;
      this.t++;
      if(this.t > 31)
      {
         this.removeMovieClip();
      }
   };
}
function doGameEnd(winner)
{
   clearInterval(throwID);
   var _loc3_;
   var _loc2_ = players.length - 1;
   while(_loc2_ >= 1)
   {
      _loc3_ = players[_loc2_];
      clearInterval(_loc3_.thinkID);
      _loc3_.clickTarget(_loc3_._x,baseGround);
      _loc2_ = _loc2_ - 1;
   }
   this.winner = winner;
   globalTime = 0;
   this.onEnterFrame = gameOver;
   delete bg.onPress;
   delete bg.onRelease;
}
function gameOver()
{
   var _loc2_;
   var _loc3_;
   if(++globalTime > 90)
   {
      RealityTV.miniGameOver(this.winner.skill);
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
            if(_loc2_ == winner)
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
   this.players = new Array(NUM_PLAYERS);
   players[0] = char;
   var _loc4_;
   var _loc5_ = 1;
   while(_loc5_ < NUM_PLAYERS)
   {
      _loc4_ = this["char" + _loc5_];
      _loc4_.skill = gPlayers[_loc5_].skillLevel;
      _loc4_.createNPC(200,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
      _loc4_.avatar.setLook(_global.RealityTV.getlook(_loc4_.skill).split(","));
      _loc4_.avatar.nextFrame();
      _loc4_.onPress = _loc4_.onRelease = _loc4_.onRollOver = _loc4_.onRollOut = null;
      _loc4_.interaction = "none";
      _loc4_.Static = true;
      players[_loc5_] = _loc4_;
      _loc5_ = _loc5_ + 1;
   }
   _loc5_ = NUM_PLAYERS;
   while(_loc5_ < 8)
   {
      this["char" + _loc5_]._visible = false;
      _loc5_ = _loc5_ + 1;
   }
   _root.nextFrame();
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
function doBitmap()
{
   var _loc1_ = new flash.geom.Matrix(1,0,0,1,leftLimit / scaleFactor,upLimit / scaleFactor);
   _loc1_.scale(scaleFactor,scaleFactor);
   var _loc2_ = new flash.display.BitmapData(rightLimit + leftLimit,upLimit + downLimit,false,4294967295);
   _loc2_.draw(bgVector,_loc1_);
   bg.attachBitmap(_loc2_,1);
   bgVector._visible = false;
   bg._xscale = bg._yscale = 100 / scaleFactor;
   bg._x = (- leftLimit) / scaleFactor;
   bg._y = (- upLimit) / scaleFactor;
}
function mySplice(a, i)
{
   a[i] = a[a.length - 1];
   a.length -= 1;
}
useScalePan = true;
var scaleFactor = 0.75;
baseGround = 914;
gravity = 1.5;
leftLimit = -550 * scaleFactor;
rightLimit = 2000 * scaleFactor;
upLimit = -280 * scaleFactor;
downLimit = 940 * scaleFactor;
roomName = "Coconut Catch Game";
roomNo = 249;
hasItems = false;
var NUM_PLAYERS = 8;
var MAX_WATCHERS = 3;
var THROW_TIME = 700;
var THINK_TIME = 1200;
var HIT_DIST = 50;
var MAX_SCORE = 20;
_root.navBar._visible = false;
var scoreCnt = 10000;
var objCount = 100;
var throwID;
var AY = 0.5;
var gPlayers;
var players;
var scores;
var pq;
var bombs;
var base = this;
var globalTime;
var hitY;
doBitmap();
initInterface();
