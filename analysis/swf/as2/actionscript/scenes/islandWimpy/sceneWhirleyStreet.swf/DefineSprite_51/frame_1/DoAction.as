function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("WimpyLoadCheck",getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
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
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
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
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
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
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function initSnowBallThrower()
{
   mSnowballContainer = bg.createEmptyMovieClip("snowBallContainer",bg.getNextHighestDepth());
   mSnowBalls = new Array();
   mSnowParticles = new fx.Pyro(mSnowballContainer);
   mSnowballContainer.onEnterFrame = Delegate.create(this,updateSnowballs);
}
function throwSnowball(x, y)
{
   var _loc9_ = x;
   var _loc8_ = y;
   var _loc6_ = utils.Utils.getRandomNumber(85,105);
   var _loc4_ = MAX_VELOCITY_X + utils.Utils.getRandomNumber(-3,3);
   var _loc2_ = MAX_VELOCITY_Y + utils.Utils.getRandomNumber(-2,2);
   var _loc7_ = mSnowballContainer.getNextHighestDepth();
   var _loc3_;
   var _loc1_;
   if(Math.random() > 0.5)
   {
      _loc3_ = Math.abs(char._x - x);
      if(_loc3_ > MAX_RANGE)
      {
         _loc3_ = MAX_RANGE;
      }
      _loc1_ = _loc3_ / MAX_RANGE;
      if(_loc1_ < 0.35)
      {
         _loc1_ = 0.35;
      }
      _loc4_ *= _loc1_;
      _loc2_ *= _loc1_;
   }
   else
   {
      _loc4_ = utils.Utils.getRandomNumber(MIN_VELOCITY_X,MAX_VELOCITY_X);
      _loc2_ = utils.Utils.getRandomNumber(MIN_VELOCITY_Y,MAX_VELOCITY_Y);
   }
   var _loc5_ = mSnowballContainer.attachMovie(SNOWBALL_ASSET,SNOWBALL_ASSET + _loc7_,_loc7_,{_x:_loc9_,_y:_loc8_,_xscale:_loc6_,_yscale:_loc6_});
   _loc5_.velX = _loc4_;
   _loc5_.velY = _loc2_;
   mSnowBalls.push(_loc5_);
}
function removeAllSnowballs()
{
   var _loc1_ = 0;
   while(_loc1_ < mSnowBalls.length)
   {
      mSnowBalls[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   mSnowBalls = new Array();
}
function updateSnowballs()
{
   var _loc1_;
   mSnowParticles.update();
   var _loc2_ = 0;
   while(_loc2_ < mSnowBalls.length)
   {
      _loc1_ = mSnowBalls[_loc2_];
      _loc1_._x += _loc1_.velX;
      _loc1_._y += _loc1_.velY;
      _loc1_._rotation += _loc1_.velY;
      _loc1_.velY += GRAVITY;
      if(char.hit.hitTest(_loc1_))
      {
         hitReaction(_loc1_);
         removeSnowBall(_loc1_,true);
      }
      else if(_loc1_._y - char._y > 600)
      {
         removeSnowBall(_loc1_);
      }
      _loc2_ = _loc2_ + 1;
   }
}
function removeSnowBall(snowBall, explode)
{
   if(explode)
   {
      mSnowParticles.createParticleBurst(snowBall._x,snowBall._y,4,SNOW_PARTICLE,16316664,{gravity:GRAVITY});
   }
   utils.ArrayUtils.removeElement(snowBall,mSnowBalls);
   snowBall.removeMovieClip();
}
function hitReaction(target)
{
   var _loc1_ = 1;
   if(target._x < char._x)
   {
      _loc1_ = -1;
   }
   char.enemyHit(target,-2,-15,_loc1_ * 10,"splat");
}
function playClip(clip)
{
   clip.play();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([SnowballThrower1,SnowballThrower2,SnowballThrower3,SnowballThrower4]);
}
function initWimpyChars()
{
   SnowballThrower1.avatar.gotoAndPlay(22);
   SnowballThrower1.avatar.Kid01_HeadUpright.gotoAndPlay(22);
   loadSharedContent();
}
function init()
{
   if(char.avatar.checkEvent("wimpy_wonSled"))
   {
      p4.id = "dead";
      SnowballThrower1._visible = false;
      SnowballThrower2._visible = false;
      SnowballThrower3._visible = false;
      SnowballThrower4._visible = false;
   }
   else
   {
      p1.id = "dead";
      p2.id = "dead";
      p3.id = "dead";
      p5.id = "dead";
      p6.id = "dead";
      p7.id = "dead";
      p8.id = "dead";
      p9.id = "dead";
      _root.takeClick._visible = true;
      char.sayFunction = function()
      {
         startWhirleyKids();
         delete this.sayFunction;
      };
      char.clickClipTarget(speakTarget);
      speakTarget.targetFunction = function()
      {
         _root.manualSay(char,"Oh no, the Whirley Street kids!");
      };
   }
   if(char.avatar.checkItem(shovelNum))
   {
      shovel._visible = false;
   }
   else
   {
      shovel.funcName = "itemHit";
      shovel.item = shovelNum;
      shovel.id = "hit";
   }
}
function init2()
{
   char._x = 100;
}
function startWhirleyKids()
{
   var counter = 0;
   this.onEnterFrame = function()
   {
      if(counter > 10)
      {
         panChar = SnowballThrower3;
      }
      if(counter > 200)
      {
         panChar = char;
         _root.takeClick._visible = false;
         delete this.onEnterFrame;
      }
      counter++;
   };
   initSnowBallThrower();
}
baseGround = 1180;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Whirley Street";
roomNo = 430;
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
var mSnowballContainer;
var SNOWBALL_ASSET = "snowBall";
var SNOW_PARTICLE = "Snow";
var mSnowBalls;
var mSnowParticles;
var GRAVITY = 0.45;
var MIN_VELOCITY_X = -10;
var MIN_VELOCITY_Y = -5;
var MAX_VELOCITY_X = -30;
var MAX_VELOCITY_Y = -20;
var MAX_RANGE = 2000;
var MAX_RANGE = 500;
var GRAVITY = 0.45;
var MIN_VELOCITY_X = -10;
var MIN_VELOCITY_Y = -5;
var MAX_VELOCITY_X = -30;
var MAX_VELOCITY_Y = -5;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
isOutdoor = true;
_root.loadSceneChars(0);
