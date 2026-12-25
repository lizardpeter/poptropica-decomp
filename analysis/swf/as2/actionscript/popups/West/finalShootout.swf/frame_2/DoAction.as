function init()
{
   pistol.onEnterFrame = pistolOnEF;
   control.hearts._x = 458;
   livesLeft = 5;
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
   var _loc1_ = 0;
   while(_loc1_ < targetArray.length)
   {
      targetArray[_loc1_].gotoAndStop(1);
      targetArray[_loc1_].struck = false;
      _loc1_ = _loc1_ + 1;
   }
   _loc1_ = 0;
   while(_loc1_ < hitsArray.length)
   {
      hitsArray[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
   npc1._rotation++;
   npc2._rotation++;
   npc3._rotation++;
   npc4._rotation++;
   npc5._rotation++;
   npc1._x = npc2._x = npc3._x = npc4._x = npc5._x = -6.1;
   npc1._xscale = npc2._xscale = npc3._xscale = npc4._xscale = npc5._xscale = 100;
   npc1.shooting = npc2.shooting = npc3.shooting = npc4.shooting = npc5.shooting = false;
   npc1.hidden = npc2.hidden = npc3.hidden = npc4.hidden = npc5.hidden = true;
   npc1.charState = npc2.charState = npc3.charState = npc4.charState = npc5.charState = null;
   npc1.dazed = npc2.dazed = npc3.dazed = npc4.dazed = npc5.dazed = false;
   npc1._parent.stars.gotoAndStop(1);
   npc2._parent.stars.gotoAndStop(1);
   npc3._parent.stars.gotoAndStop(1);
   npc4._parent.stars.gotoAndStop(1);
   npc5._parent.stars.gotoAndStop(1);
   ccRemaining = 100;
   control.cCarbonate.ccBar._width = 200;
}
function pistolOnEF()
{
   var _loc8_ = _xmouse - this._x;
   var _loc6_ = _ymouse - this._y;
   var _loc7_ = Math.atan2(_loc6_,_loc8_);
   this._rotation = _loc7_ * 180 / 3.141592653589793;
   var _loc5_ = (_xmouse - this._x) * (followEase / 4);
   this._x += _loc5_;
   this._y = pistolStartY + _ymouse / 400 * 100;
   if(this._y < pistolStartY + 20)
   {
      this._y = pistolStartY + 20;
   }
   var _loc4_ = _xmouse - gameCenter;
   var _loc2_ = - (-90 - this._rotation);
   var _loc3_ = false;
   if(_loc2_ > 0)
   {
      _loc3_ = true;
   }
   else
   {
      _loc3_ = false;
   }
   _loc2_ = Math.abs(_loc2_ / 10);
   if(_loc3_ == true && _loc4_ > 0)
   {
      world._x -= _loc4_ * scrollSpeed * _loc2_;
   }
   else if(_loc3_ == false && _loc4_ < 0)
   {
      world._x -= _loc4_ * scrollSpeed * _loc2_;
   }
   if(world._x > 0)
   {
      world._x = 0;
   }
   if(world._x < - (world.bg._width - 640))
   {
      world._x = - (world.bg._width - 640);
   }
   bulletTargetContainer._x = world._x + 320;
   xOffset = world._x + 320;
   crosshairs1._x = _xmouse;
   crosshairs1._y = _ymouse;
   if(!gamePaused)
   {
      if(npc1.charState == null)
      {
         npc1.action("standStart");
         npc1.avatar.head.eyes.pupils.gotoAndStop("front");
         com.greensock.TweenLite.to(npc1,0.2,{_rotation:-179,delay:0,ease:com.greensock.easing.Quad.easeOut});
      }
      if(npc2.charState == null)
      {
         npc2.action("standStart");
         npc2.avatar.head.eyes.pupils.gotoAndStop("front");
         com.greensock.TweenLite.to(npc2,0.2,{_rotation:-179,delay:0,ease:com.greensock.easing.Quad.easeOut});
      }
      if(npc3.charState == null)
      {
         npc3.action("standStart");
         npc3.avatar.head.eyes.pupils.gotoAndStop("front");
         com.greensock.TweenLite.to(npc3,0.2,{_rotation:-179,delay:0,ease:com.greensock.easing.Quad.easeOut});
      }
      if(npc4.charState == null)
      {
         npc4.action("standStart");
         npc4.avatar.head.eyes.pupils.gotoAndStop("front");
         com.greensock.TweenLite.to(npc4,0.2,{_rotation:-179,delay:0,ease:com.greensock.easing.Quad.easeOut});
      }
      if(npc5.charState == null)
      {
         npc5.action("standStart");
         npc5.avatar.head.eyes.pupils.gotoAndStop("front");
         com.greensock.TweenLite.to(npc5,0.2,{_rotation:-179,delay:0,ease:com.greensock.easing.Quad.easeOut});
      }
      if(npc1.hidden)
      {
         if(world._x < -1300)
         {
            if(!npc1On)
            {
               npcOut(npc1);
            }
            npc1On = true;
         }
         else
         {
            if(npc1On)
            {
               npcIn(npc1);
            }
            npc1On = false;
         }
      }
      if(npc2.hidden)
      {
         if(world._x > -1447 && world._x < -837)
         {
            if(!npc2On)
            {
               npcOut(npc2);
            }
            npc2On = true;
         }
         else
         {
            if(npc2On)
            {
               npcIn(npc2);
            }
            npc2On = false;
         }
      }
      if(npc3.hidden)
      {
         if(world._x > -128)
         {
            if(!npc3On)
            {
               npcOut(npc3);
            }
            npc3On = true;
         }
         else
         {
            if(npc3On)
            {
               npcIn(npc3);
            }
            npc3On = false;
         }
      }
      if(npc4.hidden)
      {
         if(world._x > -725 && world._x < -100)
         {
            if(!npc4On)
            {
               npcOut(npc4);
            }
            npc4On = true;
         }
         else
         {
            if(npc4On)
            {
               npcIn(npc4);
            }
            npc4On = false;
         }
      }
      if(npc5.hidden)
      {
         if(world._x > -1000 && world._x < -352)
         {
            if(!npc5On)
            {
               npcOut(npc5);
            }
            npc5On = true;
         }
         else
         {
            if(npc5On)
            {
               npcIn(npc5);
            }
            npc5On = false;
         }
      }
      if(livesLeft == 0)
      {
         gameStatus = "LevelLost";
         gameOver();
      }
      if(npc1.dazed && npc2.dazed && npc3.dazed && npc5.dazed)
      {
         endGame();
      }
   }
   if(gamePaused)
   {
      if(ccRemaining > 0)
      {
         ccRemaining -= 0.5;
         control.cCarbonate.ccBar._width = ccRemaining * 2;
      }
      else
      {
         ccRemaining = 0;
         control.cCarbonate.ccBar._width = 0;
         gamePaused = false;
         ccShield._visible = false;
      }
   }
   checkTargets();
}
function endGame()
{
   delete pistol.onEnterFrame;
   delete world.onRollOver;
   reload._visible = false;
   pistol._visible = false;
   crosshairs1._visible = false;
   com.greensock.TweenLite.to(world,0.5,{_x:-370,delay:0,ease:com.greensock.easing.Quad.easeOut,onComplete:exitMustachio});
}
function exitMustachio()
{
   npc4.coordinates.x = 20;
   npc4.coordinates.y = 0;
   npc4.localToGlobal(npc4.coordinates);
   npc4.talkHeight = 120;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   _root.manualSay(npc4,"You\'ll never take me, Marshal.");
   npc4.sayFunction = function()
   {
      npc4.action("run");
      com.greensock.TweenLite.to(npc4,5,{_x:1428,delay:0,ease:com.greensock.easing.Quad.easeOut});
      com.greensock.TweenLite.to(world,5,{_x:-1400,delay:0,ease:com.greensock.easing.Quad.easeOut,onComplete:closeGame});
      world.door.play();
   };
}
function closeGame()
{
   Key.removeListener(keyList);
   _root.camera.scene.winShootout();
}
function npcOut(npc)
{
   rotTarget = -140;
   com.greensock.TweenLite.to(npc,0.2,{_rotation:rotTarget,delay:0,ease:com.greensock.easing.Quad.easeOut});
   npc.action("frontAim");
   var counter = 0;
   var delay = randRange(20,60);
   npc.onEnterFrame = function()
   {
      var _loc3_;
      if(!gamePaused)
      {
         counter++;
         if(counter > delay)
         {
            npc.action("frontFire");
            livesLeft--;
            hitme();
            control.hearts._x += 35;
            delete this.onEnterFrame;
         }
         _loc3_ = {x:npc._x,y:npc._y};
         npc.localToGlobal(_loc3_);
         if(Math.abs(_xmouse - (_loc3_.x - _root._x)) < 100 && shotFired == true)
         {
            npc.action("standStart");
            npc3.avatar.head.eyes.pupils.gotoAndStop("front");
            com.greensock.TweenLite.to(npc,0.2,{_rotation:-179,delay:0,ease:com.greensock.easing.Quad.easeOut});
            delete this.onEnterFrame;
         }
      }
   };
}
function npcIn(npc)
{
   delete npc.onEnterFrame;
   rotTarget = -179;
   npc.action("standStart");
   npc3.avatar.head.eyes.pupils.gotoAndStop("front");
   com.greensock.TweenLite.to(npc,0.2,{_rotation:rotTarget,delay:0,ease:com.greensock.easing.Quad.easeOut});
}
function pauseGame()
{
   var _loc1_;
   if(ccRemaining >= 1)
   {
      if(gamePaused)
      {
         ccShield._visible = false;
         gamePaused = false;
         npc1.avatar.play();
         npc2.avatar.play();
         npc3.avatar.play();
         npc4.avatar.play();
         npc5.avatar.play();
         _loc1_ = 0;
         while(_loc1_ < targetArray.length)
         {
            if(targetArray[_loc1_]._currentframe != 1 && targetArray[_loc1_]._currentframe != targetArray[_loc1_]._totalframes)
            {
               targetArray[_loc1_].play();
            }
            _loc1_ = _loc1_ + 1;
         }
      }
      else
      {
         ccShield._visible = true;
         gamePaused = true;
         npc1.avatar.stop();
         npc2.avatar.stop();
         npc3.avatar.stop();
         npc4.avatar.stop();
         npc5.avatar.stop();
         _loc1_ = 0;
         while(_loc1_ < targetArray.length)
         {
            targetArray[_loc1_].stop();
            _loc1_ = _loc1_ + 1;
         }
      }
   }
}
function fire()
{
   if(gamePaused)
   {
      pauseGame();
   }
   shotFired = true;
   bulletTargetContainer.attachMovie("mc_bullet","bullet" + bNum,bulletTargetContainer.getNextHighestDepth());
   bulletArray.push(bulletTargetContainer["bullet" + bNum]);
   var bullet = bulletTargetContainer["bullet" + bNum];
   var _loc4_ = {x:pistol.bulletPoint._x,y:pistol.bulletPoint._y};
   pistol.localToGlobal(_loc4_);
   bulletTargetContainer["bullet" + bNum]._x = _loc4_.x - _root._x - bulletTargetContainer._x;
   bulletTargetContainer["bullet" + bNum]._y = _loc4_.y - _root._y;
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
      this._yscale -= 8;
      this._xscale -= 8;
      bullet.yoffset += 0.25;
      if(this._xscale < 80)
      {
         shotFired = false;
      }
      var _loc2_;
      if(this._xscale < 10)
      {
         delete this.onEnterFrame;
         _loc2_ = 0;
         while(_loc2_ < bulletArray.length)
         {
            if(bulletArray[_loc2_] == this)
            {
               bulletArray.splice(_loc2_,1);
            }
            _loc2_ = _loc2_ + 1;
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
}
function npcFinal(npc)
{
   var _loc5_ = npc._x;
   var maxX = npc._x + 250;
   var minX = npc._x + 50;
   npc.action("walk");
   npc.shooting = false;
   npc.facing = "right";
   npc._rotation = -179;
   var counter = 0;
   var shootCount = 0;
   var delay = randRange(60,140);
   npc.onEnterFrame = function()
   {
      var _loc3_;
      var _loc4_;
      if(!gamePaused)
      {
         if(!npc.shooting)
         {
            counter++;
            if(npc.facing == "right")
            {
               if(npc._x < maxX)
               {
                  npc._x += npcSpeed;
               }
               else
               {
                  npc._xscale *= -1;
                  npc.facing = "left";
               }
            }
            else if(npc._x > minX)
            {
               npc._x -= npcSpeed;
            }
            else
            {
               npc._xscale *= -1;
               npc.facing = "right";
            }
         }
         else
         {
            shootCount++;
            if(shootCount >= 30)
            {
               npc.action("frontFire");
               livesLeft--;
               control.hearts._x += 35;
               shootCount -= 3000;
               hitme();
            }
            if(npc.charState == null)
            {
               npc.action("walk");
               npc.shooting = false;
               shootCount = 0;
               counter = 0;
            }
         }
         if(counter >= delay)
         {
            counter = 0;
            npc.action("frontAim");
            npc.shooting = true;
         }
         _loc3_ = 0;
         while(_loc3_ < bulletArray.length)
         {
            if(bulletArray[_loc3_]._xscale < 80 && bulletArray[_loc3_]._xscale > 70)
            {
               _loc4_ = npc;
               if(_loc4_.hitTest(bulletArray[_loc3_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc3_]._y + _root._y,true))
               {
                  delete bulletArray[_loc3_].onEnterFrame;
                  bulletArray[_loc3_].removeMovieClip();
                  bulletArray.splice(_loc3_,1);
                  bulletReady = true;
                  npc.avatar.head.eyes.pupils.gotoAndStop(1);
                  npc.avatar.head.eyes.gotoAndStop("closed");
                  npc.action("sitSleep");
                  npc._parent.stars._x = npc._x - 30;
                  npc._parent.stars.gotoAndStop(2);
                  npc.dazed = true;
                  delete this.onEnterFrame;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
      }
   };
}
function hitme()
{
   com.greensock.TweenLite.to(hitColor,0.08,{_alpha:70,delay:0,ease:com.greensock.easing.Quad.easeOut});
   com.greensock.TweenLite.to(hitColor,0.08,{_alpha:0,delay:0.08,ease:com.greensock.easing.Quad.easeOut,overwrite:0});
}
function checkTargets()
{
   var _loc2_ = 0;
   var _loc4_;
   var _loc5_;
   var _loc3_;
   while(_loc2_ < bulletArray.length)
   {
      if(bulletArray[_loc2_]._xscale < 70 && bulletArray[_loc2_]._xscale > 60)
      {
         _loc4_ = world.fgVector;
         if(_loc4_.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
         {
            delete bulletArray[_loc2_].onEnterFrame;
            _loc5_ = {x:bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,y:bulletArray[_loc2_]._y + _root._y};
            _loc4_.globalToLocal(_loc5_);
            _loc4_.attachMovie("mc_hitMark","hitMark" + hmNum,_loc4_.getNextHighestDepth());
            _loc4_["hitMark" + hmNum]._xscale = _loc4_["hitMark" + hmNum]._yscale = 80;
            hitsArray.push(_loc4_["hitMark" + hmNum]);
            _loc4_["hitMark" + hmNum]._x = _loc5_.x;
            _loc4_["hitMark" + hmNum]._y = _loc5_.y;
            bulletArray[_loc2_].removeMovieClip();
            bulletArray.splice(_loc2_,1);
            hmNum++;
            bulletReady = true;
         }
      }
      else if(bulletArray[_loc2_]._xscale < 60 && bulletArray[_loc2_]._xscale > 50)
      {
         _loc4_ = world.mgVector;
         if(_loc4_.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
         {
            delete bulletArray[_loc2_].onEnterFrame;
            _loc5_ = {x:bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,y:bulletArray[_loc2_]._y + _root._y};
            _loc4_.globalToLocal(_loc5_);
            _loc4_.attachMovie("mc_hitMark","hitMark" + hmNum,_loc4_.getNextHighestDepth());
            _loc4_["hitMark" + hmNum]._xscale = _loc4_["hitMark" + hmNum]._yscale = 70;
            hitsArray.push(_loc4_["hitMark" + hmNum]);
            _loc4_["hitMark" + hmNum]._x = _loc5_.x;
            _loc4_["hitMark" + hmNum]._y = _loc5_.y;
            bulletArray[_loc2_].removeMovieClip();
            bulletArray.splice(_loc2_,1);
            hmNum++;
            bulletReady = true;
         }
      }
      else if(bulletArray[_loc2_]._xscale < 50 && bulletArray[_loc2_]._xscale > 40)
      {
         _loc3_ = 0;
         while(_loc3_ < targetArray.length)
         {
            _loc4_ = targetArray[_loc3_];
            if(_loc4_.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
            {
               if(!_loc4_.struck)
               {
                  if(_loc4_.hit.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
                  {
                     _loc4_.play();
                     if(_loc3_ < 4)
                     {
                        _loc4_.struck = true;
                     }
                     if(_loc3_ == 4)
                     {
                        if(_loc4_.dice3.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
                        {
                           _loc4_ = targetArray[_loc3_].dice3;
                        }
                        else
                        {
                           _loc4_ = targetArray[_loc3_].dice5;
                        }
                     }
                  }
               }
               if(_loc4_.movingHit.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
               {
                  _loc4_ = targetArray[_loc3_].movingHit;
               }
               delete bulletArray[_loc2_].onEnterFrame;
               _loc5_ = {x:bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,y:bulletArray[_loc2_]._y + _root._y};
               _loc4_.globalToLocal(_loc5_);
               _loc4_.attachMovie("mc_hitMark","hitMark" + hmNum,_loc4_.getNextHighestDepth());
               _loc4_["hitMark" + hmNum]._xscale = _loc4_["hitMark" + hmNum]._yscale = 60;
               hitsArray.push(_loc4_["hitMark" + hmNum]);
               _loc4_["hitMark" + hmNum]._x = _loc5_.x;
               _loc4_["hitMark" + hmNum]._y = _loc5_.y;
               bulletArray[_loc2_].removeMovieClip();
               bulletArray.splice(_loc2_,1);
               hmNum++;
               bulletReady = true;
               return undefined;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = world.bg;
         if(_loc4_.hitTest(bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,bulletArray[_loc2_]._y + _root._y,true))
         {
            delete bulletArray[_loc2_].onEnterFrame;
            _loc5_ = {x:bulletArray[_loc2_]._x + _root._x + bulletTargetContainer._x,y:bulletArray[_loc2_]._y + _root._y};
            _loc4_.globalToLocal(_loc5_);
            _loc4_.attachMovie("mc_hitMark","hitMark" + hmNum,_loc4_.getNextHighestDepth());
            _loc4_["hitMark" + hmNum]._xscale = _loc4_["hitMark" + hmNum]._yscale = 60;
            hitsArray.push(_loc4_["hitMark" + hmNum]);
            _loc4_["hitMark" + hmNum]._x = _loc5_.x;
            _loc4_["hitMark" + hmNum]._y = _loc5_.y;
            bulletArray[_loc2_].removeMovieClip();
            bulletArray.splice(_loc2_,1);
            hmNum++;
            bulletReady = true;
         }
      }
      _loc2_ = _loc2_ + 1;
   }
}
function gameOver()
{
   delete pistol.onEnterFrame;
   bulletReady = false;
   pistol._visible = false;
   crosshairs1._visible = false;
   reload._visible = false;
   titleCardIn();
}
function titleCardIn()
{
   bulletReady = false;
   titleCardOn = true;
   titleCard._visible = true;
   titleCard.start_btn._visible = true;
   titleCard.tryAgain._visible = false;
   if(gameStatus == "GameStart")
   {
      currentTitleCard = titleCard;
      com.greensock.TweenLite.to(titleCard,0.75,{_y:0,delay:0.5,ease:com.greensock.easing.Back.easeOut});
      com.greensock.TweenLite.to(gameBlock,1,{_alpha:100,delay:0.5,ease:com.greensock.easing.Quad.easeOut});
   }
   else if(gameStatus == "LevelWon")
   {
      _root.popupClose.btnClose._visible = false;
      currentTitleCard = winSign;
      com.greensock.TweenLite.to(winSign,0.75,{_y:0,delay:0.5,ease:com.greensock.easing.Back.easeOut});
      com.greensock.TweenLite.to(gameBlock,0.5,{_alpha:100,delay:0.5,ease:com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
   else if(gameStatus == "LevelLost")
   {
      currentTitleCard = lostSign;
      com.greensock.TweenLite.to(currentTitleCard,0.75,{_y:0,delay:0.5,ease:com.greensock.easing.Back.easeOut});
      com.greensock.TweenLite.to(gameBlock,0.5,{_alpha:100,delay:0.5,ease:com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
}
function removeTitleCard()
{
   com.greensock.TweenLite.to(currentTitleCard,0.5,{_y:-500,delay:0,ease:com.greensock.easing.Back.easeIn,onComplete:titleCardOff});
   com.greensock.TweenLite.to(gameBlock,0.5,{_alpha:0,delay:0,ease:com.greensock.easing.Quad.easeOut});
   var _loc1_ = 0;
   while(_loc1_ < hitsArray.length)
   {
      hitsArray[_loc1_].removeMovieClip();
      _loc1_ = _loc1_ + 1;
   }
}
function titleCardOff()
{
   titleCard._visible = false;
   titleCardOn = false;
   _root.pointer._visible = false;
   init();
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
com.greensock.plugins.TweenPlugin.activate([com.greensock.plugins.EndArrayPlugin,com.greensock.plugins.ColorMatrixFilterPlugin]);
var followEase = 0.2;
var bulletEase = 0.4;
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
var timerNum = 0.3870967741935484;
var time = 0;
var currLevel = 1;
var gameStatus = "GameStart";
var titleCardOn = false;
var currTarget;
var xOffset = 0;
var npc1On = false;
var npc2On = false;
var npc3On = false;
var npc4On = false;
var npc5On = false;
var shotFired = false;
var currentTitleCard = titleCard;
var livesLeft = 5;
var npcSpeed = 10;
var targetArray = [world.target1,world.target2,world.target3,world.target5,world.target6,world.target7,world.target8,world.target9];
var gamePaused = false;
var ccRemaining = 100;
world._visible = true;
this.attachMovie("ccShield","ccShield",250);
ccShield._visible = false;
this.attachMovie("hitColor","hitColor",6000);
hitColor._alpha = 0;
hitColor.blendMode = "multiply";
this.createEmptyMovieClip("bulletTargetContainer",300);
this.attachMovie("mc_pistol","pistol",1150);
pistol._y = 1000;
pistol._visible = false;
this.attachMovie("mc_crosshairs1","crosshairs1",1100);
crosshairs1._visible = false;
crosshairs1._y = 1000;
this.attachMovie("reload","reload",1200);
reload._visible = false;
this.attachMovie("controlPanel","control",1000);
control._x = 0;
control._y = -8;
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
         pauseGame();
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
titleCard.instructions.continueBtn.onRelease = function()
{
   com.greensock.TweenLite.to(titleCard,0.5,{_y:-500,delay:0,ease:com.greensock.easing.Back.easeIn,onComplete:instructionsOff});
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
   _root.camera.scene.loseShootout();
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
   _root.camera.scene.winShootout();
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
world.onRollOver = function()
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
world.onRollOut = function()
{
   _root.pointer._visible = true;
   crosshairs1._visible = false;
};
_root.popupClose.btnClose.onRollOut = _root.popupClose.btnClose.onReleaseOutside = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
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
