function init()
{
   this.panChar = player;
   delete bg.onPress;
   delete bg.onRelease;
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   cannon._xscale = -100;
   cball._x = cannon._x;
   initTotems();
   puffMgr = new PuffMgr();
   puffMgr.init(this);
   eyes._visible = false;
   var _loc3_ = this.getNextHighestDepth();
   CannonMgr.SetDepth(_loc3_);
   player.swapDepths(_loc3_ + 22);
   zeus.swapDepths(_loc3_ + 20);
   player.init(this, zeus, puffMgr);
   zeus.init(this, player, puffMgr, totems);
}
function init2()
{
   pBolts = [];
   zBolts = [];
   player.doStart();
   player.disableShots();
   zeus.doStart();
   this.onEnterFrame = waitIntro;
}
function waitIntro()
{
   var _loc4_ = player._x - zeus._x;
   var _loc3_ = player._y - zeus._y;
   if(Math.abs(_loc4_) < 300 && Math.abs(_loc3_) < 200)
   {
      delete this.onEnterFrame;
      player.disable();
      zeus.sayFunction = function()
      {
         _root.manualSay(zeus, "You!");
         this.sayFunction = function()
         {
            delete this.sayFunction;
            this.stopTalk();
            _root.camera.scene.doStartDialog();
         };
      };
      if(player._x > zeus._x)
      {
         zeus.setFacing(1);
      }
      else
      {
         zeus.setFacing(-1);
      }
      panChar = zeus;
      _root.manualSay(zeus, "Everyone in Poptropica will\nkneel before me!\nStarting with...");
      zeus.doTalk();
   }
}
function doStartDialog()
{
   var _loc3_ = this.attachMovie("StartDialog", "startDialog", this.getNextHighestDepth());
   _loc3_._x = -_root.camera._x + (640 - _loc3_._width) / 2;
   _loc3_._y = -_root.camera._y + (480 - _loc3_._height) / 2;
   _loc3_.btnGo.onRollOver = _root.useArrow;
   _loc3_.btnGo.onRelease = startGame;
}
function startGame()
{
   _root.camera.scene.startDialog.removeMovieClip();
   player.enable();
   zeus.pickAction();
   _root.camera.scene.panChar = player;
   _root.camera.scene.onEnterFrame = doUpdate;
}
function initTotems()
{
   totems = [totem0, totem1, totem2, totem3];
   totem0.power = Zeus.HEAL;
   totem1.power = Zeus.REPAIR;
   totem2.power = Zeus.METEOR;
   totem3.power = Zeus.CANNON;
   var _loc2_ = undefined;
   var _loc4_ = undefined;
   var _loc3_ = undefined;
   for(var _loc1_ = 0; _loc1_ < 4; _loc1_++)
   {
      _loc2_ = totems[_loc1_];
      _loc2_.life = 100;
      _loc2_.initDebris("t" + _loc1_ + "_");
   }
   totem1.spec = girders;
}
function doUpdate()
{
   puffMgr.doUpdate();
   updateBolts();
}
function charDied(which)
{
   if(which == player)
   {
      player.disable();
      which.onEnterFrame = which.doFall;
   }
   else
   {
      enemy = eyes;
      zeus.setHittable(1000);
      zeus.moveTo(eyes._x, eyes._y, reachedEyes);
      char1.action("soaring");
   }
   panChar = which;
}
function eyesDied()
{
   panChar = zeus;
   player.disable();
   zeus.doStart();
   zeus.fadeIn();
}
function doEndText()
{
   zeus.sayFunction = function()
   {
      char.avatar.completeEvent("villain_beatZeus");
      zeus.stopTalk();
      char1.avatar.head.eyes.gotoAndStop("closed");
      zeus.onEnterFrame = zeus.doFall;
      _root.camera.scene.fadeOut();
   };
   _root.manualSay(zeus, "Not again! I was so close...");
   zeus.doTalk();
}
function fadeOut()
{
   var _loc2_ = _root.createEmptyMovieClip("myFader", _root.getNextHighestDepth());
   _loc2_._x = -100;
   _loc2_._y = -100;
   _loc2_.beginFill(0, 100);
   _loc2_.lineTo(840, 0);
   _loc2_.lineTo(840, 680);
   _loc2_.lineTo(0, 680);
   _loc2_.endFill();
   _loc2_._alpha = 0;
   _loc2_.onEnterFrame = fadeScene;
}
function fadeScene()
{
   this._alpha += 1.2;
   if(this._alpha >= 80)
   {
      delete this.onEnterFrame;
      char.loadScene("PrisonLabDamaged");
   }
}
function reachedEyes()
{
   zeus.sayFunction = function()
   {
      zeus.sayFunction = function()
      {
         delete this.sayFunction;
         zeus.stopTalk();
         zeus.doFade(startEyes);
      };
      _root.manualSay(zeus, "I am the god of thunder!");
   };
   _root.manualSay(zeus, "I don't need these\nworthless powers to defeat\nyou!");
   zeus.doTalk();
}
function startEyes()
{
   eyes.init(this, player);
   zeus.doStop();
   eyes.doStart();
   panChar = player;
   player.enable();
}
function fallDone(which)
{
   if(which != player)
   {
      return;
   }
   var _loc3_ = this.attachMovie("LoseDialog", "loseClip", this.getNextHighestDepth());
   _loc3_._x = -_root.camera._x + (640 - _loc3_._width) / 2;
   _loc3_._y = -_root.camera._y + (480 - _loc3_._height) / 2;
   _loc3_.btnReplay.onRollOver = _loc3_.btnQuit.onRollOver = _root.useArrow;
   _loc3_.btnReplay.onRelease = function()
   {
      char.loadScene(_root.desc);
   };
   _loc3_.btnQuit.onRelease = function()
   {
      char.loadScene("Ocean");
   };
}
function makeMeteor()
{
   var _loc3_ = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("Meteor", "met" + _loc3_, _loc3_);
   _loc2_.r = _loc2_._width / 2;
   _loc2_._x = rightLimit * Math.random();
   _loc2_._y = -_loc2_._height;
   _loc2_.vx = 0;
   _loc2_.vy = 0;
   _loc2_.g = 1.5;
   _loc2_.hitFunc = meteorHit;
   _loc2_.onEnterFrame = doMissile;
}
function makeBall(x, y, vx, vy) /*: 8 5 4 7 6 */
{
   var _loc3_ = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("Ball", "ball" + _loc3_, _loc3_);
   _loc2_._xscale = _loc2_._yscale = 80;
   _loc2_.r = _loc2_._width / 2;
   _loc2_._x = x;
   _loc2_._y = y;
   _loc2_.vx = vx;
   _loc2_.vy = vy;
   _loc2_.g = 0.2;
   _loc2_.hitFunc = cannonHit;
   _loc2_.onEnterFrame = doMissile;
   makeSmoke(x, y);
}
function meteorHit()
{
}
function cannonHit()
{
   player.vx += this.vx;
}
function sparkExplode(x, y) /*: 7 6 5 */
{
   var _loc2_ = undefined;
   var _loc4_ = this.getNextHighestDepth();
   for(var _loc3_ = 0; _loc3_ < 7; _loc3_++)
   {
      _loc2_ = this.attachMovie("Spark", "sp" + _loc4_, _loc4_++);
      _loc2_._xscale = _loc2_._yscale = 70 + 20 * Math.random();
      _loc2_._x = x - 20 + 40 * Math.random();
      _loc2_._y = y - 20 + 40 * Math.random();
      _loc2_._rotation = 360 * Math.random();
      _loc2_.vx = -16 + 32 * Math.random();
      _loc2_.vy = -16 + 32 * Math.random();
      _loc2_.filters = glowArr;
      _loc2_.onEnterFrame = shrink;
   }
}
function makeSparks(x, y) /*: 7 6 5 */
{
   var _loc2_ = undefined;
   var _loc4_ = this.getNextHighestDepth();
   for(var _loc3_ = 0; _loc3_ < 5; _loc3_++)
   {
      _loc2_ = this.attachMovie("Spark", "sp" + _loc4_, _loc4_++);
      _loc2_._xscale = _loc2_._yscale = 50 + 20 * Math.random();
      _loc2_._x = x - 20 + 40 * Math.random();
      _loc2_._y = y - 20 + 40 * Math.random();
      _loc2_._rotation = 360 * Math.random();
      _loc2_.vx = -8 + 16 * Math.random();
      _loc2_.vy = -8 + 16 * Math.random();
      _loc2_.filters = glowArr;
      _loc2_.onEnterFrame = shrink;
   }
}
function makeSmoke(x, y) /*: 7 6 5 */
{
   var _loc4_ = this.getNextHighestDepth();
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < 6; _loc3_++)
   {
      _loc2_ = this.attachMovie("Smoke", "smk" + _loc4_, _loc4_++);
      _loc2_.filters = blurArr;
      _loc2_._x = x;
      _loc2_._y = y;
      _loc2_._rotation = 180 * Math.random();
      _loc2_.vx = -16 + 32 * Math.random();
      _loc2_.vy = -16 + 32 * Math.random();
      _loc2_._alpha = 80;
      _loc2_.onEnterFrame = doSmoke;
   }
}
function doSmoke()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vx *= 0.6;
   this.vy *= 0.6;
   this._xscale = this._yscale += 2;
   this._alpha -= 4;
   if(this._alpha <= 2)
   {
      this.removeMovieClip();
   }
}
function doFall()
{
   this.vy = 0.98 * (this.vy + gravity);
   this._x += this.vx;
   this._y += this.vy;
   if(this._y + this._height > downLimit)
   {
      if(this.getDepth() > 0)
      {
         this.removeMovieClip();
      }
      else
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   }
}
function shrink()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 4;
   if(this._xscale <= 10)
   {
      this.removeMovieClip();
   }
}
function doMissile()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy = 0.98 * (this.vy + this.g);
   if(player.testHit(this, 3) == true)
   {
      this.hitFunc();
   }
   else if(this._y >= downLimit + this._width)
   {
      this.removeMovieClip();
   }
}
function updateBolts()
{
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   _loc3_ = pBolts.length - 1;
   _loc2_ = _loc3_;
   for(; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = pBolts[_loc2_];
      _loc1_._x += _loc1_.vx;
      _loc1_._y += _loc1_.vy;
      if(enemy.testBolt(_loc1_))
      {
         makeSparks(_loc1_._x, _loc1_._y);
      }
      else if(_loc1_._x < rightLimit + 40 && _loc1_._x > -40 && _loc1_._y > -40 && _loc1_._y < downLimit + 40)
      {
         continue;
      }
      pBolts[_loc2_] = pBolts[_loc3_];
      pBolts.length = _loc3_--;
      _loc1_.removeMovieClip();
   }
   _loc3_ = zBolts.length - 1;
   _loc2_ = _loc3_;
   for(; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = zBolts[_loc2_];
      _loc1_._x += _loc1_.vx;
      _loc1_._y += _loc1_.vy;
      if(player.testBolt(_loc1_))
      {
         makeSparks(_loc1_._x, _loc1_._y);
      }
      else if(_loc1_._x < rightLimit + 40 && _loc1_._x > -40 && _loc1_._y > -40 && _loc1_._y < downLimit + 40)
      {
         continue;
      }
      zBolts[_loc2_] = zBolts[_loc3_];
      zBolts.length = _loc3_--;
      _loc1_.removeMovieClip();
   }
}
function makeBolt(x, y, dx, dy, src) /*: 10 9 8 7 6 5 */
{
   var _loc4_ = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("Bolt", "bolt" + _loc4_, _loc4_);
   _loc2_._x = x;
   _loc2_._y = y;
   _loc2_.r = _loc2_._height / 2;
   var _loc3_ = Math.atan2(dy, dx);
   _loc2_._rotation = DEG_PER_RAD * _loc3_;
   _loc2_._alpha = 70;
   _loc2_.vx = BOLT_SPEED * Math.cos(_loc3_);
   _loc2_.vy = BOLT_SPEED * Math.sin(_loc3_);
   if(src == enemy)
   {
      _loc2_.gotoAndStop(2);
      zBolts.push(_loc2_);
   }
   else
   {
      pBolts.push(_loc2_);
      _loc2_.stop();
   }
}
function addBolt(b)
{
   zBolts.push(b);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 16777215, "squint", "shadyCop", "zeus", 1, "zeus", "zeus", "zeus", "zeus", "zeus", "zeus", "zeus");
   char1._xscale = char1._yscale = char1.charScale = 170;
   char1.avatar.nextFrame();
   char.isPlayer = char1.isPlayer = false;
   _root.nextFrame();
}
var scaleFactor = 0.8;
baseGround = 2000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width);
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height);
sizeGuide._visible = false;
roomName = "Zeus Battle";
roomNo = 690;
var DEG_PER_RAD = 57.29577951308232;
var RAD_PER_DEG = 0.017453292519943295;
var BOLT_SPEED = 40;
var char = player.myChar;
var char1 = zeus.myChar;
var enemy = zeus;
var puffMgr;
var pBolts;
var zBolts;
var glowArr = [new flash.filters.GlowFilter(16777215, 60, 4, 4, 3, 1)];
var blurArr = [new flash.filters.BlurFilter(4, 4, 1)];
var totems;
_root.navBar._visible = false;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
