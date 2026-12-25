function init()
{
   delete _root.camera.onEnterFrame;
   this.myArrow._visible = false;
   this.myArrow._x = coconutLoc._x;
   this.myArrow._y = coconutLoc._y;
   shell1.score = 10;
   shell2.score = 20;
   shell1.baseY = shell1._y;
   shell2.baseY = shell2._y;
   shell1.vy = shell1._height / 64;
   shell2.vy = shell2._height / 64;
   shell1.vr = shell2.vr = 0;
   shell1.mask = m1;
   shell2.mask = m2;
   shell1.t = Math.random();
   shell2.t = 2 * Math.random();
   this._x = 0;
   this._y = stageHeight - downLimit;
   initPlayers();
}
function startGame()
{
   char1._xscale = -char1.charScale;
   char._xscale = -char.charScale;
   pid = -1;
   doRound(curRound);
   char._x = char1._x = waitLoc._x;
   char._y = char1._y = waitLoc._y;
   shell1.onEnterFrame = shell2.onEnterFrame = doFloat;
   doNextTurn();
}
function doNextTurn()
{
   pid++;
   if(pid >= players.length)
   {
      pid = 0;
      if(++curRound > MAX_ROUNDS)
      {
         if(tryGameEnd() == true)
         {
            doGameEnd(players[0].skill);
            return;
         }
      }
      doRound(curRound);
   }
   setChar(pid);
   curChar.avatar.gotoAndPlay("walk");
   this.onEnterFrame = doWalk;
}
function doTurn()
{
   if(curChar != char)
   {
      doAI();
   }
   else
   {
      this.onEnterFrame = doArrow;
      this.onMouseDown = humanThrow;
      myArrow._visible = true;
   }
}
function doArrow()
{
   var _loc4_ = this._xmouse - myArrow._x;
   var _loc3_ = this._ymouse - myArrow._y;
   var _loc5_ = Math.atan2(_loc4_, -_loc3_);
   var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc2_ > MAX_LEN)
   {
      _loc2_ = MAX_LEN;
   }
   else if(_loc2_ < 20)
   {
      _loc2_ = 20;
   }
   myArrow._rotation = DEG_PER_RAD * _loc5_;
   myArrow.body._yscale = _loc2_;
   myArrow.head._y = -_loc2_;
}
function humanThrow()
{
   myArrow._visible = false;
   delete this.onEnterFrame;
   delete this.onMouseDown;
   var _loc3_ = this._xmouse - coconutLoc._x;
   var _loc2_ = this._ymouse - coconutLoc._y;
   makeCoconut(_loc3_ / 10, _loc2_ / 10);
}
function walkBack()
{
   curChar._x -= walkSpeed;
   if(Math.abs(curChar._x - waitLoc._x) < walkSpeed)
   {
      curChar._x = waitLoc._x;
      curChar._xscale = -curChar.charScale;
      curChar.avatar.gotoAndStop("stand");
      delete this.onEnterFrame;
      doNextTurn();
   }
}
function doAI()
{
   var _loc1_ = undefined;
   if(curRound >= MAX_ROUNDS && curPlayer.score + 10 < maxScore)
   {
      _loc1_ = shell2;
   }
   else if(Math.random() < 0.5)
   {
      _loc1_ = shell1;
   }
   else
   {
      _loc1_ = shell2;
   }
   var _loc6_ = _loc1_._x - coconutLoc._x;
   var _loc7_ = _loc1_._y - _loc1_._height / 2 - coconutLoc._y;
   var _loc3_ = _loc6_ / 30;
   var _loc4_ = _loc6_ / _loc3_;
   var _loc5_ = (_loc7_ - 0.5 * AY * _loc4_ * _loc4_) / _loc4_;
   var _loc2_ = 7 / (5 * curPlayer.skill);
   _loc3_ *= 1 - _loc2_ + 2 * _loc2_ * Math.random();
   _loc5_ *= 1 - _loc2_ + 2 * _loc2_ * Math.random();
   makeCoconut(_loc3_, _loc5_);
}
function makeCoconut(vx, vy) /*: 5 4 3 */
{
   curChar.avatar.gotoAndPlay("throw");
   var _loc2_ = this.attachMovie("Coconut", "c" + objCount, objCount++);
   _loc2_._x = coconutLoc._x;
   _loc2_._y = coconutLoc._y;
   _loc2_.vx = vx;
   _loc2_.vy = vy;
   _loc2_.onEnterFrame = doFall;
}
function mkSplash(mc)
{
   function doDrop()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vx *= 0.9;
      this.vy += gravity;
      if(this._y > MAX_Y + 10)
      {
         this.removeMovieClip();
      }
   }
   maskObj(mc);
   var _loc2_ = undefined;
   for(var _loc4_ = 0; _loc4_ < 6; _loc4_++)
   {
      _loc2_ = this.attachMovie("Drop", "d" + objCount, objCount++);
      _loc2_._x = mc._x - 4 + 8 * Math.random();
      _loc2_._y = mc._y + mc._height / 2;
      _loc2_.vx = _loc2_._x - mc._x;
      _loc2_.vy = -4 - mc.vy / 2 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 40 + 80 * Math.random();
      _loc2_.onEnterFrame = doDrop;
   }
}
function maskObj(mc)
{
   var _loc2_ = this.createEmptyMovieClip("m" + objCount, objCount++);
   _loc2_._x = mc._x - mc._width / 2 - 40;
   _loc2_._y = mc._y - mc._height / 2 - 10;
   var _loc5_ = mc._width + 80;
   var _loc4_ = mc._height + 12;
   _loc2_.beginFill(0);
   _loc2_.moveTo(0, 0);
   _loc2_.lineTo(_loc5_, 0);
   _loc2_.lineTo(_loc5_, _loc4_);
   _loc2_.lineTo(0, _loc4_);
   _loc2_.endFill();
   mc.setMask(_loc2_);
   mc.myMask = _loc2_;
   mc.onEnterFrame = dropOut;
}
function dropOut()
{
   this._y += this.vy;
   this._x += this.vx;
   this.vy += AY;
   if(this._y - this._height / 2 > this.myMask._y + this.myMask._height)
   {
      this.myMask.removeMovieClip();
      this.removeMovieClip();
   }
}
function doScore(x, y, s) /*: 6 5 4 3 */
{
   function up()
   {
      this._y -= 2;
      if(this._y < this.endy)
      {
         this.removeMovieClip();
      }
   }
   var _loc2_ = this.attachMovie("Score", "s" + objCount, objCount++);
   _loc2_._x = x;
   _loc2_._y = y;
   _loc2_.endy = _loc2_._y - 60;
   _loc2_.fld.text = "+" + s;
   _loc2_.onEnterFrame = up;
}
function tryGameEnd()
{
   var _loc2_ = undefined;
   for(var _loc1_ = players.length - 1; _loc1_ >= 0; _loc1_--)
   {
      _loc2_ = players[_loc1_];
      if(_loc2_.score < maxScore)
      {
         RealityTV.removePlayer(_loc2_.skill);
         players.splice(_loc1_, 1);
      }
   }
   if(players.length == 1)
   {
      return true;
   }
   return false;
}
function doFall()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += AY;
   if(this.hitTest(shell1.hit) == true)
   {
      doCatch(this, shell1);
   }
   else if(this.hitTest(shell2.hit) == true)
   {
      doCatch(this, shell2);
   }
   else if(this._y + this._height / 2 > MAX_Y)
   {
      mkSplash(this);
      endTurn();
   }
}
function doCatch(mc, shell)
{
   curPlayer.score += shell.score;
   RealityTV.updateScore(curPlayer.skill, curPlayer.score);
   if(curPlayer.score > maxScore)
   {
      maxScore = curPlayer.score;
   }
   endTurn();
   shell.vy += 10 * mc.vy / shell._height;
   shell.vr = (mc._x - shell._x) / 6;
   doScore(mc._x, mc._y, shell.score);
   maskObj(mc);
}
function doFloat()
{
   this._y += this.vy;
   this.vr *= 0.9;
   if(Math.abs(this.vy) > this._height / 80)
   {
      this.vy *= 0.9;
   }
   this._rotation += this.vr;
   this.vr += -0.1 * this._rotation;
   this.vy += 0.02 * (this.baseY - this._y);
   this.t += 0.01;
   this.mask._x = this._x += 0.1 * Math.cos(this.t);
}
function endTurn()
{
   curChar._xscale = curChar.charScale;
   curChar.avatar.gotoAndPlay("walk");
   this.onEnterFrame = walkBack;
}
function setChar(i)
{
   curPlayer = players[i];
   RealityTV.showPlayerTurn(curPlayer.skill);
   if(curPlayer.skill == 0)
   {
      curChar = char;
   }
   else
   {
      curChar = char1;
      curChar.avatar.setLook(_global.RealityTV.getlook(curPlayer.skill).split(","));
      curChar.avatar.setParts();
   }
}
function doRound(i)
{
   function wait()
   {
      if(++this.t >= 60)
      {
         this.removeMovieClip();
      }
   }
   var _loc2_ = this._parent.attachMovie("Round", "r", 10000);
   _loc2_._x = (stageWidth - _loc2_._width) / 2;
   _loc2_._y = (stageHeight - _loc2_._height) / 2;
   if(i > MAX_ROUNDS)
   {
      _loc2_.fld.text = "TIE BREAKER";
   }
   else
   {
      _loc2_.fld.text = "ROUND " + i;
   }
   _loc2_.t = 0;
   _loc2_.onEnterFrame = wait;
}
function doWalk()
{
   curChar._x += walkSpeed;
   if(Math.abs(curChar._x - throwLoc._x) < walkSpeed)
   {
      curChar._x = throwLoc._x;
      curChar.avatar.gotoAndPlay("stand");
      if(curChar != char)
      {
         this.myTime = 20;
      }
      else
      {
         this.myTime = 0;
      }
      this.onEnterFrame = doWait;
   }
}
function doWait()
{
   if(myTime-- <= 0)
   {
      delete this.onEnterFrame;
      doTurn();
   }
}
function doGameEnd(winner)
{
   RealityTV.miniGameOver(winner);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.skill = 0;
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1.onPress = char1.onRelease = char1.onRollOver = char1.onRollOut = null;
   char1.interaction = "none";
   char1.Static = true;
   char1.isPlayer = false;
   char.isPlayer = false;
   _root.nextFrame();
}
function initPlayers()
{
   this.players = new Array(NUM_PLAYERS);
   var _loc3_ = undefined;
   for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      _loc3_ = new Object();
      _loc3_.skill = gPlayers[_loc2_].skillLevel;
      _loc3_.score = 0;
      RealityTV.updateScore(_loc3_.skill, 0);
      players[_loc2_] = _loc3_;
   }
   maxScore = 0;
}
function initInterface()
{
   function interfaceLoaded()
   {
      holder_mc.attachMovie("interfaceClip", "interfaceClip", owner.popunderDepth);
      _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
      gPlayers = _global.RealityTV.getPlayers();
      NUM_PLAYERS = gPlayers.length;
      owner.loadSceneChars(1);
   }
   var _loc5_ = new Object();
   var holder_mc = _root.createEmptyMovieClip("holder", _root.popunderDepth);
   var _loc4_ = new MovieClipLoader();
   var owner = _root;
   var _loc6_ = this;
   _loc5_.onLoadInit = interfaceLoaded;
   _loc4_.loadClip("scenes/islandReality/immunityInterface.swf", holder_mc);
   _loc4_.addListener(_loc5_);
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 432;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1450;
upLimit = 0;
downLimit = 500;
roomName = "Coconut Toss Game";
roomNo = 255;
hasItems = false;
var NUM_PLAYERS = 8;
var MAX_ROUNDS = 3;
var MAX_LEN = 200;
var MAX_Y = 470;
var DEG_PER_RAD = 57.29577951308232;
_root.navBar._visible = false;
var curRound = 1;
var scoreCnt = 10000;
var objCount = 100;
var walkSpeed = 10;
var AY = 1;
var gPlayers;
var players;
var maxScore;
var curPlayer;
var pid;
var curChar;
initInterface();
