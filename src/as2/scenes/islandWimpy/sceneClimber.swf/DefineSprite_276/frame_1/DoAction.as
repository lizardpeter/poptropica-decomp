function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_, charList[_loc2_]);
   }
   this.createEmptyMovieClip("WimpyLoadCheck", getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < charList.length; _loc2_++)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this, this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this, this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar, "avatar", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth, "mouth", _loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes, "eyes", _loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function startup()
{
   mSnowBalls = new Array();
   mDroppers = new Array();
   DROPPER_ASSETS = ["dropper1", "dropper2", "dropper3", "dropper4", "dropper5", "dropper6", "dropper7"];
   this.createEmptyMovieClip("bgVector", this.getNextHighestDepth());
   this.createEmptyMovieClip("bg", this.getNextHighestDepth());
   this.createEmptyMovieClip("char", this.getNextHighestDepth());
   char._x = 240;
   char._y += BUILDING_HEIGHT;
   prepareBuilding();
   prepareWindows();
   _root.makeBackground();
   mActionWindowContainer = bg.createEmptyMovieClip("actionContainer", bg.getNextHighestDepth());
   mDropperContainer = bg.createEmptyMovieClip("dropperContainer", bg.getNextHighestDepth());
   mFlyerContainer = bg.createEmptyMovieClip("flyerContainer", bg.getNextHighestDepth());
   mParticleContainer = this.createEmptyMovieClip("particleContainer", this.getNextHighestDepth());
   _root.loadSceneChars(0);
   isOutdoor = true;
   mPyro = new fx.Pyro(mParticleContainer);
   caurina.transitions.properties.ColorShortcuts.init();
}
function startGame()
{
   updateWindows();
   this.onEnterFrame = Delegate.create(this, enterFrameUpdate);
}
function init()
{
}
function init2()
{
   startGame();
   char.enemyHit = function(hitClip, hitSpin, hitVSpeed, hitSpeed, comicSound) /*: 7 0 5 4 6 3 */
   {
      if(this.isPlayer && this.charState != "smashed" && !this.hurting)
      {
         this.hurting = true;
         this.ground = this._parent.baseGround;
         this.jumping = true;
         this.charState = "jump";
         this.avatar.gotoAndPlay("hurt");
         if(hitSpin != 0)
         {
            this.spin = hitSpin;
         }
         if(hitVSpeed != 0)
         {
            this.vSpeed = hitVSpeed;
         }
         this.speed = hitSpeed;
         if(comicSound != null && comicSound != undefined)
         {
            _root.showSound(comicSound, this._x, this._y - 50);
         }
      }
   };
}
function throwSnowBall() /*: 12 */
{
   var _loc5_ = -20;
   var _loc7_ = char._y + utils.Utils.getRandomNumber(-50, 150);
   var _loc3_ = utils.Utils.getRandomNumber(85, 105);
   var _loc1_ = utils.Utils.getRandomNumber(5, 20);
   var _loc6_ = -utils.Utils.getRandomNumber(10, 20);
   var _loc4_ = mFlyerContainer.getNextHighestDepth();
   if(char._x < 320)
   {
      _loc5_ = 680;
      _loc1_ = -_loc1_;
   }
   var _loc2_ = mFlyerContainer.attachMovie(SNOWBALL_ASSET, SNOWBALL_ASSET + _loc4_, _loc4_, {_x: _loc5_, _y: _loc7_, _xscale: _loc3_, _yscale: _loc3_});
   _loc2_.velX = _loc1_;
   _loc2_.velY = _loc6_;
   mSnowBalls.push(_loc2_);
}
function updateSnowballs()
{
   var _loc1_ = undefined;
   mPyro.update();
   for(var _loc2_ = 0; _loc2_ < mSnowBalls.length; _loc2_++)
   {
      _loc1_ = mSnowBalls[_loc2_];
      _loc1_._x += _loc1_.velX;
      _loc1_._y += _loc1_.velY;
      _loc1_._rotation += _loc1_.velY;
      _loc1_.velY += GRAVITY;
      if(char.hit.hitTest(_loc1_))
      {
         removeSnowBall(_loc1_, true);
         if(mCharVincible)
         {
            hitReaction(_loc1_);
         }
      }
      else if(_loc1_._y - char._y > 250)
      {
         removeSnowBall(_loc1_);
      }
   }
}
function removeSnowBall(snowBall, explode) /*: 4 1 3 */
{
   if(explode)
   {
      mPyro.createParticleBurst(snowBall._x, snowBall._y, 4, "Snow", 16316664, {gravity: GRAVITY});
   }
   utils.ArrayUtils.removeElement(snowBall, mSnowBalls);
   snowBall.removeMovieClip();
}
function enterFrameUpdate()
{
   updateSnowballs();
   if(mCharVincible)
   {
      checkHits();
   }
   else if(mCharAlphaTimer > mCharAlphaTimerWait)
   {
      mCharAlphaTimer = 0;
      if(char._alpha == 100)
      {
         char._alpha = 40;
      }
      else
      {
         char._alpha = 100;
      }
   }
   else
   {
      mCharAlphaTimer++;
   }
}
function enterApartment()
{
   delete mEnterButton.targetFunction;
   char.loadScene("GrandpasApartment", 175, 100);
}
function updateWindows()
{
   var _loc15_ = char._y / (BUILDING_HEIGHT - WINDOW_HEIGHT);
   var _loc14_ = Math.floor(_loc15_ * TOTAL_ROWS);
   var _loc6_ = undefined;
   var _loc13_ = [_loc14_ - 1, _loc14_, _loc14_ + 1];
   var _loc16_ = Math.random();
   mPlayerRow = _loc14_;
   if(mPlayerRow < 30)
   {
      _loc9_ = 0;
      _loc11_ = 2;
      _loc4_ = undefined;
      _loc12_ = undefined;
      _loc8_ = false;
      _loc5_ = false;
      _loc10_ = [0, 1, 2];
      for(_loc7_ = 0; _loc7_ < _loc13_.length; _loc7_++)
      {
         _loc9_ = 0;
         _loc8_ = false;
         if(!gDualWindows)
         {
            _loc11_ = 1;
            gDualWindows = true;
         }
         else
         {
            _loc11_ = 2;
            gDualWindows = false;
         }
         for(_loc3_ = 0; _loc3_ < TOTAL_COLUMNS; _loc3_++)
         {
            _loc5_ = false;
            if(_loc9_ < _loc11_)
            {
               utils.ArrayUtils.shuffleArray(_loc10_);
               _loc12_ = _loc10_[_loc3_];
               _loc4_ = _loc13_[_loc7_];
               if(_loc4_ > 0 && _loc4_ < TOTAL_ROWS)
               {
                  _loc6_ = mWindows[_loc4_][_loc12_];
                  if(_loc6_.ready)
                  {
                     _loc9_++;
                     if(!_loc8_ && Math.random() > 0.5 && _loc14_ < 25)
                     {
                        _loc8_ = true;
                        _loc5_ = true;
                     }
                     showActionWindow(_loc6_, _loc5_);
                  }
               }
               else
               {
                  break;
               }
            }
         }
      }
   }
   if(this.WallHit1)
   {
      mWindowTimer = _global.setTimeout(Delegate.create(this, updateWindows), WINDOW_UPDATE_RATE);
   }
}
function checkHits()
{
   var _loc1_ = undefined;
   for(var _loc2_ = 0; _loc2_ < mActiveActionWindows.length; _loc2_++)
   {
      _loc1_ = mActiveActionWindows[_loc2_];
      if(char.hit.hitTest(_loc1_.hit))
      {
         hitReaction(_loc1_);
         return;
      }
   }
   for(var _loc3_ = 0; _loc3_ < mDroppers.length; _loc3_++)
   {
      _loc1_ = mDroppers[_loc3_];
      if(char.hit.hitTest(_loc1_))
      {
         hitReaction(_loc1_);
         return;
      }
   }
}
function hitReaction(target)
{
   var _loc3_ = 1;
   if(target._x > 240)
   {
      _loc3_ = -1;
   }
   char.enemyHit(target, -2, -15, _loc3_ * 10, "ouch");
   mCharVincible = false;
   _global.setTimeout(Delegate.create(this, charVincible), 2000);
}
function charVincible()
{
   mCharVincible = true;
   char._alpha = 100;
}
function showActionWindow(target, doDrop) /*: 14 4 9 */
{
   target.ready = false;
   var _loc6_ = mActionWindowContainer.getNextHighestDepth();
   var _loc2_ = mActionWindowContainer.attachMovie(BAD_WINDOW_ASSET, BAD_WINDOW_ASSET + _loc6_, _loc6_, {_x: target._x, _y: target._y - 2});
   var _loc11_ = 1;
   var _loc5_ = -_loc2_.slide._height * 0.75;
   var _loc3_ = utils.Utils.getRandomNumber(1, 5, Math.floor);
   if(doDrop)
   {
      _loc11_ = 1.75;
      _loc5_ = -_loc2_.slide._height * 0.5;
      _loc3_ = utils.Utils.getRandomNumber(5, 8, Math.floor);
   }
   _loc2_.avatar.gotoAndStop(_loc3_);
   _loc2_.throwHands._visible = false;
   caurina.transitions.Tweener.addTween(_loc2_.slide, {transition: "linear", time: 1, _y: _loc5_, onComplete: Delegate.create(this, addActionWindow, _loc2_, doDrop)});
   caurina.transitions.Tweener.addTween(_loc2_.slide, {delay: _loc11_, transition: "linear", time: 0.25, _y: 0, onComplete: Delegate.create(this, actionWindowClosed, target, _loc2_)});
}
function addActionWindow(clip, doDrop) /*: 15 2 14 */
{
   if(doDrop)
   {
      clip.throwHands._visible = true;
      clip.throwHands.play();
      _loc4_ = mDropperContainer.getNextHighestDepth();
      _loc3_ = mDropperContainer.attachMovie(utils.Utils.pickRandomElement(DROPPER_ASSETS), "dropper" + _loc4_, _loc4_, {_x: clip._x + clip._width * 0.5, _y: clip._y + clip.slide._height * 0.75});
      _loc3_._xscale = 40;
      _loc3_._yscale = 40;
      caurina.transitions.Tweener.addTween(_loc3_, {_brightness: -1, transition: "linear", time: 0});
      caurina.transitions.Tweener.addTween(_loc3_, {delay: 0.001, _xscale: 100, _yscale: 100, _brightness: 1, transition: "easeInSine", time: 0.4, onComplete: Delegate.create(this, startDropper, _loc3_)});
   }
   else
   {
      clip.slide.hands.gotoAndStop("close");
   }
   mActiveActionWindows.push(clip);
}
function startDropper(dropper) /*: 8 2 */
{
   mDroppers.push(dropper);
   caurina.transitions.Tweener.addTween(dropper, {_rotation: utils.Utils.getRandomNumber(100, 720), transition: "easeInSine", time: utils.Utils.getRandomNumber(2, 4), _y: dropper._y + WINDOW_HEIGHT * 4, onComplete: Delegate.create(this, removeDropper, dropper)});
}
function removeDropper(clip)
{
   utils.ArrayUtils.removeElement(clip, mDroppers);
   clip.removeMovieClip();
}
function actionWindowClosed(target, clip)
{
   target.ready = true;
   utils.ArrayUtils.removeElement(clip, mActiveActionWindows);
   clip.removeMovieClip();
}
function initChars()
{
   trace("initchars");
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function prepareBuilding() /*: 11 */
{
   var _loc5_ = Math.ceil(BUILDING_HEIGHT / BRICK_HEIGHT) + 1;
   var _loc3_ = undefined;
   var _loc6_ = undefined;
   var _loc4_ = INIT_Y;
   for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
   {
      _loc3_ = bgVector.getNextHighestDepth();
      _loc6_ = bgVector.attachMovie(BRICK_ASSET, BRICK_ASSET + _loc3_, _loc3_, {_x: 0, _y: _loc4_});
      _loc4_ += BRICK_HEIGHT;
   }
   this.attachMovie("WallHit", "WallHit1", this.getNextHighestDepth(), {_visible: false, _height: BUILDING_HEIGHT + 480, _x: -50, _y: BUILDING_HEIGHT * 0.5});
   this.attachMovie("WallHit", "WallHit2", this.getNextHighestDepth(), {_visible: false, _height: BUILDING_HEIGHT + 480, _x: BUILDING_WIDTH + 50, _y: BUILDING_HEIGHT * 0.5});
}
function prepareWindows() /*: 13 */
{
   mActiveActionWindows = new Array();
   mWindowDistanceX = (BUILDING_WIDTH - WINDOW_WIDTH * TOTAL_COLUMNS) / TOTAL_COLUMNS;
   mWindowDistanceY = (BUILDING_HEIGHT - WINDOW_HEIGHT - WINDOW_HEIGHT * TOTAL_ROWS) / TOTAL_ROWS;
   mWindows = new Array();
   var _loc5_ = undefined;
   var _loc6_ = undefined;
   var _loc4_ = undefined;
   var _loc7_ = undefined;
   var _loc9_ = ["a", "b", "c"];
   for(var _loc3_ = 0; _loc3_ < TOTAL_ROWS; _loc3_++)
   {
      mWindows[_loc3_] = new Array();
      if(_loc3_ % 10 == 0 && _loc3_ != 0)
      {
         nextY = INIT_Y + mWindowDistanceY * _loc3_ + WINDOW_HEIGHT * _loc3_ + mWindowDistanceY * 0.5;
         _loc5_ = bgVector.getNextHighestDepth();
         _loc4_ = bgVector.attachMovie(PLATFORM_ASSET, PLATFORM_ASSET + _loc5_, _loc5_, {_x: 320, _y: nextY + WINDOW_HEIGHT * 0.82});
         _loc6_ = this.getNextHighestDepth();
         _loc7_ = this.attachMovie("PlatformHit", "PlatformHit" + _loc6_, _loc6_, {_width: _loc4_._width * 1.5, _x: _loc4_._width * 0.5, _y: nextY + WINDOW_HEIGHT * 0.82});
         _loc7_._visible = false;
      }
      else
      {
         for(_loc8_ = 0; _loc8_ < TOTAL_COLUMNS; _loc8_++)
         {
            _loc5_ = bgVector.getNextHighestDepth();
            nextX = INIT_X + mWindowDistanceX * _loc8_ + WINDOW_WIDTH * _loc8_ + mWindowDistanceX * 0.5;
            nextY = INIT_Y + mWindowDistanceY * _loc3_ + WINDOW_HEIGHT * _loc3_ + mWindowDistanceY * 0.5;
            _loc4_ = bgVector.attachMovie(WINDOW_ASSET, WINDOW_ASSET + _loc5_, _loc5_, {_x: nextX, _y: nextY});
            _loc4_.ready = true;
            _loc4_.label.text = TOTAL_ROWS + 1 - _loc3_ + _loc9_[_loc8_];
            if(_loc4_.label.text == "33c")
            {
               mEnterButton = this.attachMovie("invisibleButton", "enterButton", this.getNextHighestDepth(), {_width: WINDOW_WIDTH, _x: nextX + WINDOW_WIDTH * 0.5, _y: nextY + WINDOW_HEIGHT * 0.8});
               mEnterButton._alpha = 0;
               mEnterButton.onRelease = function()
               {
                  mEnterButton.targetFunction = Delegate.create(this, enterApartment);
                  char.clickClipTarget(mEnterButton);
               };
               mEnterButton.onRollOver = function()
               {
                  _root.pointer.gotoAndStop("exit3D");
                  _root.pointer.labelFld.text = "ENTER";
               };
            }
            _loc6_ = this.getNextHighestDepth();
            _loc7_ = this.attachMovie("PlatformHit", "PlatformHit" + _loc6_, _loc6_, {_width: WINDOW_WIDTH, _x: nextX + WINDOW_WIDTH * 0.5, _y: nextY + WINDOW_HEIGHT - 42});
            _loc7_._visible = false;
            mWindows[_loc3_].push(_loc4_);
         }
      }
   }
   mWindows[TOTAL_ROWS] = new Array();
   for(_loc8_ = 0; _loc8_ < TOTAL_COLUMNS; _loc8_++)
   {
      _loc5_ = bgVector.getNextHighestDepth();
      nextX = INIT_X + mWindowDistanceX * _loc8_ + WINDOW_WIDTH * _loc8_ + mWindowDistanceX * 0.5;
      nextY = INIT_Y + mWindowDistanceY * _loc3_ + WINDOW_HEIGHT * _loc3_ + mWindowDistanceY * 0.5;
      if(_loc8_ != 1)
      {
         _loc4_ = bgVector.attachMovie(WINDOW_ASSET, WINDOW_ASSET + _loc5_, _loc5_, {_x: nextX, _y: nextY});
         _loc4_.label.text = 1 + _loc9_[_loc8_];
         _loc6_ = this.getNextHighestDepth();
         _loc7_ = this.attachMovie("PlatformHit", "PlatformHit" + _loc6_, _loc6_, {_width: WINDOW_WIDTH, _x: nextX + WINDOW_WIDTH * 0.5, _y: nextY + WINDOW_HEIGHT - 42});
         _loc7_._visible = false;
         mWindows[TOTAL_ROWS].push(_loc4_);
      }
   }
   _loc5_ = bgVector.getNextHighestDepth();
   bgVector.attachMovie(BASE_ASSET, BASE_ASSET + _loc5_, _loc5_, {_x: 0, _y: BUILDING_HEIGHT - 380});
}
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
var TOTAL_ROWS = 32;
var TOTAL_COLUMNS = 3;
var BUILDING_WIDTH = 640;
var BUILDING_HEIGHT = 7500;
var WINDOW_WIDTH = 100;
var WINDOW_HEIGHT = 200;
var INIT_X = 0;
var INIT_Y = 0;
var WINDOW_ASSET = "window";
var BASE_ASSET = "buildingBase";
var BRICK_ASSET = "bricks";
var BAD_WINDOW_ASSET = "window_bad";
var PLATFORM_ASSET = "landingPlatform";
var SNOWBALL_ASSET = "snowBall";
var DROPPER_ASSETS;
var BRICK_HEIGHT = 500;
var BASE_Y_OFFSET = 100;
var WINDOW_UPDATE_RATE = 2200;
var MAX_SNOWBALLS = 10;
var GRAVITY = 0.45;
var mWindows;
var mDroppers;
var mSnowBalls;
var mDebugText;
var mWindowDistanceX;
var mWindowDistanceY;
var mActionWindowContainer;
var mDropperContainer;
var mFlyerContainer;
var mActiveActionWindows;
var mWindowTimer;
var mCharVincible = true;
var mPlayerRow = 0;
var mCharAlphaTimerWait = 2;
var mCharAlphaTimer = 0;
var mPyro;
var baseGround = BUILDING_HEIGHT + BASE_Y_OFFSET * 0.5;
var gravity = 1.5;
var leftLimit = 0;
var rightLimit = 640;
var upLimit = 0;
var downLimit = BUILDING_HEIGHT + BASE_Y_OFFSET;
var roomName = "Wimpy Climber";
var roomNo = 0;
startup();
var gDualWindows = false;
