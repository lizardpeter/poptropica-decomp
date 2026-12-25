function init()
{
   rope.init(10,300,3.141592653589793);
   rope._x = char._x;
   rope._y = char._y;
   rope.myColor = 13744486;
   char.avatar.loadPart("overshirt","cryptidHarness");
   char.ropePt = rope.top;
   char1.ropePt = rope.bot;
   p.x = char1._x - rope._x;
   p.y = char1._y + DELY - rope._y;
   bottomExit.desc = ["HimalayaCamp",878,315];
   bottomExit.angle = -90;
   bottomExit.scale = 100;
   bottomExit.labelText = "GO DOWN";
   topExit.desc = ["HimalayaTemple",207,2400];
   topExit.angle = 0;
   topExit.scale = 100;
   topExit.labelText = "GO LEFT";
}
function init2()
{
   initHooks();
   initJumps();
   initAI();
   gameMode = NORMAL;
   myClimb.id = null;
   bgSave = bg.onPress;
   bg.onPress = bgClick;
   initWind();
   wind.mkSnow = moveSnow;
   wind.onEnterFrame = waitBlizz;
   this.onEnterFrame = doUpdate;
   _root.takeClick._visible = true;
   char1.sayFunction = function()
   {
      char1.sayFunction = startGame;
      _root.manualSay(char1,"Run ahead and tie your rope\nto the next ring. I\'ll catch up\n when it\'s safe.");
   };
   _root.manualSay(char1,"One of us needs to be tied\nto a ring at all times\nor the wind will blow us off.");
   panChar = char1;
}
function startGame()
{
   delete char1.sayFunction;
   _root.takeClick._visible = false;
   panChar = char;
   wind.time = 0;
}
function initWind()
{
   wind = this.createEmptyMovieClip("wmc",depth++);
   wind._x = wind._y = 0;
   wind.vx = 0;
   wind.vy = 6;
   wind.ax = 0;
   wind.time = -50000;
   wind.dx = 0;
   spawnSnow();
}
function initHooks()
{
   hooks = [];
   var _loc4_ = 0;
   var _loc3_ = this["hook" + _loc4_];
   while(_loc3_ != null)
   {
      hooks[_loc4_] = _loc3_;
      _loc3_.gotoAndStop(1);
      _loc3_.stand = this["stand" + _loc4_];
      _loc3_.id = _loc4_;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = clickHook;
      _loc4_ = _loc4_ + 1;
      _loc3_ = this["hook" + _loc4_];
   }
   char1.myHook = hooks[0];
   char.myHook = null;
}
function initJumps()
{
   jumps = new Array(hooks.length);
   var _loc3_ = 0;
   var _loc2_ = this["jump" + _loc3_];
   while(_loc2_ != null)
   {
      jumps[_loc3_] = _loc2_;
      _loc2_.id = _loc3_;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["jump" + _loc3_];
   }
   var _loc4_ = jumps.length - 1;
   while(_loc4_ >= 0)
   {
      _loc3_ = 0;
      _loc2_ = this["p" + _loc4_ + "_" + _loc3_];
      while(_loc2_ != null)
      {
         _loc2_.jump = jumps[_loc4_];
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["p" + _loc4_ + "_" + _loc3_];
      }
      _loc4_ = _loc4_ - 1;
   }
}
function initAI()
{
   aiClip = this.createEmptyMovieClip("aiStuff",depth++);
   curJump = jumps[0];
   char1.myHook = hook0;
   hookChar(char1);
   aiClip.onEnterFrame = waitAtHook;
}
function doUpdate()
{
   rope.doRun();
   var _loc3_;
   if(gameMode == NORMAL)
   {
      if(hookedChar == char1 && char.currentHit == null && char._y > char1._y + 300)
      {
         hangChar(char);
      }
      else if(hookedChar != char)
      {
         if(char._y > downLimit && char1._y > downLimit)
         {
            doLose();
         }
      }
      moveRope();
   }
   else if(gameMode == BLIZZARD)
   {
      char.airControl = false;
      char1.airControl = false;
      if(anchor != null)
      {
         doHang();
      }
      else
      {
         pullChars();
      }
   }
   else if(gameMode == HANGING)
   {
      free.spin = 0;
      if(free.currentHit != null || free._y < anchor._y + 20)
      {
         _root.takeClick._visible = false;
         gameMode = NORMAL;
         myClimb.id = null;
         free.climbOff();
         anchor = free = null;
         resumeAI();
      }
      else
      {
         if(free.currentSpecialHit != null)
         {
            free.ropePt.x = free._x - rope._x;
            free.ropePt.y = free._y + DELY - rope._y;
         }
         else
         {
            free.airControl = false;
         }
         doHang();
         _loc3_ = Math.abs(rope.top.y - rope.bot.y);
         myClimb._y = anchor._y + _loc3_ / 2;
         myClimb._height = _loc3_ + 100;
      }
   }
   var _loc2_ = char.ropePt;
   _loc2_.x = char._x - rope._x;
   _loc2_.y = char._y + DELY - rope._y;
   _loc2_ = char1.ropePt;
   _loc2_.x = char1._x - rope._x;
   _loc2_.y = char1._y + DELY - rope._y;
   rope.doDraw();
}
function endBlizz()
{
   wind.ax = -1 * wind.vx / Math.abs(wind.vx);
   if(char.currentHit != null && char1.currentHit == null)
   {
      hangChar(char1);
   }
   else if(char1.currentHit != null && char.currentHit == null)
   {
      hangChar(char);
   }
   else
   {
      anchor = null;
      free = null;
   }
   if(anchor == null)
   {
      gameMode = NORMAL;
      resumeAI();
   }
   wind.onEnterFrame = slowWind;
}
function hangChar(c)
{
   if(c == char1)
   {
      anchor = char;
      free = char1;
      char1.myHook = null;
      char1.targetX = char._x;
      char1.targetY = char._y;
      char1.targetVer = true;
      char1.trackingClip = false;
      char.mouseFollow = false;
      char.targetX = char._x;
      char.targetY = char._y;
      _root.takeClick._visible = true;
   }
   else
   {
      anchor = char1;
      free = char;
      char1.targetX = char1._x;
      char1.targetY = char1._y;
   }
   gameMode = HANGING;
   myClimb.id = "hit";
   myClimb._x = anchor._x;
}
function doHang()
{
   var _loc3_ = anchor.ropePt;
   _loc3_.vx = _loc3_.vy = 0;
   _loc3_ = free.ropePt;
   var _loc2_ = free._x - anchor._x;
   var _loc1_ = free._y - anchor._y;
   if(_loc1_ < 0 || free.currentHit != null)
   {
      return undefined;
   }
   var _loc5_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   var _loc4_ = (_loc5_ - rope.regLen) / 60;
   if(_loc4_ <= 0)
   {
      return undefined;
   }
   if(_loc4_ > 4)
   {
      _loc4_ = 4;
   }
   _loc2_ = free._x - (rope._x + _loc3_.x);
   _loc1_ = free._y + DELY - (rope._y + _loc3_.y);
   _loc5_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   if(_loc5_ != 0)
   {
      _loc2_ /= _loc5_;
      _loc1_ /= _loc5_;
      free.speed -= _loc4_ * _loc2_;
      free.vSpeed -= _loc4_ * _loc1_;
      _loc3_.vx += _loc4_ * _loc2_;
      _loc3_.vy += _loc4_ * _loc1_;
   }
}
function pullChars()
{
   var _loc2_ = char._x - char1._x;
   var _loc1_ = char._y - char1._y;
   var _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   var _loc5_ = (_loc3_ - rope.regLen) / 60;
   if(_loc5_ <= 0)
   {
      return undefined;
   }
   var _loc4_ = char.ropePt;
   _loc2_ = char._x - (rope._x + _loc4_.x);
   _loc1_ = char._y + DELY - (rope._y + _loc4_.y);
   _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   if(_loc3_ != 0)
   {
      _loc2_ = char._x - (rope._x + _loc4_.x);
      _loc1_ = char._y + DELY - (rope._y + _loc4_.y);
      _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
      if(_loc3_ != 0)
      {
         _loc2_ /= _loc3_;
         _loc1_ /= _loc3_;
         char.speed -= _loc5_ * _loc2_;
         char.vSpeed -= _loc5_ * _loc1_;
         _loc4_.vx += _loc5_ * _loc2_;
         _loc4_.vy += _loc5_ * _loc1_;
      }
   }
   _loc4_ = char1.ropePt;
   _loc2_ = char1._x - (rope._x + _loc4_.x);
   _loc1_ = char1._y + DELY - (rope._y + _loc4_.y);
   _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   if(_loc3_ != 0)
   {
      _loc2_ = char1._x - (rope._x + _loc4_.x);
      _loc1_ = char1._y + DELY - (rope._y + _loc4_.y);
      _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
      if(_loc3_ != 0)
      {
         _loc2_ /= _loc3_;
         _loc1_ /= _loc3_;
         char1.speed -= _loc5_ * _loc2_;
         char1.vSpeed -= _loc5_ * _loc1_;
         _loc4_.vx += _loc5_ * _loc2_;
         _loc4_.vy += _loc5_ * _loc1_;
      }
   }
}
function moveRope()
{
   var _loc1_ = char.ropePt;
   var _loc3_ = char._x - (rope._x + _loc1_.x);
   var _loc2_ = char._y + DELY - (rope._y + _loc1_.y);
   var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   _loc1_.vx = _loc3_ / 10;
   _loc1_.vy = _loc2_ / 10;
   _loc1_ = char1.ropePt;
   _loc3_ = char1._x - (rope._x + _loc1_.x);
   _loc2_ = char1._y + DELY - (rope._y + _loc1_.y);
   _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   _loc1_.vx = _loc3_ / 10;
   _loc1_.vy = _loc2_ / 10;
}
function startBlizz()
{
   if(hookedChar == char)
   {
      anchor = char;
      free = char1;
   }
   else if(hookedChar == char1)
   {
      anchor = char1;
      free = char;
   }
   else
   {
      anchor = free = null;
      char1.action("cry");
      char.action("cry");
   }
   delete aiClip.onEnterFrame;
   wind.onEnterFrame = doBlizz;
}
function growWind()
{
   if(Math.abs(this.vx) < BLIZZ_SPEED)
   {
      this.vx += this.ax;
   }
   else
   {
      this.time = BLIZZ_START;
      startBlizz();
   }
   moveSnow();
}
function waitBlizz()
{
   this.time++;
   if(this.time >= BLIZZ_START)
   {
      if(this.vx == 0)
      {
         this.vx = 1;
      }
      this.ax = 0.8 * this.vx / Math.abs(this.vx);
      if(gameMode == HANGING)
      {
         myClimb.id = null;
         if(free.climbing == true)
         {
            free.climbOff();
         }
      }
      gameMode = BLIZZARD;
      this.onEnterFrame = growWind;
   }
   else
   {
      this.ax += -0.01 + 0.02 * Math.random();
      if(Math.abs(this.ax) > 1)
      {
         this.ax = (- this.ax) / 10;
      }
      this.vx = 0.9 * (this.vx + this.ax);
   }
   moveSnow();
}
function doBlizz()
{
   moveSnow();
   if(hookedChar != null)
   {
      free.speed += (this.vx - free.speed) / 12;
   }
   else
   {
      char1.speed += (this.vx - char1.speed) / 12;
      char.speed += (this.vx - char.speed) / 12;
   }
   if(++this.time >= BLIZZ_END)
   {
      endBlizz();
   }
}
function slowWind()
{
   this.vx += this.ax;
   if(Math.abs(wind.vx) < NORM_SPEED)
   {
      wind.time = 0;
      this.onEnterFrame = waitBlizz;
   }
   moveSnow();
}
function waitAtHook()
{
   char1.speed *= 0.9;
   return undefined;
}
function runToHook()
{
   if(curJump.id >= char1.myHook.id)
   {
      if(Math.abs(char1._x - char1.myHook._x) > HOOK_DIST || Math.abs(char1._y - char1.myHook.stand._y) > 10)
      {
         char1.targetX = char1.myHook._x;
         char1.targetY = char1.myHook._y;
      }
      else if(char1.currentHit != null)
      {
         char1.speed *= 0.8;
         char1.targetX = char1._x;
         char1.targetY = char1._y;
         hookChar(char1);
         _root.manualSay(char1,"I\'m tied on. Keep going!");
         this.onEnterFrame = waitAtHook;
      }
   }
   else if(char1.jumping == true)
   {
      char1.clickClipTarget(curJump);
   }
   else if(curJump.getDist(char1._x,char1._y) > char1.padding)
   {
      char1.clickClipTarget(curJump);
   }
   else
   {
      char1.clickTarget(char1._x + curJump.dx * curJump.dist,char1._y + curJump.dy * curJump.dist);
      char1.mouseX = char1.targetX - char1._x;
      char1.mouseY = char1.targetY - char1._y;
      char1.jump();
      this.onEnterFrame = waitToLand;
   }
}
function waitToLand()
{
   if(char1.jumping == true || char1.currentHit == null || char1.currentHit.jump == null)
   {
      return undefined;
   }
   curJump = char1.currentHit.jump;
   this.onEnterFrame = runToHook;
}
function clickHook()
{
   if(char.myHook == this)
   {
      return undefined;
   }
   char.clickClipTarget(this.stand);
   this.onEnterFrame = checkHook;
}
function checkHook()
{
   var _loc3_ = this.stand._x - char._x;
   var _loc2_ = this.stand._y - char._y;
   if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) > HOOK_DIST)
   {
      return undefined;
   }
   char.myHook = this;
   hookChar(char);
   if(gameMode == NORMAL && this.id > char1.myHook.id)
   {
      setAiGoal(this);
   }
   delete this.onEnterFrame;
}
function setAiGoal(h)
{
   char1.myHook = h;
   aiClip.onEnterFrame = runToHook;
}
function hookChar(c)
{
   if(hookedChar != null)
   {
      hookedChar.myHook.gotoAndStop(1);
      if(hookedChar == char)
      {
         hookedChar.myHook = null;
      }
   }
   hookedChar = c;
   c.myHook.gotoAndStop(2);
   _root.onMouseUp();
   c.speed = c.vSpeed = 0;
   c.clickTarget(c._x,c._y);
   anchor = c;
   free = c != char ? char : char1;
   chord.onEnterFrame = doChord;
}
function unhookChar(c)
{
   if(anchor == c)
   {
      anchor = null;
   }
   hookedChar = null;
   c.myHook.gotoAndStop(1);
   c.myHook = null;
   if(chord.onEnterFrame != null)
   {
      delete chord.onEnterFrame;
      chord.clear();
   }
}
function bgClick()
{
   if(hookedChar == char)
   {
      unhookChar(char);
   }
   bgSave();
}
function resumeAI()
{
   if(char1.currentHit == null)
   {
      char1.currentHit = char.currentHit;
   }
   curJump = char1.currentHit.jump;
   if(hookedChar == char1)
   {
      aiClip.onEnterFrame = waitAtHook;
   }
   else if(hookedChar == char)
   {
      setAiGoal(char.myHook);
   }
   else
   {
      setAiGoal(hooks[curJump.id]);
   }
}
function doLose()
{
   delete this.onEnterFrame;
   char.loadScene("HimalayaCamp",878,315);
}
function moveSnow()
{
   var _loc6_ = wind.vx;
   var _loc5_;
   var _loc4_;
   var _loc2_;
   var _loc3_ = snowClips.length - 1;
   while(_loc3_ >= 0)
   {
      _loc2_ = snowClips[_loc3_];
      _loc2_._x += _loc2_._xscale * (_loc6_ + _loc2_.vx) / 50;
      _loc2_._y += _loc2_._xscale * wind.vy / 100;
      _loc4_ = _root.camera._y + _loc2_._y;
      if(_loc4_ > 500)
      {
         _loc2_._y = - _root.camera._y;
      }
      else if(_loc4_ < -4)
      {
         _loc2_._y = - root.camera._y + 480;
      }
      else
      {
         _loc5_ = _root.camera._x + _loc2_._x;
         if(_loc5_ > 642)
         {
            _loc2_._x = - _root.camera._x;
         }
         else if(_loc5_ < -2)
         {
            _loc2_._x = - _root.camera._x + 640;
         }
      }
      _loc3_ = _loc3_ - 1;
   }
}
function spawnSnow()
{
   snowClips = new Array(60);
   var _loc2_;
   var _loc3_ = 0;
   while(_loc3_ < 60)
   {
      _loc2_ = wind.attachMovie("Snow","s" + depth,depth++);
      _loc2_._x = - _root.camera._x + 640 * Math.random();
      _loc2_._y = - _root.camera._y + 480 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 16 + 30 * Math.random();
      _loc2_.vx = -2 + 4 * Math.random();
      _loc2_.vy = -1 + 2 * Math.random();
      snowClips[_loc3_] = _loc2_;
      _loc3_ = _loc3_ + 1;
   }
}
function doChord()
{
   chord._x = hookedChar._x;
   chord._y = hookedChar._y - 25;
   var _loc1_ = hookedChar.myHook;
   var _loc3_ = _loc1_._x + _loc1_.hookPt._x - chord._x;
   var _loc2_ = _loc1_._y + _loc1_.hookPt._y - chord._y;
   var _loc5_ = _loc3_ / 2;
   var _loc4_ = _loc2_ / 2 + 10;
   chord.clear();
   chord.lineStyle(6,10390605);
   chord.moveTo(0,0);
   chord.curveTo(_loc5_,_loc4_,_loc3_,_loc2_);
   chord.lineStyle(4,13744486);
   chord.moveTo(0,0);
   chord.curveTo(_loc5_,_loc4_,_loc3_,_loc2_);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50,50,0,0,"specific",1,null,13806194,0,1,"youngSherpa","youngSherpa","youngSherpa","bartenderPub","youngSherpa","sponsorCityBoy","youngSherpa","youngSherpa","cryptidHarness",1);
   char1.avatar.nextFrame();
   char1.onPress = char1.onRelease = char1.onRollOver = char1.onRollOut = null;
   char1.baseGroud = ground;
   char1.checkHits = true;
   char1.interaction = "none";
   char1.Static = true;
   _root.nextFrame();
}
baseGround = 2700;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3354;
upLimit = 0;
downLimit = 2470;
sizeGuide._visible = false;
roomName = "Himalaya Climb";
roomNo = 369;
var HOOK_DIST = 40;
var DELY = -40;
var BLIZZ_START = 372;
var BLIZZ_END = BLIZZ_START + 62;
var BLIZZ_SPEED = 38;
var NORM_SPEED = 3;
var NORMAL = 1;
var BLIZZARD = 2;
var HANGING = 3;
var gameMode;
var hooks;
var chord;
var hookedChar;
var anchor;
var free;
var aiClip;
var jumps;
var curJump;
var wind;
var depth = 1;
var snowClips;
var bgSave;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
