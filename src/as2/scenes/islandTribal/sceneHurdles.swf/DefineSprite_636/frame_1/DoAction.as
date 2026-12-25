function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadTribalChars(2);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
   char1.checkHits = false;
   char1.avatar.nextFrame();
   char2.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
   char2.checkHits = false;
   char2.avatar.nextFrame();
   sharedContent.loadPoptropolis();
}
function init()
{
   delete char.onEnterFrame;
   delete char1.onEnterFrame;
   delete char2.onEnterFrame;
   delete char1.onRollOver;
   delete char2.onRollOver;
   delete char1.onPress;
   delete char2.onPress;
   char1.Static = char2.Static = true;
   char1.interaction = char2.interaction = "none";
   poptropolis = sharedContent.poptropolis;
   this.onEnterFrame = waitSetup;
}
function waitSetup()
{
   if(char1.avatar.partsLoading > 0 || char2.avatar.partsLoading > 0)
   {
      return;
   }
   delete this.onEnterFrame;
   initRacers();
   initOpponents();
   raceTrack.init(MAX_TRACKS);
   initFinish();
   initFg();
   countClip._visible = false;
}
function initFinish()
{
   finishLine.swapDepths(FINISH_DEPTH);
   finishLine._visible = false;
   finishLine.dx = finishLine._x - (raceTrack._x + raceTrack.endTrackX);
   finishDist = finishLine.dist = raceTrack.getEndDist() + finishLine.dx;
   finishLine.xOffset = 0;
}
function initRacers()
{
   racers = new Array(3);
   char1._x = char._x - 2 * SPREAD;
   char2._x = char._x - SPREAD;
   char1._xscale = char2._xscale = char._xscale = -100;
   var _loc1_ = racers[0] = new Racer(char1, hurdle0, 200, true);
   _loc1_.xOffset = -2 * SPREAD;
   _loc1_ = racers[1] = new Racer(char2, hurdle1, 300, true);
   _loc1_.xOffset = -SPREAD;
   pRacer = racers[2] = new Racer(char, hurdle2, 400, false);
   pRacer.xOffset = 0;
}
function initOpponents()
{
   var _loc3_ = poptropolis.getOpponents();
   var _loc1_ = _loc3_.length;
   var _loc4_ = Math.floor(Math.random() * _loc1_);
   var _loc2_ = racers[0].oppObj = _loc3_[_loc4_];
   _loc2_.changeLook(char1);
   var _loc5_ = (_loc4_ + 1 + Math.floor(Math.random() * (_loc1_ - 1))) % _loc1_;
   racers[1].oppObj = _loc2_ = _loc3_[_loc5_];
   _loc2_.changeLook(char2);
}
function initFg()
{
   var _loc3_ = new flash.display.BitmapData(fgStart._width, fgStart._height, true, 0);
   _loc3_.draw(fgStart);
   var _loc2_ = this.createEmptyMovieClip("newStart", 500);
   _loc2_._x = fgStart._x;
   _loc2_._y = fgStart._y;
   _loc2_.attachBitmap(_loc3_, 1);
   _loc2_.xOffset = -_loc2_._width / 2;
   _loc2_.dist = fgStart._x - raceTrack._x - _loc2_.xOffset;
   _loc2_.swapDepths(fgStart);
   fgStart.removeMovieClip();
   _loc2_.swapDepths(500);
   _loc3_ = new flash.display.BitmapData(fgEnd._width, fgEnd._height, true, 0);
   _loc3_.draw(fgEnd);
   _loc2_ = this.createEmptyMovieClip("newEnd", 600);
   _loc2_._x = fgEnd._x;
   _loc2_._y = fgEnd._y;
   _loc2_.attachBitmap(_loc3_, 1);
   _loc2_.xOffset = -_loc2_._width / 2;
   _loc2_.dist = raceTrack.getEndDist() + _loc2_._x - (raceTrack._x + raceTrack.endTrackX) - _loc2_.xOffset;
   _loc2_.swapDepths(fgEnd);
   fgEnd.removeMovieClip();
   _loc2_.swapDepths(600);
}
function init2()
{
   delete camera.onEnterFrame;
   poptropolis.showInstructions("hurdles");
}
function doBgRoll()
{
   _root.pointer.gotoAndStop("target");
}
function startMatch(practice)
{
   delete bg.onPress;
   delete bg.onRelease;
   bg.onRollOver = doBgRoll;
   _root.pointer.gotoAndStop("target");
   if(practice == true)
   {
      this.isPractice = practice;
      char1._visible = char2._visible = false;
      racers.shift();
      racers.shift();
   }
   countClip.swapDepths(this.getNextHighestDepth());
   countClip._visible = true;
   timer = 0;
   this.onEnterFrame = waitStart;
}
function waitStart()
{
   if(++timer % 31 != 0)
   {
      return;
   }
   countClip.fldCount.text = 3 - Math.floor(timer / 31);
   if(timer == 93)
   {
      beginGame();
   }
}
function beginGame()
{
   countClip._visible = false;
   this.onMouseDown = doMouseDown;
   var _loc2_ = char._x - raceTrack._x;
   pRacer.doStart(_loc2_);
   if(isPractice == true)
   {
      objects = [this.newStart, this.newEnd];
   }
   else
   {
      racers[0].doStart(_loc2_);
      racers[1].doStart(_loc2_);
      objects = [racers[0], racers[1], this.newStart, this.newEnd];
   }
   timer = 0;
   nextHurdle = 0;
   this.onEnterFrame = doUpdate;
}
function doUpdate()
{
   var _loc1_ = undefined;
   var _loc4_ = undefined;
   var _loc3_ = 0;
   raceTrack.doScroll(pRacer.vx);
   for(var _loc2_ = racers.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = racers[_loc2_];
      if(_loc1_.finishTime != -1)
      {
      }
      else
      {
         _loc1_.doUpdate();
         if(_loc1_.dist > _loc3_)
         {
            _loc3_ = _loc1_.dist;
         }
         _loc4_ = finishDist - _loc1_.dist;
         if(_loc4_ <= 0)
         {
            racerFinished(_loc1_);
         }
      }
   }
   moveObjects();
   timer++;
   if(nextHurdle != -1 && hurdles[nextHurdle] - _loc3_ < 1000)
   {
      makeHurdles();
   }
}
function nearFinish(endTrack)
{
   finishLine._visible = true;
   objects.push(finishLine);
}
function moveFinish()
{
   finishLine._x = raceTrack.endTrack._x + raceTrack._x + finishLine.dx;
}
function doMouseDown()
{
   pRacer.doJump();
}
function racerFinished(r)
{
   r.clip.avatar.gotoAndPlay("hurdlesstop");
   r.finishTime = Math.round(10 * (timer / 31)) / 10;
   if(winner == null)
   {
      doEndLoop(r, "celebrate");
      winner = r;
      finishLine.play();
   }
   else
   {
      if(this.second == null)
      {
         this.second = r;
      }
      else
      {
         this.third = r;
      }
      doEndLoop(r, "cry");
   }
   if(r == pRacer)
   {
      endRace();
   }
}
function endRace()
{
   delete this.onEnterFrame;
   delete this.onMouseUp;
   delete this.onMouseDown;
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < racers.length; _loc3_++)
   {
      _loc2_ = racers[_loc3_];
      if(_loc2_.finishTime == -1)
      {
         doEndLoop(_loc2_, "cry");
         _loc2_.finishTime = (timer + (finishDist - _loc2_.dist) / _loc2_.vx) / 31;
         _loc2_.finishTime = Math.round(_loc2_.finishTime * 10) / 10;
      }
   }
   if(this.second.finishTime <= this.winner.finishTime)
   {
      this.second.finishTime = this.winner.finishTime + 0.1;
   }
   if(this.third.finishTime <= this.second.finishTime)
   {
      this.third.finishTime = this.second.finishTime + 0.1;
   }
   timer = 0;
   this.onEnterFrame = waitEnd;
}
function waitEnd()
{
   if(++timer == 90)
   {
      delete this.onEnterFrame;
      _loc3_ = poptropolis.getCurMatch();
      for(_loc2_ = 0; _loc2_ < 2; _loc2_++)
      {
         racers[_loc2_].oppObj.tempScore = racers[_loc2_].finishTime;
      }
      poptropolis.reportScore("hurdles", pRacer.finishTime);
   }
}
function moveObjects()
{
   var _loc1_ = undefined;
   var _loc3_ = undefined;
   var _loc4_ = objects.length - 1;
   for(var _loc2_ = _loc4_; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = objects[_loc2_];
      _loc3_ = _loc1_.dist - pRacer.dist;
      if(Math.abs(_loc3_) < 700)
      {
         _loc1_._x = char._x + _loc3_ + _loc1_.xOffset;
      }
      else if(_loc1_.passed == true && _loc3_ < -400)
      {
         objects[_loc2_] = objects[_loc4_];
         objects.length = _loc4_--;
         _loc1_.removeMovieClip();
      }
   }
}
function makeHurdles()
{
   var _loc6_ = hurdles[nextHurdle++];
   if(finishDist - _loc6_ < 400)
   {
      nextHurdle = -1;
      return;
   }
   else if(nextHurdle >= hurdles.length)
   {
      nextHurdle = -1;
   }
   var _loc3_ = undefined;
   var _loc2_ = undefined;
   var _loc5_ = undefined;
   for(var _loc4_ = racers.length - 1; _loc4_ >= 0; _loc4_--)
   {
      _loc3_ = racers[_loc4_];
      _loc5_ = ++_loc3_.hurdleDepth;
      _loc2_ = this.attachMovie("Hurdle", "h" + _loc5_, _loc5_);
      _loc2_._y = _loc3_.hurdle_y;
      _loc2_.dist = _loc6_;
      _loc2_.xOffset = _loc3_.xOffset - _loc2_._width / 2;
      _loc2_._x = 1000;
      objects.push(_loc2_);
      _loc3_.hurdles.push(_loc2_);
   }
}
function doEndLoop(r, act)
{
   var _loc1_ = r.clip;
   _loc1_.ground = r.ground;
   if(_loc1_._y == _loc1_.ground)
   {
      _loc1_.action("hurdlesstop");
      _loc1_.vSpeed = 0;
   }
   else
   {
      _loc1_.action("falling");
      _loc1_.vSpeed = r.vy;
   }
   _loc1_.hurdlesAct = act;
   _loc1_.onEnterFrame = racerLoop;
}
function racerLoop()
{
   if(this.vSpeed < 0 || this._y < this.ground)
   {
      this.vSpeed += 1.5;
      this._y += this.vSpeed;
      if(this._y >= this.ground)
      {
         this._y = this.ground;
         this.vSpeed = 0;
         this.avatar.gotoAndStop("stand");
         this.charState = null;
      }
      return;
   }
   if(this.charState == null || this.charState == "stand")
   {
      this.action(this.hurdlesAct);
   }
}
baseGround = 442;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hurdles";
roomNo = 644;
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
_root.makeBackground();
var MAX_TRACKS = 8;
var FINISH_DEPTH = 1;
var SPREAD = 34;
var poptropolis;
var timer = 0;
var pRacer;
var winner;
var racers;
var opponents;
var objects;
var finishDist;
var hurdles = [1000, 1800, 2500, 3100, 3800, 4500, 5100, 5550, 6200, 6800, 7300, 7700, 8300, 8900, 9600, 10100, 10700, 11300, 11800, 12400, 12800, 13400, 13900, 14450, 14900, 15400, 15850, 16250];
var nextHurdle;
var charX;
