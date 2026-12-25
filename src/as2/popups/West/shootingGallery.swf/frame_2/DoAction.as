function init() /*: 5 */
{
   com.greensock.TweenLite.to(control, 0.5, {_alpha: 100, delay: 0, ease: com.greensock.easing.Quad.easeOut});
   time = 0;
   pistol.onEnterFrame = pistolOnEF;
   score = 0;
   enemyScore = 0;
   focusCP = false;
   reload._visible = false;
   control.timer.dial._rotation = 0;
   bulletsLeft = 5;
   control.bulletsLeft._x = 329;
   gameStatus = "GameStart";
   bulletReady = true;
   pistol._visible = true;
   crosshairs1._visible = enemyCrosshairsContainer.crosshairs2._visible = true;
   for(var _loc1_ = 0; _loc1_ < targetArray.length; _loc1_++)
   {
      targetArray[_loc1_].gotoAndStop(1);
      targetArray[_loc1_].hitable = true;
   }
   startEnemy();
}
function pistolOnEF()
{
   var _loc16_ = _xmouse - this._x;
   var _loc14_ = _ymouse - this._y;
   var _loc15_ = Math.atan2(_loc14_, _loc16_);
   this._rotation = _loc15_ * 180 / 3.141592653589793;
   var _loc13_ = (_xmouse - this._x) * (followEase / 4);
   this._x += _loc13_;
   this._y = pistolStartY + _ymouse / 400 * 100;
   if(this._y < pistolStartY + 20)
   {
      this._y = pistolStartY + 20;
   }
   var _loc11_ = _xmouse - gameCenter;
   var _loc9_ = 0 - (-90 - this._rotation);
   var _loc10_ = false;
   if(_loc9_ > 0)
   {
      _loc10_ = true;
   }
   else
   {
      _loc10_ = false;
   }
   _loc9_ = Math.abs(_loc9_ / 10);
   if(_loc10_ == true && _loc11_ > 0)
   {
      bg._x -= _loc11_ * scrollSpeed * _loc9_;
   }
   else if(_loc10_ == false && _loc11_ < 0)
   {
      bg._x -= _loc11_ * scrollSpeed * _loc9_;
   }
   if(bg._x > 0)
   {
      bg._x = 0;
   }
   if(bg._x < 0 - (bg._width - 640))
   {
      bg._x = 0 - (bg._width - 640);
   }
   enemyCrosshairsContainer._x = bg._x + 320;
   bulletTargetContainer._x = bg._x + 320;
   control.scoreboard.playerScore.text = score;
   control.scoreboard.opponentScore.text = enemyScore;
   if(targetHitArray.length == 0)
   {
      gameOver();
   }
   crosshairs1._x = _xmouse;
   crosshairs1._y = _ymouse;
   time += timerNum;
   control.timer.dial._rotation = time;
   if(time > 360)
   {
      gameOver();
   }
   bulletTargetContainer.target4._rotation += 1;
   for(var _loc6_ = 0; _loc6_ < movingTargetsArray.length; _loc6_++)
   {
      _loc3_ = movingTargetsArray[_loc6_];
      _loc5_ = bulletTargetContainer[_loc3_.targ];
      _loc4_ = {x: _loc5_.testHit._x + _loc3_.tX, y: _loc5_.testHit._y + _loc3_.tY};
      _loc5_.localToGlobal(_loc4_);
      _loc3_._x = _loc4_.x - bulletTargetContainer._x - _root._x;
      _loc3_._y = _loc4_.y - bulletTargetContainer._y - _root._y;
   }
   var _loc12_ = 0.1;
   var _loc18_ = (enemyCrosshairsContainer.enemyTarget._x - enemyCrosshairsContainer.crosshairs2._x) * _loc12_;
   var _loc17_ = (enemyCrosshairsContainer.enemyTarget._y - enemyCrosshairsContainer.crosshairs2._y) * _loc12_;
   enemyCrosshairsContainer.crosshairs2._x += _loc18_;
   enemyCrosshairsContainer.crosshairs2._y += _loc17_;
}
function fire() /*: 12 */
{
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
   bullet.tx = _xmouse - bulletTargetContainer._x + (_xmouse - bullet._x - bulletTargetContainer._x) * 0.5;
   bullet.ty = _ymouse - 40;
   bullet.yoffset = 0;
   bullet.xoffset = 0;
   bulletTargetContainer["bullet" + bNum].onEnterFrame = function()
   {
      var _loc4_ = (bullet.tx - this._x) * bulletEase;
      var _loc3_ = (bullet.ty - this._y) * bulletEase;
      this._x += _loc4_;
      this._y += _loc3_ + bullet.yoffset;
      this._yscale -= 3;
      this._xscale -= 3;
      bullet.yoffset += 1;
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
   pistol.peaShooter._x -= 30;
   com.greensock.TweenLite.to(pistol.peaShooter, 0.5, {_x: -7, delay: 0, ease: com.greensock.easing.Quad.easeOut});
}
function newTarget(tname, xpos, ypos, tscale, dist) /*: 13 8 11 10 12 0 */
{
   var _loc9_ = undefined;
   var target;
   if(arguments[5])
   {
      _loc9_ = arguments[5];
   }
   else
   {
      _loc9_ = bulletTargetContainer.getNextHighestDepth();
   }
   if(arguments[6])
   {
      bulletTargetContainer.attachMovie(tname, "target" + tNum, _loc9_);
      target = bulletTargetContainer["target" + tNum];
      target.tX = xpos - 320;
      target.tY = ypos;
      target.targ = arguments[6];
      movingTargetsArray.push(target);
   }
   else
   {
      bulletTargetContainer.attachMovie(tname, "target" + tNum, _loc9_);
      target = bulletTargetContainer["target" + tNum];
   }
   target.hitable = true;
   target.hit._alpha = 0;
   if(tname == "backLayer01" || tname == "backLayer02" || tname == "backLayer03" || tname == "wagonWheel")
   {
      _root.makeBitmap(target.art, null, target.cont, target.art._width, target.art._height, true, 0, 1);
      target.art._visible = false;
   }
   else
   {
      targetArray.push(target);
      targetHitArray.push(target);
   }
   target._xscale = target._yscale = tscale;
   target._x = xpos - 320;
   target._y = ypos;
   target.onEnterFrame = function() /*: 7 */
   {
      for(var _loc3_ = 0; _loc3_ < bulletArray.length; _loc3_++)
      {
         if(bulletArray[_loc3_]._xscale < dist && bulletArray[_loc3_]._xscale > dist - 10)
         {
            if(target.hit.hitTest(bulletArray[_loc3_]._x + _root._x + bulletTargetContainer._x, bulletArray[_loc3_]._y + _root._y, true))
            {
               delete bulletArray[_loc3_].onEnterFrame;
               _loc4_ = {x: bulletArray[_loc3_]._x + _root._x + bulletTargetContainer._x, y: bulletArray[_loc3_]._y + _root._y};
               bulletArray[_loc3_].removeMovieClip();
               bulletArray.splice(_loc3_, 1);
               this.globalToLocal(_loc4_);
               this.attachMovie("mc_hitMark", "hitMark" + hmNum, this.getNextHighestDepth());
               this["hitMark" + hmNum]._xscale = this["hitMark" + hmNum]._yscale = dist + 30;
               hitsArray.push(this["hitMark" + hmNum]);
               this["hitMark" + hmNum]._x = _loc4_.x;
               this["hitMark" + hmNum]._y = _loc4_.y;
               hmNum++;
               bulletReady = true;
               if(this._name == "target1" || this._name == "target2" || this._name == "target3" || this._name == "target4")
               {
                  score -= 20;
               }
               else
               {
                  targetHit(this, true);
               }
            }
         }
         else if(bulletArray[_loc3_]._xscale < dist - 10)
         {
            if(this.getDepth() < bulletArray[_loc3_].getDepth())
            {
               if(this.name == "backLayer01" || this.name == "backLayer02" || this.name == "backLayer03")
               {
                  bulletArray[_loc3_].swapDepths(this.getDepth() - 50);
               }
               else
               {
                  this.swapDepths(bulletArray[_loc3_]);
               }
            }
         }
      }
   };
   tNum++;
}
function targetHit(target, goodGuy)
{
   if(target.hitable)
   {
      target.hitable = false;
      target.gotoAndStop(randRange(2, 4));
      for(_loc1_ = 0; _loc1_ < targetHitArray.length; _loc1_++)
      {
         if(targetHitArray[_loc1_]._name == target._name)
         {
            targetHitArray.splice(_loc1_, 1);
            break;
         }
      }
      if(goodGuy)
      {
         score += 100;
      }
      else
      {
         enemyScore += 100;
      }
      lastTarget = currTarget;
   }
}
function gameOver()
{
   delete pistol.onEnterFrame;
   control.timer._rotation = 0;
   time = 0;
   bulletReady = false;
   pistol._visible = false;
   crosshairs1._visible = enemyCrosshairsContainer.crosshairs2._visible = false;
   reload._visible = false;
   targetHitArray = targetArray.concat();
   com.greensock.TweenLite.killTweensOf(enemyCrosshairsContainer.enemyTarget);
   if(score > enemyScore)
   {
      if(currLevel < 5)
      {
         currLevel++;
         gameStatus = "LevelWon";
         titleCardIn();
      }
      else
      {
         _root.closePopupFunction = function()
         {
            _root.camera.scene.getSpudGun();
         };
         gameStatus = "GameOver";
         titleCardIn();
      }
   }
   else if(score == enemyScore)
   {
      gameStatus = "LevelTied";
      titleCardIn();
   }
   else
   {
      gameStatus = "LevelLost";
      titleCardIn();
   }
}
function startEnemy()
{
   aquireNewTarget();
}
function aquireNewTarget()
{
   if(targetHitArray.length > 1)
   {
      currTarget = targetHitArray[Math.floor(randRange(0, targetHitArray.length - 1))];
      if(currTarget == lastTarget)
      {
         aquireNewTarget();
      }
      else
      {
         enemyMove();
      }
   }
   else
   {
      currTarget = targetHitArray[0];
      enemyMove();
   }
}
function enemyMove()
{
   var _loc1_ = undefined;
   switch(currLevel)
   {
      case 1:
         _loc1_ = 100;
         break;
      case 2:
         _loc1_ = 90;
         break;
      case 3:
         _loc1_ = 80;
         break;
      case 4:
         _loc1_ = 70;
         break;
      case 5:
         _loc1_ = 60;
         break;
   }
   var _loc9_ = randRange(0, 2);
   var _loc3_ = currTarget._x + randRange(-_loc1_, _loc1_);
   var _loc2_ = currTarget._y + randRange(-_loc1_, _loc1_);
   com.greensock.TweenLite.to(enemyCrosshairsContainer.enemyTarget, 0.3, {_x: _loc3_, _y: _loc2_, delay: 0, ease: com.greensock.easing.Quad.easeOut, onComplete: enemyFire});
}
function enemyFire()
{
   if(currTarget.hit.hitTest(enemyCrosshairsContainer.crosshairs2._x + _root._x + bulletTargetContainer._x, enemyCrosshairsContainer.crosshairs2._y + _root._y + bulletTargetContainer._y, true))
   {
      targetHit(currTarget, false);
      aquireNewTarget();
   }
   else if(currTarget == lastTarget)
   {
      aquireNewTarget();
   }
   else
   {
      enemyMove();
   }
}
function titleCardIn() /*: 7 */
{
   bulletReady = false;
   _root.popupClose.btnClose._visible = false;
   titleCardOn = true;
   titleCard._visible = true;
   titleCard.start_btn._visible = true;
   titleCard.tryAgain._visible = false;
   if(gameStatus == "GameStart")
   {
      switch(currLevel)
      {
         case 1:
            taunt = "*Grunt*";
            titleCard.round.text = "ROUND-1";
            control.npcHolder1.npc.avatar.createSpecificParts(1, "undefined", 13806194, 3353104, "casual", "fisherman", "wwMarshal", "wwNoName", "wwInvisible", "wwNoName", "HunterGiveUp", 1, 1, 1, "wwRough");
            control.npcHolder1.npc.avatar.setParts();
            titleCard.eName.text = "Man With No Name";
            titleCard.desc.text = "He's a rough and tumble rancher from somewhere. He's a very mysterious fellow.";
            break;
         case 2:
            titleCard.npcHolder.npc.avatar.createSpecificParts(1, "undefined", 13806194, 0, "squint", "teethGrin1", "freckles", 1, "wwPospector", "wwYoungGun", "wwConductor", 1, 1, 1, "wwYoungGun");
            titleCard.npcHolder.npc.avatar.setParts();
            control.npcHolder1.npc.avatar.createSpecificParts(1, "undefined", 13806194, 0, "squint", "teethGrin1", "freckles", 1, "wwPospector", "wwYoungGun", "wwConductor", 1, 1, 1, "wwYoungGun");
            control.npcHolder1.npc.avatar.setParts();
            taunt = "How's it going to feel to lose to a kid?";
            titleCard.round.text = "ROUND-2";
            titleCard.eName.text = "Young Kid";
            titleCard.desc.text = "Shouldn't he be in school or something?";
            break;
         case 3:
            titleCard.npcHolder.npc.avatar.createSpecificParts(1, "undefined", 13806194, 4210493, "casual", "wwGSEvil", "wwGSEvil", "wwGSEvil", "wwMarshal", "wwGSEvil", "wwGSEvil", 1, 1, "wwGSEvil", "wwGSEvil");
            titleCard.npcHolder.npc.avatar.setParts();
            control.npcHolder1.npc.avatar.createSpecificParts(1, "undefined", 13806194, 4210493, "casual", "wwGSEvil", "wwGSEvil", "wwGSEvil", "wwMarshal", "wwGSEvil", "wwGSEvil", 1, 1, "wwGSEvil", "wwGSEvil");
            control.npcHolder1.npc.avatar.setParts();
            taunt = "Hope you know what you're doing,\nor it's going to be a long day.";
            titleCard.round.text = "ROUND-3";
            titleCard.eName.text = "Gunslinger";
            titleCard.desc.text = "A real live gunslinger. Cool.";
            break;
         case 4:
            titleCard.npcHolder.npc.avatar.createSpecificParts(1, "undefined", 16639670, 12895428, "squint", "wwGSOldtimer", "townie9", 1, "wwTrader", "wwTrader", "wwTrader", 1, "spuderbuss", 1, "wwTrader");
            titleCard.npcHolder.npc.avatar.setParts();
            control.npcHolder1.npc.avatar.createSpecificParts(1, "undefined", 16639670, 12895428, "squint", "wwGSOldtimer", "townie9", 1, "wwTrader", "wwTrader", "wwTrader", 1, "spuderbuss", 1, "wwTrader");
            control.npcHolder1.npc.avatar.setParts();
            taunt = "Fast is good, but accurate is better.";
            titleCard.round.text = "ROUND-4";
            titleCard.eName.text = "Old Gunslinger";
            titleCard.desc.text = "Another real gunslinger, just older, with a few more tricks up his sleeve.";
            break;
         case 5:
            titleCard.npcHolder.npc.avatar.createSpecificParts(0, "undefined", 16506827, 4470824, "squint", "wwAnnie", "freckles", 1, "wwAnnie", "wwAnnie", "wwAnnie", 1, "wwAnnie", 1, "wwAnnie");
            titleCard.npcHolder.npc.avatar.setParts();
            control.npcHolder1.npc.avatar.createSpecificParts(0, "undefined", 16506827, 4470824, "squint", "wwAnnie", "freckles", 1, "wwAnnie", "wwAnnie", "wwAnnie", 1, "wwAnnie", 1, "wwAnnie");
            control.npcHolder1.npc.avatar.setParts();
            taunt = "Let's do it.";
            titleCard.round.text = "ROUND-5";
            titleCard.eName.text = "Miss Annie Oakley";
            titleCard.desc.text = "AKA the fastest of the fast, AKA little miss sure shot.";
            break;
      }
      com.greensock.TweenLite.to(titleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut});
      com.greensock.TweenLite.to(gameBlock, 1, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
   }
   else if(gameStatus == "LevelWon")
   {
      titleCard.round.text = "You Win!";
      titleCard.desc.text = "";
      titleCard.start_btn._visible = false;
      com.greensock.TweenLite.to(titleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut, onComplete: makeCry});
      com.greensock.TweenLite.to(gameBlock, 0.5, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
   else if(gameStatus == "LevelTied")
   {
      titleCard.round.text = "You Tied!";
      titleCard.desc.text = "A tie isn't a win.\nGive it another try if you dare!";
      titleCard.start_btn._visible = false;
      titleCard.tryAgain._visible = false;
      com.greensock.TweenLite.to(titleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut, onComplete: makeCelebrate});
      com.greensock.TweenLite.to(gameBlock, 0.5, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
   else if(gameStatus == "LevelLost")
   {
      titleCard.round.text = "You Lost!";
      titleCard.desc.text = "Give it another try if you dare!";
      titleCard.start_btn._visible = false;
      titleCard.tryAgain._visible = false;
      com.greensock.TweenLite.to(titleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut, onComplete: makeCelebrate});
      com.greensock.TweenLite.to(gameBlock, 0.5, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
      gameStatus = "GameStart";
   }
   else if(gameStatus == "GameOver")
   {
      titleCard.round.text = "You Win!";
      titleCard.desc.text = "";
      titleCard.start_btn._visible = false;
      com.greensock.TweenLite.to(titleCard, 0.75, {_y: 0, delay: 0.5, ease: com.greensock.easing.Back.easeOut, onComplete: makeWave});
      com.greensock.TweenLite.to(gameBlock, 0.5, {_alpha: 100, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
   }
}
function removeTitleCard() /*: 8 */
{
   _root.popupClose.btnClose._visible = false;
   titleCard.npcHolder.npc.coordinates.x = 20;
   titleCard.npcHolder.npc.coordinates.y = 0;
   titleCard.npcHolder.npc.localToGlobal(titleCard.npcHolder.npc.coordinates);
   titleCard.npcHolder.npc.coordinates.x -= 40;
   titleCard.npcHolder.npc.talkHeight = 120;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   _root.manualSay(titleCard.npcHolder.npc, taunt);
   titleCard.npcHolder.npc.sayFunction = function() /*: 8 */
   {
      com.greensock.TweenLite.to(titleCard, 0.75, {_y: -500, delay: 0.5, ease: com.greensock.easing.Back.easeIn, onComplete: titleCardOff});
      com.greensock.TweenLite.to(gameBlock, 0.5, {_alpha: 0, delay: 0.5, ease: com.greensock.easing.Quad.easeOut});
      for(var _loc2_ = 0; _loc2_ < hitsArray.length; _loc2_++)
      {
         hitsArray[_loc2_].removeMovieClip();
      }
      _root.popupClose.btnClose._visible = true;
   };
}
function makeCry() /*: 8 */
{
   titleCard.npcHolder.npc.action("cry");
   com.greensock.TweenLite.to(titleCard.npcHolder.npc, 1, {colorMatrixFilter: {saturation: 0}, delay: 3, ease: com.greensock.easing.Quad.easeOut});
   com.greensock.TweenLite.to(titleCard.defeated, 0, {_alpha: 100, delay: 2.5, onComplete: function()
   {
      titleCard.npcHolder.npc.avatar.stop();
   }});
   com.greensock.TweenLite.to(titleCard, 0.75, {_y: -500, delay: 5, ease: com.greensock.easing.Back.easeIn, onComplete: clearDefeated});
}
function makeWave() /*: 5 */
{
   titleCard.npcHolder.npc.action("salute");
   com.greensock.TweenLite.to(titleCard, 0.75, {_y: -500, delay: 5, ease: com.greensock.easing.Back.easeIn, onComplete: closeGame});
}
function closeGame()
{
   _root.popupClose.btnClose.onRelease();
}
function clearDefeated() /*: 3 */
{
   titleCard.npcHolder.npc.avatar.play();
   titleCard.defeated._alpha = 0;
   com.greensock.TweenLite.to(titleCard.npcHolder.npc, 0, {colorMatrixFilter: {saturation: 1}});
   titleCardIn();
}
function makeCelebrate()
{
   titleCard.npcHolder.npc.action("laugh");
   titleCard.tryAgain._visible = true;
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
   titleCardIn();
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
com.greensock.plugins.TweenPlugin.activate([com.greensock.plugins.EndArrayPlugin, com.greensock.plugins.ColorMatrixFilterPlugin]);
var followEase = 0.2;
var bulletSpeed = 15;
var bulletEase = 0.2;
var targetSpeed = 3;
var bNum = 1;
var tNum = 1;
var hmNum = 1;
var pistolStartY = 500;
var scrollSpeed = 0.02;
var gameCenter = 320;
var bulletReady = false;
var score = 0;
var enemyScore = 0;
var focusCP = false;
var bulletsLeft = 5;
var bulletArray = new Array();
var targetArray = new Array();
var targetHitArray = new Array();
var hitsArray = new Array();
var movingTargetsArray = new Array();
var timerNum = 0.3870967741935484;
var time = 0;
var currLevel = 1;
var taunt;
var gameStatus = "GameStart";
var titleCardOn = false;
var currTarget;
var lastTarget;
this.createEmptyMovieClip("bulletTargetContainer", 300);
bulletTargetContainer._x = bg._x + 320;
this.createEmptyMovieClip("enemyCrosshairsContainer", 1050);
this.attachMovie("mc_pistol", "pistol", 1150);
pistol._y = 1000;
pistol._visible = false;
this.attachMovie("mc_crosshairs1", "crosshairs1", 1100);
enemyCrosshairsContainer.attachMovie("mc_crosshairs2", "crosshairs2", 1999);
enemyCrosshairsContainer.attachMovie("enemyTarget", "enemyTarget", 1990);
enemyCrosshairsContainer.enemyTarget._alpha = 0;
crosshairs1._visible = enemyCrosshairsContainer.crosshairs2._visible = false;
crosshairs1._y = enemyCrosshairsContainer.crosshairs2._y = 1000;
this.attachMovie("reload", "reload", 1200);
reload._visible = false;
newTarget("backLayer03", 884, 29, 100, 30, 100);
newTarget("backLayer02", 1194, 165, 100, 50, 200);
newTarget("backLayer01", 872, 333, 100, 60, 300);
newTarget("wagonWheel", 184, 192, 100, 60, 400);
newTarget("targetSm", 320, -60, 100, 60, 401, "target4");
newTarget("targetSm", 380, 0, 100, 60, 402, "target4");
newTarget("targetSm", 320, 60, 100, 60, 403, "target4");
newTarget("targetSm", 260, 0, 100, 60, 404, "target4");
newTarget("targetLg", 201, 336, 100, 60);
newTarget("targetSm", 132, 457, 100, 60);
newTarget("targetSm", 313, 323, 100, 60);
newTarget("targetSm", 375, 262, 100, 60);
newTarget("targetSm", 475, 191, 100, 60);
newTarget("targetSm", 578, 378, 100, 60);
newTarget("targetSm", 482, 320, 100, 60);
newTarget("targetLg", 652, 188, 100, 60);
newTarget("targetSm", 830, 322, 100, 60);
newTarget("targetSm", 863, 422, 100, 60);
newTarget("targetSm", 968, 346, 100, 60);
newTarget("targetLg", 964, 250, 100, 60);
newTarget("targetSm", 1125, 410, 100, 60);
newTarget("targetLg", 1196, 238, 100, 60);
newTarget("targetSm", 1374, 366, 100, 60);
newTarget("targetSm", 1397, 193, 100, 60);
newTarget("targetLg", 1435, 108, 100, 60);
newTarget("targetSm", 1579, 146, 100, 60);
newTarget("targetLg", 1576, 316, 100, 60);
newTarget("targetSm", 1730, 443, 100, 60);
newTarget("targetLg", 1783, 317, 100, 60);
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
titleCard.npcHolder.npc.onRollOver = function()
{
};
titleCard.start_btn.onRelease = function()
{
   removeTitleCard();
   titleCard.start_btn._visible = false;
};
titleCard.tryAgain.onRelease = function()
{
   removeTitleCard();
   titleCard.tryAgain._visible = false;
};
titleCard.instructions.continueBtn.onRelease = function() /*: 5 */
{
   com.greensock.TweenLite.to(titleCard, 0.75, {_y: -500, delay: 0, ease: com.greensock.easing.Back.easeIn, onComplete: instructionsOff});
   titleCard.instructions.continueBtn._visible = false;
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
titleCardIn();
bg.onRollOver = function()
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
bg.onRollOut = function()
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
      bulletReady = true;
      bulletsLeft = 5;
      control.bulletsLeft._x = 329;
      reload._visible = false;
   }
};
