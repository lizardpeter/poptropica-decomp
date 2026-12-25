function initGame()
{
   time = 0;
   control.hearts._x = 458;
   livesLeft = 5;
   horseArray[0].avatar.Head.Face.gotoAndStop(1);
   horseArray[1].avatar.Head.Face.gotoAndStop(1);
   horseArray[2].avatar.Head.Face.gotoAndStop(1);
   horseArray[3].avatar.Head.Face.gotoAndStop(1);
   horseArray[4].avatar.Head.Face.gotoAndStop(1);
   banditArray[0]._x = -250;
   banditArray[1]._x = -250;
   banditArray[2]._x = -250;
   banditArray[3]._x = -250;
   banditArray[4]._x = -250;
   pistol.onEnterFrame = pistolOnEF;
   bulletReady = true;
   focusCP = false;
   reload._visible = false;
   control.timer.dial._rotation = 0;
   bulletsLeft = 5;
   control.bulletsLeft._x = 329;
   gameStatus = "GameStart";
   timerStarted = true;
   pistol._visible = true;
   crosshairs1._visible = true;
   control.cCarbonate.ccBar._width = 200;
   ccRemaining = 100;
   ccShield._visible = false;
   startBandits();
}
function pistolOnEF()
{
   var _loc8_ = _xmouse - this._x;
   var _loc6_ = _ymouse - this._y;
   var _loc7_ = Math.atan2(_loc6_, _loc8_);
   this._rotation = _loc7_ * 180 / 3.141592653589793;
   var _loc5_ = (_xmouse - this._x) * (followEase / 4);
   this._x += _loc5_;
   this._y = pistolStartY + _ymouse / 400 * 100;
   if(this._y < pistolStartY + 20)
   {
      this._y = pistolStartY + 20;
   }
   var _loc4_ = _xmouse - gameCenter;
   var _loc2_ = 0 - (-90 - this._rotation);
   var _loc3_ = false;
   if(_loc2_ > 0)
   {
      _loc3_ = true;
   }
   else
   {
      _loc3_ = false;
   }
   _loc2_ = Math.abs(_loc2_ / 7);
   if(_loc3_ == true && _loc4_ > 0)
   {
      train._x -= _loc4_ * scrollSpeed * _loc2_;
   }
   else if(_loc3_ == false && _loc4_ < 0)
   {
      train._x -= _loc4_ * scrollSpeed * _loc2_;
   }
   if(train._x > 0)
   {
      train._x = 0;
   }
   if(train._x < 0 - (train._width - 640))
   {
      train._x = 0 - (train._width - 640);
   }
   bulletTargetContainer._x = train._x + 320;
   xOffset = train._x + 320;
   banditHolder._x = xOffset * 0.45;
   checkTargets();
   crosshairs1._x = _xmouse;
   crosshairs1._y = _ymouse;
   if(!gamePaused)
   {
      time += timerNum;
      control.timer.dial._rotation = time;
      if(time > 360)
      {
         gameStatus = "LevelWon";
         gameOver();
         control.timer._rotation = 0;
      }
   }
   else if(ccRemaining > 0)
   {
      ccRemaining -= 0.5;
      control.cCarbonate.ccBar._width = ccRemaining * 2;
   }
   else
   {
      ccRemaining = 0;
      control.cCarbonate.ccBar._width = 0;
      pauseGame();
   }
   if(livesLeft == 0)
   {
      trainHijacked();
   }
}
function pauseGame()
{
   if(gamePaused)
   {
      com.greensock.TweenMax.resumeAll();
      ccShield._visible = false;
      gamePaused = false;
      startBandits();
      horseArray[0].char.avatar.play();
      horseArray[1].char.avatar.play();
      horseArray[2].char.avatar.play();
      horseArray[3].char.avatar.play();
      horseArray[4].char.avatar.play();
      horseArray[0].avatar.play();
      horseArray[1].avatar.play();
      horseArray[2].avatar.play();
      horseArray[3].avatar.play();
      horseArray[4].avatar.play();
   }
   else
   {
      com.greensock.TweenMax.pauseAll();
      ccShield._visible = true;
      gamePaused = true;
      IntervalManager.clearInterval("banditInterval");
      horseArray[0].char.avatar.stop();
      horseArray[1].char.avatar.stop();
      horseArray[2].char.avatar.stop();
      horseArray[3].char.avatar.stop();
      horseArray[4].char.avatar.stop();
      horseArray[0].avatar.stop();
      horseArray[1].avatar.stop();
      horseArray[2].avatar.stop();
      horseArray[3].avatar.stop();
      horseArray[4].avatar.stop();
   }
}
function fire() /*: 12 */
{
   if(gamePaused)
   {
      pauseGame();
   }
   bulletTargetContainer.attachMovie("mc_bullet", "bullet" + bNum, bulletTargetContainer.getNextHighestDepth());
   bulletArray.push(bulletTargetContainer["bullet" + bNum]);
   var bullet = bulletTargetContainer["bullet" + bNum];
   var _loc4_ = {x: pistol.bulletPoint._x, y: pistol.bulletPoint._y};
   pistol.localToGlobal(_loc4_);
   bulletTargetContainer["bullet" + bNum]._x = _loc4_.x - _root._x - bulletTargetContainer._x;
   bulletTargetContainer["bullet" + bNum]._y = _loc4_.y - _root._y;
   var _loc5_ = bulletTargetContainer.attachMovie("Dust", "dust" + bulletTargetContainer.getNextHighestDepth(), bulletTargetContainer.getNextHighestDepth());
   _loc5_._x = _loc4_.x - _root._x - bulletTargetContainer._x;
   _loc5_._y = _loc4_.y - _root._y - 20;
   _loc5_._xscale = _loc5_._yscale = 160;
   bullet.tx = _xmouse - bulletTargetContainer._x + (_xmouse - bullet._x - bulletTargetContainer._x) * 0.5;
   bullet.ty = _ymouse - 10;
   bullet.yoffset = 0;
   bullet.xoffset = 0;
   bulletTargetContainer["bullet" + bNum].onEnterFrame = function()
   {
      var _loc4_ = (bullet.tx - this._x) * bulletEase;
      var _loc3_ = (bullet.ty - this._y) * bulletEase;
      this._x += _loc4_;
      this._y += _loc3_ + bullet.yoffset;
      this._yscale -= 10;
      this._xscale -= 10;
      bullet.yoffset += 0.25;
      if(this._xscale < 10)
      {
         delete this.onEnterFrame;
         for(_loc2_ = 0; _loc2_ < bulletArray.length; _loc2_++)
         {
            if(bulletArray[_loc2_] == this)
            {
               bulletArray.splice(_loc2_, 1);
            }
         }
         this.removeMovieClip();
         bulletReady = true;
      }
   };
   bNum++;
   bulletsLeft--;
   control.bulletsLeft._x -= 30;
   if(bulletsLeft == 0)
   {
      reload._visible = true;
   }
   pistol.spudGun._x -= 60;
   com.greensock.TweenLite.to(pistol.spudGun, 0.5, {_x: -19, delay: 0, ease: com.greensock.easing.Quad.easeOut});
}
function checkTargets() /*: 10 */
{
   for(var _loc6_ = 0; _loc6_ < banditArray.length; _loc6_++)
   {
      if(banditArray[_loc6_].moving)
      {
         _loc5_ = banditArray[_loc6_];
         for(_loc3_ = 0; _loc3_ < bulletArray.length; _loc3_++)
         {
            if(bulletArray[_loc3_]._xscale < _loc5_._xscale - 10 && bulletArray[_loc3_]._xscale > _loc5_._xscale - 40)
            {
               if(_loc5_.hitTest(bulletArray[_loc3_]._x + _root._x + bulletTargetContainer._x, bulletArray[_loc3_]._y + _root._y, true))
               {
                  delete bulletArray[_loc3_].onEnterFrame;
                  bulletArray[_loc3_].removeMovieClip();
                  bulletArray.splice(_loc3_, 1);
                  banditHit(_loc5_);
                  bulletReady = true;
               }
            }
         }
      }
   }
   for(var _loc4_ = 0; _loc4_ < bulletArray.length; _loc4_++)
   {
      if(bulletArray[_loc4_]._xscale < 70 && bulletArray[_loc4_]._xscale > 20)
      {
         if(train.hit.hitTest(bulletArray[_loc4_]._x + _root._x + bulletTargetContainer._x, bulletArray[_loc4_]._y + _root._y, true))
         {
            delete bulletArray[_loc4_].onEnterFrame;
            _loc7_ = {x: bulletArray[_loc4_]._x + _root._x + bulletTargetContainer._x, y: bulletArray[_loc4_]._y + _root._y};
            train.art.globalToLocal(_loc7_);
            train.art.attachMovie("mc_hitMark", "hitMark" + hmNum, train.art.getNextHighestDepth());
            hitsArray.push(this["hitMark" + hmNum]);
            train.art["hitMark" + hmNum]._x = _loc7_.x;
            train.art["hitMark" + hmNum]._y = _loc7_.y;
            bulletArray[_loc4_].removeMovieClip();
            bulletArray.splice(_loc4_, 1);
            hmNum++;
            bulletReady = true;
         }
      }
   }
}
function startBandits()
{
   IntervalManager.setTimeout("banditInterval", this, "aquireBandit", randRange(3000, 7000));
}
function aquireBandit() /*: 3 */
{
   this.onEnterFrame = function()
   {
      var _loc2_ = randRange(0, banditArray.length - 1);
      if(!banditArray[_loc2_].moving)
      {
         moveBandit(banditArray[_loc2_]);
         startBandits();
         delete this.onEnterFrame;
      }
   };
}
function moveBandit(bandit) /*: 6 1 */
{
   bandit._x = -250;
   bandit.moving = true;
   bandit._xscale = bandit._yscale = randRange(50, 80);
   bandit._y = 200 + bandit._yscale * 3;
   com.greensock.TweenMax.to(bandit, randRange(7, 11), {_x: 1200, delay: 0.5, ease: com.greensock.easing.Quad.easeOut, onComplete: trainHijacked});
   bandit.dlay = randRange(0, 45);
   bandit.counter = 0;
   bandit.onEnterFrame = banditOnEF;
}
function banditOnEF() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   this.localToGlobal(_loc2_);
   if(_loc2_.x > 200)
   {
      if(!this.hasShot)
      {
         if(!gamePaused)
         {
            if(this.counter >= this.dlay)
            {
               this.horse.char.action("frontAim");
               this.counter = 0;
               this.dlay = 30;
               this.onEnterFrame = function()
               {
                  if(!gamePaused)
                  {
                     if(this.counter >= this.dlay)
                     {
                        this.horse.char.action("frontFire");
                        hitMe();
                        this.onEnterFrame = function()
                        {
                           if(this.horse.char.charState == null)
                           {
                              this.horse.char.action("ride");
                              this.horse.char.avatar.head.eyes.pupils.gotoAndStop("front");
                              delete this.onEnterFrame;
                           }
                        };
                     }
                     this.counter++;
                  }
               };
            }
            this.counter++;
         }
      }
   }
}
function banditHit(bandit) /*: 12 1 */
{
   var _loc2_ = undefined;
   _loc2_ = 1;
   bandit.counter = 0;
   delete bandit.onEnterFrame;
   com.greensock.TweenMax.to(bandit, 2, {_x: -250, delay: 0, ease: com.greensock.easing.Quad.easeOut, onComplete: setMovingFalse, onCompleteParams: [bandit]});
   bandit.counter = 0;
   com.greensock.TweenLite.to(bandit, 0.05, {colorMatrixFilter: {colorize: 16711680, amount: _loc2_}, delay: 0, ease: com.greensock.easing.Quad.easeOut, overwrite: 0});
   com.greensock.TweenLite.to(bandit, 0.05, {colorMatrixFilter: {colorize: 16711680, amount: 0}, delay: 0.05, ease: com.greensock.easing.Quad.easeOut, overwrite: 0});
}
function setMovingFalse(bandit)
{
   bandit.moving = false;
   bandit.horse.char.action("ride");
   bandit.horse.char.avatar.head.eyes.pupils.gotoAndStop("front");
}
function hitMe()
{
   livesLeft--;
   control.hearts._x += 35;
   hitColor.gotoAndPlay(2);
}
function trainHijacked()
{
   gameStatus = "LevelLost";
   gameOver();
}
function gameOver() /*: 8 */
{
   IntervalManager.clearInterval("banditInterval");
   ccShield._visible = false;
   delete pistol.onEnterFrame;
   bulletReady = false;
   pistol._visible = false;
   crosshairs1._visible = false;
   reload._visible = false;
   if(gameStatus == "LevelWon")
   {
      for(_loc2_ = 0; _loc2_ < banditArray.length; _loc2_++)
      {
         if(banditArray[_loc2_].moving)
         {
            delete banditArray[_loc2_].onEnterFrame;
            com.greensock.TweenMax.to(banditArray[_loc2_], 2, {_x: -250, delay: 0, ease: com.greensock.easing.Quad.easeOut, onComplete: setMovingFalse, onCompleteParams: [banditArray[_loc2_]]});
         }
      }
   }
   else
   {
      for(_loc2_ = 0; _loc2_ < banditArray.length; _loc2_++)
      {
         delete banditArray[_loc2_].onEnterFrame;
         banditArray[_loc2_].moving = false;
         if(banditArray[_loc2_].hits > 0)
         {
            banditArray[_loc2_].hits = 0;
         }
         _root.trc(banditArray[_loc2_].hits);
      }
   }
   com.greensock.TweenMax.killAll();
   titleCardIn();
}
function titleCardIn() /*: 6 */
{
   bulletReady = false;
   titleCardOn = true;
   titleCard._visible = true;
   titleCard.start_btn._visible = true;
   titleCard.tryAgain._visible = false;
   if(gameStatus == "GameStart")
   {
      currentTitleCard = titleCard;
      com.greensock.TweenMax.to(titleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut});
      com.greensock.TweenMax.to(gameBlock, 1, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
   }
   else if(gameStatus == "LevelWon")
   {
      _root.popupClose.btnClose._visible = false;
      currentTitleCard = winSign;
      com.greensock.TweenMax.to(winSign, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut});
      com.greensock.TweenMax.to(gameBlock, 0.5, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
   else if(gameStatus == "LevelLost")
   {
      currentTitleCard = lostSign;
      com.greensock.TweenMax.to(currentTitleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut});
      com.greensock.TweenMax.to(gameBlock, 0.5, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
}
function removeTitleCard() /*: 7 */
{
   com.greensock.TweenMax.to(currentTitleCard, 0.5, {_y: -500, delay: 0, ease: com.greensock.easing.Back.easeIn, onComplete: titleCardOff});
   com.greensock.TweenMax.to(gameBlock, 0.5, {_alpha: 0, delay: 0, ease: com.greensock.easing.Quad.easeOut});
   for(var _loc1_ = 0; _loc1_ < hitsArray.length; _loc1_++)
   {
      hitsArray[_loc1_].removeMovieClip();
   }
}
function titleCardOff()
{
   titleCard._visible = false;
   titleCardOn = false;
   _root.pointer._visible = false;
   initGame();
}
function instructionsOff()
{
   titleCard.instructions._visible = false;
   Mouse.addListener(mouseListener);
   removeTitleCard();
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
com.greensock.plugins.TweenPlugin.activate([com.greensock.plugins.EndArrayPlugin, com.greensock.plugins.ColorMatrixFilterPlugin]);
var followEase = 0.2;
var bulletEase = 0.6;
var bNum = 1;
var hmNum = 1;
var pistolStartY = 500;
var scrollSpeed = 0.02;
var gameCenter = 320;
var bulletReady = false;
var focusCP = false;
var bulletsLeft = 5;
var bulletArray = new Array();
var hitsArray = new Array();
var timerNum = 0.1935483870967742;
var time = 0;
var currLevel = 1;
var gameStatus = "GameStart";
var titleCardOn = false;
var currTarget;
var banditArray = [banditHolder.hHolder1, banditHolder.hHolder2, banditHolder.hHolder3, banditHolder.hHolder4, banditHolder.hHolder5];
var xOffset = 0;
var currentTitleCard = titleCard;
var bgSpeed = 8;
var livesLeft = 5;
var gamePaused = false;
var ccRemaining = 100;
var bgOffset = 0;
this.attachMovie("hitColor", "hitColor", 6000);
hitColor.blendMode = "multiply";
this.attachMovie("ccShield", "ccShield", 250);
ccShield._visible = false;
this.createEmptyMovieClip("bulletTargetContainer", 300);
this.attachMovie("mc_pistol", "pistol", 1150);
pistol._y = 1000;
pistol._visible = false;
this.attachMovie("mc_crosshairs1", "crosshairs1", 1100);
crosshairs1._visible = false;
crosshairs1._y = 1000;
this.attachMovie("reload", "reload", 1200);
reload._visible = false;
this.attachMovie("controlPanel", "control", 1000);
control._x = 0;
control._y = -8;
for(var i = 0; i < banditArray.length; i++)
{
   banditArray[i].moving = false;
}
train._visible = true;
bg1._visible = true;
bg2._visible = true;
bg1.onEnterFrame = function()
{
   if(!gamePaused)
   {
      bg1._x -= bgSpeed;
      bg2._x -= bgSpeed;
      if(bg1._x < -bg1._width)
      {
         bg1._x = bg2._x + bg2._width;
      }
      if(bg2._x < -bg2._width)
      {
         bg2._x = bg1._x + bg1._width;
      }
   }
};
if(_root.avatar.checkItem(272))
{
   if(Key._listeners.length == 2)
   {
      Key.removeListener(Key._listeners[1]);
   }
   var keyList = new Object();
   keyList.onKeyDown = function()
   {
      var _loc1_ = Key.getCode();
      if(_loc1_ == 32)
      {
         if(ccRemaining >= 1)
         {
            pauseGame();
         }
      }
   };
   Key.addListener(keyList);
   control.cCarbonate._visible = true;
}
else
{
   control.cCarbonate._visible = false;
}
var mouseListener = new Object();
mouseListener.onMouseDown = function()
{
   if(bulletReady == true && focusCP == false)
   {
      if(bulletsLeft > 0)
      {
         fire();
         bulletReady = false;
      }
   }
};
titleCard.start_btn.onRelease = function()
{
   removeTitleCard();
};
titleCard.tryAgain.onRelease = function()
{
   removeTitleCard();
};
titleCard.instructions.continueBtn.onRelease = function() /*: 5 */
{
   com.greensock.TweenMax.to(titleCard, 0.5, {_y: -500, delay: 0, ease: com.greensock.easing.Back.easeIn, onComplete: instructionsOff});
};
titleCard.tryAgain.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
titleCard.tryAgain.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
titleCard.start_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
titleCard.start_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
titleCard.instructions.continueBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
titleCard.instructions.continueBtn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
lostSign.retry_btn.onRelease = function()
{
   removeTitleCard();
};
lostSign.retry_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
lostSign.retry_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
lostSign.close_btn.onRelease = function()
{
   Key.removeListener(keyList);
   _root.camera.scene.loseRobbery();
};
lostSign.close_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
lostSign.close_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
winSign.close_btn.onRelease = function()
{
   Key.removeListener(keyList);
   _root.camera.scene.winRobbery();
};
winSign.close_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
winSign.close_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
titleCardIn();
train.onRollOver = function()
{
   if(titleCardOn)
   {
      _root.pointer._visible = true;
   }
   else
   {
      _root.pointer._visible = false;
      crosshairs1._visible = true;
   }
};
train.onRollOut = function()
{
   _root.pointer._visible = true;
   crosshairs1._visible = false;
};
control.reload.onRollOver = function()
{
   if(!titleCardOn)
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
      _root.pointer._visible = true;
      crosshairs1._visible = false;
      focusCP = true;
   }
};
control.reload.onRollOut = control.reload.onReleaseOutside = function()
{
   if(!titleCardOn)
   {
      _root.pointer._visible = false;
      _root.pointer.gotoAndStop("arrow");
      crosshairs1._visible = true;
      focusCP = false;
   }
};
control.reload.onPress = function()
{
   if(!titleCardOn)
   {
      bulletsLeft = 5;
      control.bulletsLeft._x = 329;
      bulletReady = true;
      reload._visible = false;
   }
};
