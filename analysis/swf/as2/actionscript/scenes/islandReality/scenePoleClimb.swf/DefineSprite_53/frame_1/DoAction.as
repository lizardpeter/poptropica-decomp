function initInterface()
{
   gInterfaceLoader.loadClip("scenes/islandReality/immunityInterface.swf ",gInterfaceContainer);
   gInterfaceLoader.addListener(gInterfaceLoader);
   gInterfaceLoader.onLoadInit = mx.utils.Delegate.create(this,interfaceLoaded);
}
function interfaceLoaded()
{
   gInterfaceContainer.attachMovie("interfaceClip","interfaceClip",_root.popunderDepth);
   _global.RealityTV.setInterfaceClip(gInterfaceContainer.interfaceClip);
   _global.RealityTV.setPosition(false);
   gPlayers = _global.RealityTV.getPlayers();
   gTotalNPCs = gPlayers.length - 1;
   trace("gTotalNPCs: " + gTotalNPCs);
   var _loc4_;
   if(gTotalNPCs < 7)
   {
      _loc4_ = 1;
      while(_loc4_ < gMaxNPCs + 1)
      {
         if(_loc4_ > gTotalNPCs)
         {
            this["char" + _loc4_]._visible = false;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   _root.loadSceneChars(gTotalNPCs);
}
function startup()
{
   initInterface();
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
}
function init()
{
   trace("init()");
   gPoles.addPole(pole0);
   gPoles.addPole(pole1);
   gPoles.addPole(pole2);
   gPoles.addPole(pole3);
   gPlayerManager.addPoles(gPoles);
   gCoconuts = new Array();
}
function init2()
{
   trace("init2()");
   char.onEnterFrame = null;
   this.createEmptyMovieClip("panClip",this.getNextHighestDepth());
   panClip._y = char._y - 100;
   gPlayerManager.addPlayer(char,0,true,"Player",0);
   char.avatar.gotoAndPlay("climbstart");
   prepareNPCs(true);
   char._x = pole0._x;
   char._y -= 10;
   _root.navBar._visible = false;
}
function startGame()
{
   bg.onPress = mx.utils.Delegate.create(this,mousePressEvent);
   _global.setTimeout(mx.utils.Delegate.create(this,beginClimb),4800);
   showCountdown();
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   prepareNPCs();
   _root.nextFrame();
}
function mousePressEvent()
{
   if(!gGameDone)
   {
      if(bg._xmouse > char._x)
      {
         gPlayerManager.moveToPoleInDirection(char,1);
      }
      else
      {
         gPlayerManager.moveToPoleInDirection(char,-1);
      }
   }
}
function checkHits()
{
   var _loc7_;
   var _loc6_ = gPlayerManager.getClips();
   var _loc2_;
   var _loc3_;
   var _loc5_ = 0;
   var _loc4_ = 0;
   var _loc1_;
   while(_loc4_ < _loc6_.length)
   {
      _loc2_ = _loc6_[_loc4_];
      if(!gPlayerManager.getStunned(_loc2_))
      {
         _loc2_.avatar.play();
         _loc2_._y -= MOVE_RATE;
         _loc5_ = gCoconuts.length;
         _loc1_ = 0;
         while(_loc1_ < _loc5_)
         {
            _loc3_ = gCoconuts[_loc1_];
            if(CollisionDetection.checkForCollision(_loc2_,_loc3_))
            {
               charHit(_loc2_,_loc3_);
            }
            _loc1_ = _loc1_ + 1;
         }
      }
      _loc4_ = _loc4_ + 1;
   }
}
function updatePlace()
{
   var _loc2_ = gPlayerManager.getPlayerOrder();
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      _loc1_ = _loc1_ + 1;
   }
}
function charHit(clip, coconut)
{
   _root.showSound("whack",clip._x,clip._y - 50);
   gPlayerManager.stunPlayer(clip);
}
function enterFrameEvent()
{
   checkHits();
   gPlayerManager.checkForObstacles();
   panClip._y = char._y - 100;
}
function prepareNPCs(stopAnimation)
{
   var _loc3_;
   var _loc8_;
   var _loc6_ = ["Mo","Homer","Sammy","Johnny","James","Matt","Sassy"];
   var _loc4_ = 0;
   var _loc5_;
   while(_loc4_ < gTotalNPCs)
   {
      _loc3_ = this["char" + (_loc4_ + 1)];
      if(stopAnimation)
      {
         _loc3_.onEnterFrame = null;
         _loc3_.avatar.gotoAndPlay("climbstart");
      }
      else
      {
         _loc3_.skill = gPlayers[_loc4_ + 1].skillLevel;
         _loc5_ = _global.RealityTV.getlook(_loc3_.skill);
         _loc3_.avatar.setLook(_loc5_.split(","));
         _loc3_.avatar.nextFrame();
         _loc3_.interaction = "none";
         delete _loc3_.onRelease;
         delete _loc3_.onPress;
         delete _loc3_.onRollOver;
         if(utils.Utils.getRandomNumber(0,1,Math.round) == 0)
         {
            _loc3_._xscale = - _loc3_.charScale;
         }
         gPlayerManager.addPlayer(_loc3_,7 - _loc3_.skill,false,_loc6_[_loc4_],_loc4_ + 1);
      }
      _loc4_ = _loc4_ + 1;
   }
}
function beginCoconutDrop()
{
   gCoconutInt = _global.setInterval(mx.utils.Delegate.create(this,dropNextCoconut),COCONUT_DROP_RATE);
}
function dropNextCoconut()
{
   updatePlace();
   if(gCoconutTargetCounter == gClimbTargets.length)
   {
      utils.ArrayUtils.shuffleArray(gClimbTargets);
      gCoconutTargetCounter = 0;
   }
   dropCoconut(gClimbTargets[gCoconutTargetCounter]);
   gCoconutTargetCounter++;
}
function dropCoconut(pole)
{
   var _loc3_ = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("coconut","coconut" + _loc3_,_loc3_);
   var _loc4_ = gPlayerManager.getHighestPlayer();
   _loc2_._x = pole._x;
   _loc2_._y = _loc4_._y - 440;
   caurina.transitions.Tweener.addTween(_loc2_,{transition:COCONUT_TRANSITION,_y:_loc2_._y + COCONUT_END_Y,time:COCONUT_FALL_TIME,onComplete:mx.utils.Delegate.create(this,removeCoconut),onCompleteParams:[_loc2_,pole]});
   caurina.transitions.Tweener.addTween(_loc2_.nut,{transition:COCONUT_TRANSITION,_rotation:COCONUT_ROTATION,time:COCONUT_FALL_TIME});
   gCoconuts.push(_loc2_);
   gPoles.addObstacle(_loc2_,pole);
}
function removeCoconut(clip, pole)
{
   utils.ArrayUtils.removeElement(clip,gCoconuts);
   gPoles.removeObstacle(clip,pole);
   clip.removeMovieClip();
}
function beginClimb()
{
   _parent.scene.panChar = panClip;
   utils.ArrayUtils.shuffleArray(gClimbTargets);
   var _loc5_;
   var _loc4_ = 0;
   while(_loc4_ < gTotalNPCs)
   {
      _loc5_ = this["char" + (_loc4_ + 1)];
      gPlayerManager.moveToNearestPole(_loc5_,true);
      _loc4_ = _loc4_ + 1;
   }
   gCheckWinInt = _global.setInterval(mx.utils.Delegate.create(this,checkForWin),500);
   this.onEnterFrame = mx.utils.Delegate.create(this,enterFrameEvent);
   beginCoconutDrop();
   updatePlace();
}
function checkForWin()
{
   var _loc1_ = gPlayerManager.getHighestPlayer();
   if(Math.abs(_loc1_._y - pole0._y) < WIN_DISTANCE)
   {
      if(_loc1_ == char)
      {
         playerWins();
      }
      else
      {
         npcWins(_loc1_);
      }
   }
}
function playerWins()
{
   gGameDone = true;
   showResult("Player Wins!");
   clearInterval(gCheckWinInt);
   clearInterval(gCoconutInt);
   this.onEnterFrame = null;
   var _loc3_ = function()
   {
      _global.RealityTV.miniGameOver(0);
   };
   _global.setTimeout(mx.utils.Delegate.create(this,_loc3_),1000);
}
function npcWins(clip)
{
   _parent.scene.panChar = clip;
   var playerNum = clip.skill;
   gGameDone = true;
   showResult(gPlayerManager.getName(clip) + " Wins!");
   clearInterval(gCheckWinInt);
   clearInterval(gCoconutInt);
   this.onEnterFrame = null;
   var _loc5_ = function()
   {
      _global.RealityTV.miniGameOver(playerNum);
   };
   _global.setTimeout(mx.utils.Delegate.create(this,_loc5_),1000);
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
      utils.Utils.showBanner(_root,"GO!",1.2,true,true,80);
   };
   _global.setTimeout(mx.utils.Delegate.create(this,_loc4_),1200);
   _global.setTimeout(mx.utils.Delegate.create(this,_loc6_),2400);
   _global.setTimeout(mx.utils.Delegate.create(this,_loc5_),3600);
}
function showResult(name)
{
}
var baseGround = char._y;
var gravity = 1.5;
var leftLimit = - panBoundingBox._x;
var rightLimit = panBoundingBox._x + panBoundingBox._width;
var upLimit = 0;
var downLimit = panBoundingBox._height;
var roomName = "Pole Climb Game";
var roomNo = 252;
var hasItems = false;
var gTotalNPCs;
var gMaxNPCs = 7;
var gClimbTargets = new Array(pole0,pole1,pole2,pole3);
var gCoconutTargetCounter = 0;
var gTotalPoles = 4;
var gCoconutInt;
var gCoconuts;
var gPlayerManager = new PlayerManager(this);
var gPoles = new Poles(this);
var gCheckWinInt;
var WIN_DISTANCE = 100;
var COCONUT_END_Y = 3400;
var COCONUT_FALL_TIME = 12;
var COCONUT_TRANSITION = "linear";
var COCONUT_DROP_RATE = 1200;
var COCONUT_ROTATION = 800;
var MOVE_RATE = 3;
var gGameDone = false;
var gPlayers = new Array();
var gInterfaceLoader = new Object();
var gInterfaceContainer = _root.createEmptyMovieClip("holder",_root.popunderDepth);
var gInterfaceLoader = new MovieClipLoader();
startup();
