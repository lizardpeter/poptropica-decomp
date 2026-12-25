function init()
{
   initGlows();
   var _loc3_ = board.attachMovie("Arrow", "arrow", 1000);
   _loc3_._x = 300;
   _loc3_._y = 400;
   _loc3_._visible = false;
   _loc3_._alpha = 60;
   delete _root.camera.onEnterFrame;
   delete _root.pan;
   this._x = (stageWidth - board._width) / 2 - board._x;
   initPucks();
}
function startGame()
{
   this._x = (stageWidth - board._width) / 2 - board._x;
   doRound();
   doNextTurn();
}
function initGlows()
{
   pGlow = board.glow;
   aGlow = board.ai_glow;
   pGlow._height = pGlow._width = aGlow._height = aGlow._width = 1.7 * RADIUS;
   pGlow._visible = aGlow._visible = false;
}
function makePucks()
{
   var _loc1_ = undefined;
   pucks = new Array(NUM_PLAYERS);
   for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      _loc1_ = board.attachMovie("Puck", "p" + _loc2_, _loc2_);
      _loc1_.id = _loc2_;
      _loc1_.skill = gPlayers[_loc2_].skillLevel;
      _loc1_._height = _loc1_._width = 2 * RADIUS;
      _loc1_._x = board.start._x;
      _loc1_._y = board.start._y;
      _loc1_._visible = false;
      pucks[_loc2_] = _loc1_;
   }
}
function initPucks()
{
   var _loc2_ = undefined;
   for(var _loc1_ = 0; _loc1_ < NUM_PLAYERS; _loc1_++)
   {
      _loc2_ = pucks[_loc1_];
      _loc2_.vx = _loc2_.vy = 0;
      bitmapChar(_loc2_);
   }
}
function resetPucks()
{
   var _loc1_ = undefined;
   for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      _loc1_ = pucks[_loc2_];
      delete _loc1_.onEnterFrame;
      _loc1_.vx = _loc1_.vy = 0;
      _loc1_._visible = false;
      _loc1_._x = board.start._x;
      _loc1_._y = board.start._y;
   }
}
function doRound()
{
   function myWait()
   {
      if(++this.t > 60)
      {
         this.removeMovieClip();
      }
   }
   var _loc2_ = this._parent.attachMovie("Round", "round", 10000);
   _loc2_.fld.text = "ROUND " + curRound;
   _loc2_._x = (stageWidth - _loc2_._width) / 2;
   _loc2_._y = (stageHeight - _loc2_._height) / 3;
   _loc2_.onEnterFrame = myWait;
   _loc2_.t = 0;
}
function doNextTurn()
{
   pid--;
   doScores();
   if(pid < 0)
   {
      if(++curRound > MAX_ROUNDS)
      {
         doGameEnd(order[0].skill);
         return;
      }
      else
      {
         doRound();
      }
      pid = pucks.length - 1;
   }
   var _loc2_ = pucks[pid];
   _loc2_._visible = true;
   curPuck = _loc2_;
   RealityTV.showPlayerTurn(_loc2_.skill);
   if(pid != 0)
   {
      doGlow(_loc2_, aGlow);
   }
   this.onEnterFrame = panToPuck;
}
function doHuman()
{
   var _loc2_ = pucks[0];
   _loc2_._visible = true;
   _loc2_.onPress = readyPuck;
   _loc2_.onRelease = _loc2_.onReleaseOutside = firePuck;
   this.onEnterFrame = doMove;
   doGlow(_loc2_, pGlow);
}
function doGlow(p, g)
{
   g.t = 0;
   g._alpha = 0;
   g._x = p._x;
   g._y = p._y;
   g._visible = true;
   g.onEnterFrame = throb;
}
function doAI(p)
{
   var _loc1_ = board.goal._x - p._x;
   var _loc4_ = board.goal._y - p._y;
   if(testLine(_loc1_, _loc4_) == false)
   {
      _loc1_ = getWallAim() - _loc1_;
   }
   var _loc3_ = 2 / p.skill;
   _loc1_ *= 1 + _loc3_ - 2 * _loc3_ * Math.random();
   _loc4_ *= 1 + _loc3_ - 2 * _loc3_ * Math.random();
   p.vx = getVelocity(_loc1_, 93);
   p.vy = getVelocity(_loc4_, 93);
   p.dtheta = 16 * Math.random();
   startTrack();
   p.onEnterFrame = doPuck;
}
function getWallAim()
{
   if(Math.random() < 0.5)
   {
      return 2 * (board._width - curPuck._x - RADIUS);
   }
   else
   {
      return -2 * (curPuck._x - RADIUS);
   }
}
function testLine(gx, gy) /*: 11 8 7 */
{
   var _loc10_ = Math.sqrt(gx * gx + gy * gy);
   var _loc6_ = _loc10_;
   var _loc2_ = undefined;
   gx /= _loc6_;
   gy /= _loc6_;
   var _loc4_ = undefined;
   var _loc3_ = undefined;
   var _loc9_ = pucks.length;
   var _loc5_ = undefined;
   for(var _loc1_ = 0; _loc1_ < _loc9_; _loc1_++)
   {
      if(_loc1_ == curPuck.id || pucks[_loc1_]._visible == false)
      {
      }
      else
      {
         _loc5_ = pucks[_loc1_];
         _loc4_ = _loc5_._x - curPuck._x;
         _loc3_ = _loc5_._y - curPuck._y;
         _loc2_ = _loc4_ * gx + _loc3_ * gy;
         if(_loc2_ < 0 || _loc2_ > _loc6_)
         {
         }
         else
         {
            _loc4_ -= _loc2_ * gx;
            _loc3_ -= _loc2_ * gy;
            if(_loc4_ * _loc4_ + _loc3_ * _loc3_ < 4 * RADIUS * RADIUS)
            {
               _loc6_ = _loc2_;
            }
         }
      }
   }
   if(_loc10_ - _loc6_ < 2 * RADIUS)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function getVelocity(d)
{
   var _loc1_ = V_MIN - (DAMP - 1) * d;
   return _loc1_;
}
function doWait()
{
   function wait()
   {
      if(curPuck.vx != 0 || curPuck.vy != 0)
      {
         return;
      }
      t++;
      if(t % 26 == 0)
      {
         aGlow.onEnterFrame = fadeOut;
      }
      else if(t % 31 == 0)
      {
         delete this.onEnterFrame;
         doAI(curPuck);
      }
   }
   var t = 0;
   this.onEnterFrame = wait;
}
function doMove()
{
   var _loc3_ = _root._ymouse - MID_Y;
   if(Math.abs(_loc3_) < 100)
   {
      return;
   }
   if(_loc3_ > 0 && this._y + SIZE < 1.2 * stageHeight)
   {
      if(this._y + SIZE <= stageHeight)
      {
         this._y = stageHeight - SIZE;
      }
      else
      {
         this._y -= (this._y + SIZE - stageHeight) / 10;
      }
   }
   else if(_loc3_ < 0 && this._y > -0.2 * stageHeight)
   {
      this._y += -this._y / 10;
      if(this._y > MAX_Y)
      {
         this._y = MAX_Y;
      }
   }
   else
   {
      this._y -= _loc3_ / 8;
   }
}
function checkPucks(p1)
{
   var _loc6_ = 2 * RADIUS;
   _loc6_ = Math.floor(_loc6_ * _loc6_);
   var _loc4_ = undefined;
   var _loc3_ = undefined;
   var _loc1_ = undefined;
   var _loc7_ = pucks.length;
   for(var _loc2_ = p1.id + 1; _loc2_ < _loc7_; _loc2_++)
   {
      _loc1_ = pucks[_loc2_];
      if(_loc1_._visible == false)
      {
      }
      else
      {
         _loc4_ = _loc1_._x - p1._x;
         _loc3_ = _loc1_._y - p1._y;
         if(_loc4_ * _loc4_ + _loc3_ * _loc3_ < _loc6_)
         {
            doCollide(p1, _loc1_, _loc4_, _loc3_);
         }
      }
   }
}
function doCollide(p1, p2, dx, dy) /*: 11 6 5 10 9 */
{
   var _loc2_ = Math.sqrt(dx * dx + dy * dy);
   var _loc4_ = p2.vx - p1.vx;
   var _loc3_ = p2.vy - p1.vy;
   var _loc1_ = 0.7 * Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   var _loc8_ = _loc1_ * (dx / _loc2_);
   var _loc7_ = _loc1_ * (dy / _loc2_);
   p2.vx += _loc8_;
   p2.vy += _loc7_;
   p1.vx -= _loc8_;
   p1.vy -= _loc7_;
}
function readyPuck()
{
   this.startx = this._parent._xmouse;
   this.starty = this._parent._ymouse;
   var _loc2_ = board.arrow;
   _loc2_._x = this._x;
   _loc2_._y = this._y;
   _loc2_._visible = true;
   _loc2_.onEnterFrame = sizeArrow;
   delete board._parent.onEnterFrame;
   board.glow.onEnterFrame = fadeOut;
}
function sizeArrow()
{
   var _loc4_ = board._xmouse - this._x;
   var _loc3_ = board._ymouse - this._y;
   var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc2_ < 20)
   {
      _loc2_ = 20;
   }
   else if(_loc2_ > 180)
   {
      _loc2_ = 180;
   }
   this.body._yscale = _loc2_;
   this.head._y = -_loc2_;
   var _loc5_ = Math.atan2(_loc4_, -_loc3_);
   this._rotation = DEG_PER_RAD * _loc5_;
}
function firePuck()
{
   var _loc3_ = this._parent._xmouse;
   var _loc4_ = this._parent._ymouse;
   board.arrow._visible = false;
   delete board.arrow.onEnterFrame;
   if(_loc3_ == this.startx && _loc4_ == this.starty)
   {
      doHuman();
      return;
   }
   this.onPress = this.onRelease = this.onReleaseOutside = null;
   var _loc2_ = _loc3_ - this.startx;
   if(Math.abs(_loc2_) > board._width)
   {
      _loc2_ *= board._width / Math.abs(_loc2_);
   }
   this.vx = 0.5 * _loc2_;
   _loc2_ = _loc4_ - this.starty;
   if(Math.abs(_loc2_) > stageHeight)
   {
      _loc2_ *= stageHeight / Math.abs(_loc2_);
   }
   this.vy = 0.5 * _loc2_;
   this.startx -= this._x;
   this.starty -= this._y;
   _loc3_ -= this._x + this.startx;
   _loc4_ -= this._y + this.starty;
   var _loc6_ = _loc3_ * this.startx + _loc4_ * this.starty;
   var _loc5_ = Math.sqrt(this.startx * this.startx + this.starty * this.starty);
   var _loc8_ = _loc5_ * Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
   _loc6_ /= _loc8_;
   var _loc7_ = Math.acos(_loc6_);
   this.dtheta = _loc7_ * DEG_PER_RAD;
   if(_loc3_ * this.starty > _loc4_ * this.startx)
   {
      this.dtheta *= -1;
   }
   this.dtheta *= _loc5_ / (10 * RADIUS);
   startTrack();
   this.onEnterFrame = doPuck;
}
function startTrack()
{
   this.onEnterFrame = trackPuck;
}
function panToPuck()
{
   var _loc2_ = MID_Y - (board._y + curPuck._y);
   if(_loc2_ > MAX_Y)
   {
      _loc2_ = MAX_Y;
   }
   else if(_loc2_ + SIZE < stageHeight)
   {
      _loc2_ = stageHeight - SIZE;
   }
   var _loc3_ = _loc2_ - this._y;
   if(Math.abs(_loc3_) < 1)
   {
      this._y = _loc2_;
      if(curPuck == pucks[0])
      {
         doHuman();
      }
      else
      {
         doWait();
      }
   }
   else
   {
      this._y += _loc3_ / 4;
   }
}
function trackPuck()
{
   var _loc2_ = MID_Y - (board._y + curPuck._y);
   if(_loc2_ > 0)
   {
      _loc2_ = 0;
   }
   else if(_loc2_ + this._height < stageHeight)
   {
      _loc2_ = stageHeight - this._height;
   }
   this._y += (_loc2_ - this._y) / 4;
   if(curPuck.vx == 0 && curPuck.vy == 0)
   {
      doNextTurn();
   }
}
function doPuck()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vx *= DAMP;
   if(Math.abs(this.vx) < V_MIN)
   {
      this.vx = 0;
   }
   this.vy *= DAMP;
   if(Math.abs(this.vy) < V_MIN)
   {
      this.vy = 0;
   }
   checkPucks(this);
   if(this._x - LEFT < RADIUS)
   {
      this._x = LEFT + RADIUS;
      this.vx *= -1;
   }
   else if(RIGHT - this._x < RADIUS)
   {
      this._x = RIGHT - RADIUS;
      this.vx *= -1;
   }
   if(this._y - UP < RADIUS)
   {
      this._y = UP + RADIUS;
      this.vy *= -1;
   }
   else if(DOWN - this._y < RADIUS)
   {
      this._y = DOWN - RADIUS;
      this.vy *= -1;
   }
   this._rotation += this.dtheta;
   this.dtheta *= DAMP;
   if(Math.abs(this.dtheta) < 0.2)
   {
      this.dtheta = 0;
   }
}
function throb()
{
   this.t += 0.2;
   this._x = curPuck._x;
   this._y = curPuck._y;
   this._alpha = 50 + 50 * Math.cos(this.t);
}
function fadeOut()
{
   this._alpha -= 9;
   if(this._alpha <= 0)
   {
      this._visible = false;
      this._alpha = 100;
      delete this.onEnterFrame;
   }
}
function doScores()
{
   order = new Array(NUM_PLAYERS);
   var _loc6_ = undefined;
   var _loc5_ = undefined;
   var _loc7_ = board.goal;
   var _loc3_ = undefined;
   var _loc4_ = undefined;
   var _loc1_ = undefined;
   for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      _loc3_ = pucks[_loc2_];
      _loc6_ = _loc7_._x - _loc3_._x;
      _loc5_ = _loc7_._y - _loc3_._y;
      _loc3_.score = _loc4_ = _loc6_ * _loc6_ + _loc5_ * _loc5_;
      for(_loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         if(_loc4_ < order[_loc1_].score)
         {
            break;
         }
      }
      order.splice(_loc1_, 0, _loc3_);
   }
   for(_loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      if(order[_loc2_]._visible == true)
      {
         RealityTV.updateScore(order[_loc2_].skill, places[_loc2_]);
      }
   }
}
function doGameEnd(winner)
{
   delete this.onEnterFrame;
   for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      delete pucks[_loc2_].onEnterFrame;
   }
   RealityTV.miniGameOver(winner);
}
function loadMyChars()
{
   var list = new Array(NUM_PLAYERS);
   var loader = new MovieClipLoader();
   var count = NUM_PLAYERS;
   for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
   {
      list[_loc2_] = pucks[_loc2_].pchar;
      loader.loadClip("char.swf", list[_loc2_]);
   }
   this.createEmptyMovieClip("loadCheck", 1);
   loadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < NUM_PLAYERS; _loc2_++)
      {
         if(list[_loc2_].loadingFinished != true)
         {
         }
         else
         {
            count--;
            list[_loc2_] = null;
            if(count <= 0)
            {
               this.removeMovieClip();
               delete loader;
               initChars();
               return;
            }
         }
      }
   };
}
function initChars()
{
   var _loc4_ = pucks[0].pchar;
   _loc4_.createBackPlayer();
   _loc4_.avatar.nextFrame();
   char = _loc4_;
   delete _loc4_.onEnterFrame;
   for(var _loc3_ = 1; _loc3_ < NUM_PLAYERS; _loc3_++)
   {
      _loc4_ = pucks[_loc3_].pchar;
      _loc4_.avatar.setLook(_global.RealityTV.getlook(pucks[_loc3_].skill).split(","));
      _loc4_.avatar.nextFrame();
   }
   _root.nextFrame();
}
function hideParts(a)
{
   var _loc4_ = a.hair._visible;
   var _loc1_ = undefined;
   for(var _loc3_ in a)
   {
      _loc1_ = a[_loc3_];
      if(_loc1_ instanceof MovieClip)
      {
         _loc1_._visible = false;
      }
   }
   a.head._visible = true;
   a.hair._visible = _loc4_;
   a.head.eyes.pupils.gotoAndStop(2);
}
function bitmapChar(p)
{
   hideParts(p.pchar.avatar);
   var _loc4_ = new flash.geom.Matrix(1, 0, 0, 1, 50, 118);
   var _loc3_ = new flash.display.BitmapData(80, 80, true, 16777215);
   _loc3_.draw(p.pchar, _loc4_);
   var _loc1_ = p.createEmptyMovieClip("bit", 1);
   _loc1_.attachBitmap(_loc3_, 1, "auto", true);
   _loc1_._x = -_loc1_._width / 2;
   _loc1_._y = -_loc1_._height / 2;
   _loc1_._alpha = 60;
   if(p.pchar != char)
   {
      p.pchar.unloadMovie();
   }
   else
   {
      char._visible = false;
   }
}
function initInterface()
{
   function interfaceLoaded()
   {
      holder_mc.attachMovie("interfaceClip", "interfaceClip", owner.popunderDepth);
      _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
      thisVar.gPlayers = _global.RealityTV.getPlayers();
      NUM_PLAYERS = gPlayers.length;
      owner.loadSceneChars(NUM_PLAYERS - 1);
      makePucks();
      loadMyChars();
   }
   var _loc5_ = new Object();
   var holder_mc = _root.createEmptyMovieClip("holder", _root.popunderDepth);
   var _loc4_ = new MovieClipLoader();
   var owner = _root;
   var thisVar = this;
   _loc5_.onLoadInit = interfaceLoaded;
   _loc4_.loadClip("scenes/islandReality/immunityInterface.swf", holder_mc);
   _loc4_.addListener(_loc5_);
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
var roomName = "Shuffleboard Game";
var roomNo = 254;
var SIZE = 1984;
var MAX_Y = -20;
var MAX_ROUNDS = 3;
var DEG_PER_RAD = 57.29577951308232;
var NUM_PLAYERS = 8;
var RADIUS = 36;
var MID_X = stageWidth / 2;
var MID_Y = stageHeight / 2;
var V_MIN = 0.4;
var LEFT = 0;
var RIGHT = board._width;
var UP = 0;
var DOWN = board._height;
var DAMP = 0.94;
var places = ["1st", "2nd", "3rd", "4th", "5th", "6th", "7th", "8th"];
var order;
var curRound = 0;
var gPlayers;
var pGlow;
var aGlow;
var pCount = 0;
var curPuck;
var pid = 0;
var char;
var pucks;
initInterface();
_root.navBar._visible = false;
delete _root.setPosition;
