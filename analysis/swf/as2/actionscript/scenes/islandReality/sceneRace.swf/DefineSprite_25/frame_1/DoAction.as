function init()
{
   objs = new Array();
   totDist = 0;
   objDist = 80 + 20 * Math.random();
   slopeDist = 100;
   delete _root.camera.onEnterFrame;
   mkClouds();
   hill._rotation = DEG_PER_RAD * theta;
   slope = (- Math.sin(theta)) / Math.cos(theta);
   var _loc2_ = 0;
   while(_loc2_ < NUM_PLAYERS)
   {
      chars[_loc2_]._y = (chars[_loc2_]._x - hill._x) * slope + hill._y;
      _loc2_ = _loc2_ + 1;
   }
}
function startGame()
{
   hill.onEnterFrame = doHill;
   this.onEnterFrame = doUpdate;
   startChars();
   this.onMouseDown = doClick;
   this.onMouseUp = function()
   {
      unduck(char);
   };
   c1.onEnterFrame = doCloud;
   c2.onEnterFrame = doCloud;
   orderID = setInterval(this,"reorder",100);
   _root.pointer.gotoAndStop("target");
}
function doClick()
{
   if(char.jumping == true || char.hurting == true)
   {
      return undefined;
   }
   if(_ymouse - char._y > slope * (_xmouse - char._x))
   {
      speed = 0;
      charDuck(char);
   }
   else
   {
      charJump(char);
   }
}
function charJump(p)
{
   p.avatar.gotoAndPlay("treadJump");
   p.jumping = true;
   p.ducking = false;
   p.vy = -26;
}
function charDuck(p)
{
   p.avatar.gotoAndPlay("duck");
   p.ducking = true;
   p.speed = 0;
}
function unduck(p)
{
   if(p.hurting == true || p.jumping == true)
   {
      return undefined;
   }
   p.avatar.gotoAndPlay("run");
   p.ducking = false;
}
function startChars()
{
   var _loc2_;
   char.onEnterFrame = doMove;
   char._xscale = - char.charScale;
   char.avatar.gotoAndPlay("run");
   char.skill = 0;
   RealityTV.updateScore(0,places[0]);
   delete char.jump;
   var _loc3_ = 1;
   while(_loc3_ < NUM_PLAYERS)
   {
      _loc2_ = chars[_loc3_];
      _loc2_.onEnterFrame = doMove;
      _loc2_._xscale = - _loc2_.charScale;
      _loc2_.speed = 10;
      RealityTV.updateScore(_loc2_.skill,places[_loc3_]);
      _loc2_.avatar.gotoAndPlay("run");
      _loc2_.ai_id = setInterval(this,"doAI",200,_loc2_);
      delete _loc2_.jump;
      _loc3_ = _loc3_ + 1;
   }
}
function makeObj()
{
   var _loc2_;
   if(totDist + stageWidth >= MAX_D && f1.onEnterFrame == null)
   {
      f1._x = f2._x = stageWidth + (MAX_D - totDist);
      f1.onEnterFrame = moveFinish;
      return undefined;
   }
   if(Math.random() < 0.5)
   {
      _loc2_ = this.attachMovie("Boulder","r" + numObjs,numObjs++);
      _loc2_.speed = -4;
      _loc2_.onEnterFrame = doRoll;
   }
   else
   {
      _loc2_ = this.attachMovie("Boulder","r" + numObjs,numObjs++);
      _loc2_.vy = -20;
      _loc2_.speed = -8;
      _loc2_.onEnterFrame = doBounce;
   }
   _loc2_._x = 700 + 200 * Math.random();
   _loc2_._y = hill._y + (_loc2_._x - hill._x) * slope - _loc2_._width / 2;
   objs[objs.length] = _loc2_;
}
function moveFinish()
{
   f1._x = f2._x -= speed;
   f1._y = f2._y = hill._y + (this._x - hill._x) * slope + 50;
}
function doUpdate()
{
   var _loc3_ = 0.4 * MAX_SPEED + 0.6 * ((MAX_THETA - theta) / (MAX_THETA - MIN_THETA));
   var _loc1_;
   var _loc2_ = 1;
   while(_loc2_ < NUM_PLAYERS)
   {
      _loc1_ = chars[_loc2_];
      if(_loc1_.hurting == false && _loc1_.ducking == false)
      {
         _loc1_.speed += 0.5;
         if(_loc1_.speed > (0.6 + _loc1_.skill / 24) * _loc3_)
         {
            _loc1_.speed = (0.6 + _loc1_.skill / 24) * _loc3_;
         }
      }
      _loc1_._x += _loc1_.speed - speed;
      _loc2_ = _loc2_ + 1;
   }
   var _loc4_;
   if(char.hurting == false && char.ducking == false)
   {
      _loc4_ = _xmouse - char._x;
      if(_loc4_ > 50)
      {
         char.speed += 1.5;
      }
      else if(_loc4_ < -50)
      {
         char.speed -= 1.5;
      }
      char.speed *= 0.9;
      char._x += char.speed;
      if(char._x > 560)
      {
         char._x = 560;
      }
      speed = MIN_SPEED + char._x / 640 * (_loc3_ - MIN_SPEED);
   }
   totDist += speed;
   if(totDist >= objDist)
   {
      objDist = totDist + 400 + 300 * Math.random();
      makeObj();
   }
   else
   {
      delObj();
   }
}
function doMove()
{
   if(this.hurting == false)
   {
      testHits(this);
      if(this.ducking == true && this != char)
      {
         if(this.evade._x == undefined || this.evade._x + ROCK_SIZE < this._x)
         {
            unduck(this);
            this.evade = null;
         }
      }
   }
   else
   {
      doHurt(this);
   }
   var _loc2_;
   if(this.jumping == false)
   {
      this._y = hill._y + slope * (this._x - hill._x);
   }
   else
   {
      this._y += this.vy;
      this.vy += gravity;
      _loc2_ = hill._y + slope * (this._x - hill._x);
      if(this._y >= _loc2_)
      {
         this.jumping = false;
         this.vy = 0;
         if(this.hurting == false)
         {
            this.avatar.gotoAndPlay("run");
         }
         else
         {
            this.avatar.gotoAndPlay("dizzy");
         }
      }
   }
}
function testHits(p)
{
   var _loc2_ = objs.length;
   var _loc1_ = 0;
   while(objs[_loc1_]._x + ROCK_SIZE < p._x)
   {
      if((_loc1_ = _loc1_ + 1) >= _loc2_)
      {
         return undefined;
      }
   }
   if(p.hit.hitTest(objs[_loc1_].hit) == true)
   {
      doHit(p);
   }
}
function doHit(p)
{
   p.hurting = true;
   p.ducking = false;
   p.t = 0;
   if(p.jumping == true)
   {
      p.avatar.gotoAndPlay("hurt");
      _root.showSound("whack",p._x,p._y - 50,3);
   }
   else
   {
      p.avatar.gotoAndPlay("dizzy");
      _root.showSound("crunch",p._x,p._y,3);
   }
   if(p != char)
   {
      p.speed = 0;
   }
   else
   {
      speed = 0;
   }
}
function doHurt(p)
{
   if(p.jumping == false && ++p.t >= 60)
   {
      p.avatar.gotoAndPlay("run");
      p.hurting = false;
   }
}
function doAI(p)
{
   if(p.jumping == true || p.hurting == true)
   {
      return undefined;
   }
   if(p._x < - p._width || p._x > stageWidth + p._width)
   {
      return undefined;
   }
   var _loc3_ = objs.length;
   var _loc2_ = 0;
   while(objs[_loc2_]._x <= p._x)
   {
      if((_loc2_ = _loc2_ + 1) >= _loc3_)
      {
         return undefined;
      }
   }
   var _loc4_ = objs[_loc2_];
   if(_loc4_.onEnterFrame == doRoll)
   {
      if(_loc4_._x - p._x < 20 * (p.speed - _loc4_.speed))
      {
         charJump(p);
      }
   }
   else if(p.ducking == false)
   {
      if(_loc4_._x - p._x < 5 * (p.speed - _loc4_.speed))
      {
         p.evade = _loc4_;
         charDuck(p);
      }
   }
}
function doHill()
{
   var _loc2_;
   if(totDist >= slopeDist)
   {
      slopeDist = totDist + 300 + 200 * Math.random();
      omega += 0.0004 - 0.0008 * Math.random();
      _loc2_ = Math.abs(omega);
      if(_loc2_ > MAX_ROTATE)
      {
         omega = MAX_ROTATE * (omega / _loc2_);
      }
      else if(_loc2_ < MIN_ROTATE)
      {
         omega = MIN_ROTATE * (omega / _loc2_);
      }
   }
   theta += omega * speed / MAX_SPEED;
   if(theta >= MAX_THETA)
   {
      omega = - MIN_ROTATE;
      theta = MAX_THETA;
   }
   else if(theta <= MIN_THETA)
   {
      omega = MIN_ROTATE;
      theta = MIN_THETA;
   }
   this._rotation = DEG_PER_RAD * theta;
   cosx = Math.cos(theta);
   slope = (- Math.sin(theta)) / cosx;
   this.h1._x -= speed / cosx;
   this.h2._x -= speed / cosx;
   if(this.h1._x <= -1.5 * this.h1._width)
   {
      this.h1._x = this.h2._x + this.h2._width - 4;
   }
   else if(this.h2._x <= -1.5 * this.h2._width)
   {
      this.h2._x = this.h1._x + this.h1._width - 4;
   }
}
function doBounce()
{
   this._x += (this.speed - speed) * cosx;
   var _loc2_ = hill._y + (this._x - hill._x) * slope;
   this._y += this.vy;
   this.vy += gravity;
   this._rotation -= DEG_PER_RAD * this.speed / ROCK_SIZE;
   if(this._y + ROCK_SIZE < _loc2_)
   {
      return undefined;
   }
   this._y = _loc2_ - ROCK_SIZE;
   this.vy = -20;
}
function doRoll()
{
   this._x += (this.speed - speed) * cosx;
   this._y = hill._y + (this._x - hill._x) * slope - ROCK_SIZE;
   this._rotation -= DEG_PER_RAD * this.speed / ROCK_SIZE;
}
function doGameEnd(winner)
{
   clearInterval(orderID);
   hill.onEnterFrame = f1.onEnterFrame = c1.onEnterFrame = c2.onEnterFrame = null;
   this.onMouseUp = this.onMouseDown = null;
   this.overTime = 0;
   this.winner = winner;
   this.onEnterFrame = gameOver;
}
function gameOver()
{
   var _loc3_ = order[0];
   if(_loc3_.jumping != true)
   {
      _loc3_.avatar.gotoAndPlay("proud");
      order[0] = null;
   }
   var _loc2_ = 1;
   while(_loc2_ < NUM_PLAYERS)
   {
      _loc3_ = order[_loc2_];
      if(_loc3_.jumping != true)
      {
         _loc3_.avatar.gotoAndPlay("cry");
         order[_loc2_] = null;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(++this.overTime >= 40)
   {
      RealityTV.miniGameOver(this.winner.skill);
      delete this.onEnterFrame;
   }
}
function initChars()
{
   chars = new Array(NUM_PLAYERS);
   order = new Array(NUM_PLAYERS);
   var _loc4_ = char;
   chars[0] = order[0] = _loc4_;
   _loc4_.createBackPlayer();
   _loc4_.avatar.nextFrame();
   delete _loc4_.onEnterFrame;
   var _loc5_ = 1;
   while(_loc5_ < NUM_PLAYERS)
   {
      _loc4_ = this["char" + _loc5_];
      chars[_loc5_] = order[_loc5_] = _loc4_;
      _loc4_.skill = gPlayers[_loc5_].skillLevel;
      _loc4_.avatar.setLook(_global.RealityTV.getlook(_loc4_.skill).split(","));
      _loc4_.avatar.nextFrame();
      _loc4_.interaction = "none";
      _loc4_.onPress = _loc4_.onRelease = _loc4_.onRollOver = _loc4_.onRollOut = null;
      delete _loc4_.onEnterFrame;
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
function reorder()
{
   var _loc4_ = order[0];
   var _loc3_;
   var _loc2_ = 1;
   while(_loc2_ < NUM_PLAYERS)
   {
      _loc3_ = order[_loc2_];
      if(_loc3_._x > _loc4_._x)
      {
         order[_loc2_ - 1] = _loc3_;
         order[_loc2_] = _loc4_;
         RealityTV.updateScore(_loc3_.skill,places[_loc2_ - 1]);
         _global.RealityTV.updateScore(_loc4_.skill,places[_loc2_]);
      }
      else
      {
         _loc4_ = _loc3_;
      }
      _loc2_ = _loc2_ + 1;
   }
   _loc4_ = order[0];
   if(totDist + _loc4_._x - stageWidth > MAX_D)
   {
      doGameEnd(_loc4_);
   }
}
function delObj()
{
   var _loc1_ = objs[0];
   if(_loc1_._x < -80)
   {
      objs.shift();
      _loc1_.removeMovieClip();
   }
}
function doCloud()
{
   this._x -= 1;
   if(this._x < - this._width)
   {
      this._x = stageWidth + this._width + 400 * Math.random();
      this._y = 0.7 * stageHeight * Math.random();
   }
}
function initInterface()
{
   function interfaceLoaded()
   {
      holder_mc.attachMovie("interfaceClip","interfaceClip",owner.popunderDepth);
      _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
      thisVar.gPlayers = _global.RealityTV.getPlayers();
      NUM_PLAYERS = gPlayers.length;
      owner.loadSceneChars(thisVar.NUM_PLAYERS - 1);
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
function mkClouds()
{
   var _loc1_ = myBG.attachMovie("Cloud1","c1",1);
   c1 = mkBitmap(_loc1_);
   _loc1_.removeMovieClip();
   _loc1_ = myBG.attachMovie("Cloud2","c2",2);
   c2 = mkBitmap(_loc1_);
   _loc1_.removeMovieClip();
   c1._x = 800 * Math.random();
   c1._y = 400 * Math.random();
   c2._x = 800 * Math.random();
   c2._y = 400 * Math.random();
}
function mkBitmap(mc)
{
   var _loc4_ = mc._parent.getNextHighestDepth();
   var _loc3_ = mc._parent.createEmptyMovieClip("bm" + _loc4_,_loc4_);
   var _loc2_ = new flash.display.BitmapData(mc._width,mc._height,true,16777215);
   _loc2_.draw(mc);
   _loc3_.attachBitmap(_loc2_,1);
   return _loc3_;
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "Mountain Race Game";
roomNo = 253;
hasItems = false;
var MAX_D = 8000;
var DEG_PER_RAD = -57.29577951308232;
var MIN_ROTATE = 0.001;
var MAX_ROTATE = 0.002;
var MIN_THETA = 0.39269908169872414;
var MAX_THETA = 0.7853981633974483;
var MIN_SPEED = 5;
var MAX_SPEED = 20;
var ROCK_SIZE = 42;
var NUM_PLAYERS = 8;
var places = ["1st","2nd","3rd","4th","5th","6th","7th","8th"];
var order;
var orderID;
var gPlayers;
var chars;
var goal = MAX_THETA;
var theta = MIN_THETA;
var omega = MIN_ROTATE;
var objs;
var numObjs = 0;
var speed = 10;
var slope = 0;
var cosx = 0;
var totDist;
var objDist;
var slopeDist;
var c1;
var c2;
initInterface();
_root.navBar._visible = false;
