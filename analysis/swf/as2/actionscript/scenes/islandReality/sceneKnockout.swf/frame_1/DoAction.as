function interfaceLoaded()
{
   holder_mc.attachMovie("interfaceClip","interfaceClip",holder_mc.getNextHighestDepth());
   _global.RealityTV.setInterfaceClip(holder_mc.interfaceClip);
   thisVar.playerArray = _global.RealityTV.getPlayers();
   thisVar.numChars = thisVar.playerArray.length - 1;
   owner.loadSceneChars(thisVar.numChars);
   thisVar.initGame();
}
function initGame()
{
   _global.scoreArray = new Array(_global.RealityTV.allPlayers.length);
   var _loc3_ = 0;
   while(_loc3_ < _global.RealityTV.allPlayers.length)
   {
      this["plate" + (_loc3_ + 1)]._visible = false;
      this["face" + (_loc3_ + 1)]._visible = false;
      if(_global.RealityTV.allPlayers[_loc3_].prejudice != 9)
      {
         this["plate" + (_loc3_ + 1)]._visible = true;
         this["face" + (_loc3_ + 1)]._visible = true;
         this["plate" + (_loc3_ + 1)]._alpha = 0;
         _global.scoreArray[_loc3_] = Number(22);
         updateScore(_loc3_);
      }
      _loc3_ = _loc3_ + 1;
   }
   currentPlayer = 0;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.isPlayer = false;
   gPlayers = _global.RealityTV.getPlayers();
   i = 0;
   while(i <= gPlayers.length)
   {
      npc = this["char" + i];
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
function placeFaces()
{
   bitmapChar(char,face1.face);
   plate1._alpha = 100;
   var i = 1;
   while(i < playerArray.length)
   {
      eval("plate" + (playerArray[i].skillLevel + 1))._alpha = 100;
      bitmapChar(eval("char" + i),eval("face" + (playerArray[i].skillLevel + 1)).face);
      i++;
   }
}
function startGame()
{
   placeFaces();
   this.createEmptyMovieClip("enter1",this.getNextHighestDepth());
   enter1.onEnterFrame = enterFrame;
   onMouseUp = mouseUp;
   onMouseMove = mouseMove;
   _global.RealityTV.showPlayerTurn(0);
   showRound();
   bgHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   sling.slingHit.onRollOver = function()
   {
      _root.useArrow();
   };
   sling.slingHit.onMouseDown = mouseDown;
}
function showRound()
{
   function wait()
   {
      if(++this.t >= 60)
      {
         this.removeMovieClip();
      }
   }
   i = round;
   trace("SHOW ROUND : " + i + " / " + MAX_ROUNDS);
   var _loc2_ = this.attachMovie("Round","r",this.getNextHighestDepth());
   _loc2_._x = (stageWidth - _loc2_._width) / 2;
   _loc2_._y = (stageHeight - _loc2_._height) / 2;
   if(i > MAX_ROUNDS)
   {
      if(i > MAX_ROUNDS + 1)
      {
         return undefined;
      }
      _loc2_.fld.text = "TIE BREAKER";
   }
   else
   {
      _loc2_.fld.text = "ROUND " + i;
   }
   _loc2_.t = 0;
   _loc2_.onEnterFrame = wait;
}
function enterFrame()
{
   var _loc1_;
   if(currentPlayer == 0)
   {
      _loc1_ = _xmouse;
   }
   else if(Math.floor(sling._x) == Math.floor(target) && npcFired == false)
   {
      fireAtTarget();
   }
   else
   {
      _loc1_ = Math.floor(target);
   }
   sling._x += (_loc1_ - Math.floor(sling._x)) / slingSpeed;
}
function fireAtTarget()
{
   npcFired = true;
   if(hitHigh)
   {
      var time = 22 + Math.random() * 8;
   }
   else
   {
      var time = 13 + Math.random() * 12;
   }
   var _loc2_ = this.createEmptyMovieClip("clip",10123);
   NPCmouseDown();
   _loc2_.onEnterFrame = function()
   {
      time--;
      if(time < 0)
      {
         this._parent.mouseUp();
         this.onEnterFrame = null;
         this.removeMovieClip();
         this._parent.npcFired = true;
      }
   };
}
function gameOver()
{
   var _loc5_ = new Array();
   var _loc8_ = _global.RealityTV.getPlayers().length;
   var _loc3_ = 0;
   var _loc4_;
   var _loc7_;
   while(_loc3_ < _loc8_)
   {
      _loc4_ = _global.RealityTV.getPlayers()[_loc3_].skillLevel;
      _loc7_ = String(_global.scoreArray[_loc3_]);
      trace("score : " + _loc4_ + " : " + _loc7_);
      if(_loc7_ != "undefined" && _loc7_ != "NaN")
      {
         if(_loc7_.length < 2)
         {
            _loc7_ = "0" + _loc7_;
         }
         _loc5_.push({player:_loc4_,score:String(_loc7_)});
      }
      _loc3_ = _loc3_ + 1;
   }
   _loc5_.sortOn("score",Array.DESCENDING);
   var _loc9_;
   if(_loc5_[0].score != _loc5_[1].score || _loc5_[0].score == "00")
   {
      winner = _loc5_[0].player;
      enter1.onEnterFrame = null;
      _loc9_ = function()
      {
         _global.RealityTV.miniGameOver(winner);
      };
      _global.setTimeout(mx.utils.Delegate.create(this,_loc9_),3000);
   }
   else
   {
      showRound();
   }
}
function mouseDown()
{
   if(sling.slingHit.hitTest(_root._xmouse + _root._x,_root._ymouse + _root._y,true))
   {
      if(sling._currentframe == 1)
      {
         slingTarget = _root._ymouse;
         charge = true;
         mouseDownVar = true;
      }
   }
}
function NPCmouseDown()
{
   if(sling._currentframe == 1)
   {
      sling.play();
      charge = true;
   }
}
function mouseMove()
{
   var _loc2_;
   if(currentPlayer == 0)
   {
      if(mouseDownVar)
      {
         if(charge)
         {
            _loc2_ = _root._ymouse - slingTarget;
            if(_loc2_ > 0)
            {
               sling.gotoAndStop(_loc2_);
            }
         }
      }
   }
}
function mouseUp()
{
   mouseDownVar = false;
   var _loc13_;
   var _loc12_;
   if(charge)
   {
      charge = false;
      _loc13_ = sling._currentframe;
      if(_loc13_ > 36)
      {
         _loc13_ /= 1.5;
      }
      sling.gotoAndStop(1);
      if(_loc13_ < 9)
      {
         return undefined;
      }
      _loc12_ = attachMovie("Stone","stone" + stoneNum,4000 + stoneNum,{_x:sling._x,_y:sling._y});
      _loc12_.speed = - _loc13_;
      _loc12_.scaleSpeed = _loc12_.speed / 15;
      _loc12_.rotationSpeed = (Math.random() <= 0.5 ? 1 : -1) * Math.random() * 4;
      _loc12_.onEnterFrame = function()
      {
         this._y += this.speed;
         this._xscale += this.scaleSpeed;
         this._yscale += this.scaleSpeed;
         this._rotation += this.rotationSpeed;
         this.speed += gravity;
         var _loc12_;
         if(this.speed > 5)
         {
            switchTurns();
            if(this._y > maxY)
            {
               _loc12_ = this.getDepth();
               attachMovie("_splash","splash" + _loc12_,4000 + _loc12_,{_x:this._x,_y:this._y,_xscale:this._xscale,_yscale:this._yscale});
            }
            removeMovieClip(this);
         }
         var _loc5_;
         var _loc4_;
         var _loc7_;
         var _loc6_;
         var _loc10_;
         var _loc8_;
         var _loc9_;
         if(this.speed > -2)
         {
            _loc5_ = 1;
            while(_loc5_ <= 8)
            {
               _loc4_ = this._parent["plate" + _loc5_];
               if(_loc4_._visible && _loc4_.hitTest(this._x + _root._x,this._y + _root._y,true))
               {
                  for(var _loc11_ in _loc4_)
                  {
                     if(typeof _loc4_[_loc11_] == "movieclip")
                     {
                        _loc7_ = _loc4_[_loc11_]._x + _loc4_._x - this._x;
                        _loc6_ = _loc4_[_loc11_]._y + _loc4_._y - this._y;
                        _loc10_ = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
                        if(_loc10_ < 30)
                        {
                           _loc8_ = - _loc4_[_loc11_]._x;
                           if(_loc8_ < 0)
                           {
                              _loc4_[_loc11_].RotationSpeed = random(30);
                           }
                           else
                           {
                              _loc4_[_loc11_].RotationSpeed = - random(30);
                           }
                           _loc4_[_loc11_].VelocityY = -5;
                           _loc4_[_loc11_].VelocityX = _loc8_ / 10;
                           _loc4_[_loc11_].moved = true;
                           _loc9_ = _global.scoreArray[_loc5_ - 1];
                           _global.scoreArray[_loc5_ - 1] = _loc9_ - 1;
                        }
                     }
                  }
                  this._parent.updateScore(_loc5_ - 1);
                  _loc4_.onEnterFrame = plateSmashed;
                  removeMovieClip(this);
                  switchTurns();
               }
               _loc5_ = _loc5_ + 1;
            }
         }
      };
      stoneNum++;
   }
}
function switchTurns()
{
   currentPlayer++;
   if(currentPlayer == playerArray.length)
   {
      round++;
      if(round > MAX_ROUNDS)
      {
         gameOver();
      }
      else
      {
         showRound();
      }
      currentPlayer = 0;
   }
   if(currentPlayer == 0)
   {
      sling.slingHit.onMouseDown = mouseDown;
      onMouseUp = mouseUp;
      _root.takeClick._visible = false;
   }
   else
   {
      _root.takeClick._visible = true;
      npcFired = false;
      npcTurn();
      onMouseDown = null;
      onMouseUp = null;
   }
   _global.RealityTV.showPlayerTurn(playerArray[currentPlayer].skillLevel);
}
function npcTurn()
{
   var _loc4_ = new Array();
   var _loc5_ = playerArray.length;
   var _loc3_ = 0;
   while(_loc3_ < _loc5_)
   {
      if(playerArray[_loc3_].skillLevel != currentPlayer)
      {
         _loc4_.push(playerArray[_loc3_].skillLevel + 1);
      }
      _loc3_ = _loc3_ + 1;
   }
   var _loc7_ = Math.floor(Math.random() * _loc4_.length);
   var _loc6_ = _loc4_[_loc7_];
   _root.trc(_loc6_ + " " + _loc7_ + " " + _loc4_.length);
   if(this["plate" + _loc6_]._y < 200)
   {
      hitHigh = true;
   }
   else
   {
      hitHigh = false;
   }
   _root.trc(hitHigh + " " + this["plate" + _loc6_]);
   if(this["plate" + _loc6_]._x == target)
   {
      target += 2;
   }
   else
   {
      target = this["plate" + _loc6_]._x;
   }
}
function updateScore(plate)
{
   var _loc3_;
   if(isPlayer(plate))
   {
      _loc3_ = "%" + String(Math.floor(_global.scoreArray[plate] / 22 * 100));
      _global.RealityTV.updateScore(plate,_loc3_);
   }
}
function isPlayer(plate)
{
   var _loc2_ = false;
   var _loc1_ = 0;
   while(_loc1_ < playerArray.length)
   {
      if(plate == playerArray[_loc1_].skillLevel)
      {
         _loc2_ = true;
      }
      _loc1_ = _loc1_ + 1;
   }
   return _loc2_;
}
function plateSmashed()
{
   for(mc in this)
   {
      if(typeof this[mc] == "movieclip" && this[mc].moved)
      {
         this[mc]._y += this[mc].VelocityY * secsPerStep;
         this[mc]._x -= this[mc].VelocityX * secsPerStep;
         this[mc].VelocityY += Acceleration * secsPerStep;
         this[mc]._rotation += this[mc].RotationSpeed;
         if(this[mc]._y > 600)
         {
            this[mc].removeMovieClip();
            this[mc] = null;
         }
      }
   }
}
function bitmapChar(source, target)
{
   hideParts(source.avatar);
   var _loc2_ = new flash.geom.Matrix(1,0,0,1,50,118);
   _loc2_.translate(100,128);
   _loc2_.scale(0.3,0.3);
   var _loc3_ = new flash.display.BitmapData(80,80,true,16777215);
   _loc3_.draw(source.avatar,_loc2_);
   var _loc1_ = target.createEmptyMovieClip("bit",1);
   _loc1_.attachBitmap(_loc3_,1,"auto",true);
   _loc1_._x = (- _loc1_._width) / 2;
   _loc1_._y = (- _loc1_._height) / 2;
}
function hideParts(a)
{
   var _loc4_ = a.hair._visible;
   var _loc1_;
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
so = SharedObject.getLocal("Char","/");
_data = new Object();
_data = this.so.data.userData.realityTV;
_data.voting = false;
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
this.scene = this;
roomName = "Knockout Game";
roomNo = 260;
var slingSpeed = 5;
var maxY = 205;
var slingY = 322;
var stoneNum = 1;
var stones = new Array();
var targetNum = 1;
var targetAttachTime = 40;
var t = 0;
var collectedFlavors = new Array();
var maxFlavors = 7;
var score = 0;
var timer = getTimer();
var timeLimit = 60;
var charge = false;
var gravity = 1.5;
var winner;
var currentPlayer;
var secsPerStep = 0.95;
var Acceleration = 1.5;
var playerArray = new Array();
var mcListener = new Object();
var holder_mc = _root.createEmptyMovieClip("holder",_root.popunderDepth);
var mcLoader = new MovieClipLoader();
var loadingChars = new Array();
var loadedChars = 0;
var owner = _root;
var thisVar = this;
var numChars = 0;
var target = 9;
var turns = 3;
_global.scoreArray = new Array();
var npcFired = false;
var round = 1;
var mouseDownVar = false;
var hitHigh;
var slingTarget;
var slingPull;
var MAX_ROUNDS = 3;
delete _root.pan;
delete _root.setPosition;
mcLoader.loadClip("scenes/islandReality/immunityInterface.swf",holder_mc);
mcLoader.addListener(mcListener);
_root.navBar._visible = false;
sling.swapDepths(10000);
mcListener.onLoadInit = function()
{
   thisVar.interfaceLoaded();
};
