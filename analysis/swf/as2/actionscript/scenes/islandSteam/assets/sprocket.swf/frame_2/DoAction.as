function jump()
{
   hurting = false;
   ground = baseGround;
   jumping = true;
   vSpeed = mouseY / 8;
   if(swimming)
   {
      vSpeed = -20;
      splash(40,30);
   }
   if(vSpeed < highJump)
   {
      vSpeed = highJump;
   }
   else if(vSpeed > minJump)
   {
      vSpeed = minJump;
   }
   if(_parent.useTargetControl && vSpeed > minJump - 6)
   {
      vSpeed = minJump - 6;
   }
   speed = mouseX / 20;
   if(Math.abs(speed) > 0)
   {
      this._xscale = (- charScale) * speed / Math.abs(speed);
   }
   if(Math.abs(speed) >= walkMaxSpeed * 2 && !gliding && !isCreature)
   {
      spin = fastSpin;
   }
   else if(Math.abs(speed) > 4 && !gliding && !isCreature)
   {
      spin = slowSpin;
   }
   else
   {
      spin = 0;
   }
}
function horMove()
{
   if(rolling == false && hurting == false)
   {
      speed += accel;
   }
   if(Math.abs(speed) < 0.1)
   {
      speed = 0;
   }
   else if(Math.abs(speed) >= maxSpeed)
   {
      if(charState != "push")
      {
         runWait += 1;
      }
      if(speed < 0)
      {
         speed = - maxSpeed;
      }
      else
      {
         speed = maxSpeed;
      }
   }
   if(currentHit != null)
   {
      ground = currentHit._y + (this._x - currentHit._x) * Math.tan(currentHit._rotation * 3.141592653589793 / 180);
      if(_parent.useTargetControl)
      {
         this._x += speed * Math.cos(currentHit._rotation * 3.141592653589793 / 180);
      }
      else
      {
         this._x += speed * Math.cos(currentHit._rotation * 3.141592653589793 / 180) * speedFactor;
      }
      if(Math.abs(currentHit.speed) > 0)
      {
         this._x += currentHit.speed;
      }
      this._rotation = 0;
   }
   else if(_parent.useTargetControl)
   {
      this._x += speed;
   }
   else
   {
      this._x += speed * speedFactor;
   }
   if(!foreigner)
   {
      avatar.head._x -= Math.abs(speed * 2);
      avatar.hair._x -= Math.abs(speed);
   }
   if(!_parent.useTargetControl && speedFactor > 1 && Math.abs(speed * speedFactor) > runMaxSpeed)
   {
      blur.blurX = (Math.abs(speed * speedFactor) - runMaxSpeed) * 4;
      this.filters = filtersArray;
   }
   else if(speedFactor > 1)
   {
      blur.blurX = 0;
      this.filters = filtersArray;
   }
}
function verMove()
{
   this._y += vSpeed;
   if(this._y + vSpeed < ground - 10)
   {
      if(_root.navBar.btnGrapple._visible && !hurting)
      {
         _root.navBar.grappleHit._visible = true;
      }
      else if(hurting)
      {
         _root.navBar.grappleHit._visible = false;
      }
      if(_parent.diving && mouseFollow && !hurting)
      {
         if(avatar._currentframe < 626 || avatar._currentframe > 652)
         {
            avatar.gotoAndPlay("swim");
         }
         spin = 0;
         avatar._rotation += (-5 * vSpeed - avatar._rotation) / 4;
         if(Math.abs(mouseX) > 20)
         {
            this._xscale = (- charScale) * mouseX / Math.abs(mouseX);
         }
         if(mouseY < -120)
         {
            vAccel = -0.8;
         }
         else if(mouseY > -10)
         {
            vAccel = _parent.gravity;
         }
         else
         {
            vAccel = 0;
            vSpeed *= 0.7;
         }
         if(vSpeed < -15)
         {
            vSpeed = -15;
         }
      }
      else if(soaring && mouseFollow && !hurting)
      {
         if(vAccel < 0 && (avatar._currentframe < 1285 || avatar._currentframe > 1296))
         {
            avatar.gotoAndPlay("soar");
         }
         else if(vAccel == _parent.gravity && avatar._currentframe < 1297)
         {
            avatar.gotoAndPlay("soardown");
         }
         spin = 0;
         avatar._rotation += (- Math.abs(2 * speed) - avatar._rotation) / 4;
         if(Math.abs(mouseX) > 20)
         {
            this._xscale = (- charScale) * mouseX / Math.abs(mouseX);
         }
         if(mouseY < -120)
         {
            vAccel = -1.5;
         }
         else if(mouseY > -10)
         {
            vAccel = 1.5;
         }
         else
         {
            vAccel = 0;
            vSpeed *= 0.7;
         }
         if(vSpeed < -15)
         {
            vSpeed = -15;
         }
         if(Math.abs(speed) > 10 || vSpeed < -10 || _parent.gravity == 0)
         {
            wind();
         }
         avatar.pack._rotation += - Math.abs(speed) + Math.random() * 4 - 2;
         if(_parent.gravity == 0)
         {
            speed *= 0.8;
            vSpeed *= 0.8;
         }
      }
      if(jumping == false)
      {
         jumping = true;
         charState = "jump";
         avatar.gotoAndPlay("falling");
         if(hurting)
         {
            maxSpeed = runMaxSpeed;
         }
         else if(Math.abs(speed) > 6)
         {
            maxSpeed = Math.abs(speed);
         }
         else
         {
            maxSpeed = walkMaxSpeed;
         }
      }
      if(vSpeed + vAccel < maxVSpeed)
      {
         if(gliding && vSpeed > 0 && currentSpecialHit == null && !hurting)
         {
            vSpeed += 0.3;
         }
         else
         {
            vSpeed += vAccel;
         }
      }
      if(vSpeed < - maxVSpeed - 8)
      {
         vSpeed = - maxVSpeed - 8;
      }
      if(!foreigner)
      {
         avatar.head._y -= vSpeed * 0.5;
         avatar.hair._y -= vSpeed;
         avatar.pack._y -= vSpeed;
      }
      pushLeft = false;
      pushRight = false;
      rolling = false;
      avatar.foot1.inner._rotation = avatar.foot2.inner._rotation = 0;
   }
   else
   {
      if(currentHit == null)
      {
         avatar.foot1.inner._rotation = avatar.foot2.inner._rotation = 0;
      }
      else if(_xscale / Math.abs(_xscale) * currentHit._rotation < 0)
      {
         avatar.foot1.inner._rotation = avatar.foot2.inner._rotation += (_xscale / Math.abs(_xscale) * currentHit._rotation - avatar.foot1.inner._rotation) / 2;
      }
      else
      {
         avatar.foot1.inner._rotation = avatar.foot2.inner._rotation += (_xscale / Math.abs(_xscale) * currentHit._rotation / 2 - avatar.foot1.inner._rotation) / 2;
      }
      if(spin == 0)
      {
         hurting = false;
      }
      falling = false;
      if(jumping == true)
      {
         jumping = false;
         if(swimming)
         {
            avatar.gotoAndPlay("treadland");
         }
         else if(avatar._rotation < 0 && spin > 1)
         {
            rolling = true;
            avatar.gotoAndPlay("roll");
         }
         else if(avatar._rotation > 0 && spin < -1)
         {
            rolling = true;
            avatar.gotoAndPlay("roll");
         }
         else if(Math.abs(speed) > 4 && !isCreature)
         {
            avatar.gotoAndPlay("land2");
         }
         else
         {
            avatar.gotoAndPlay("land1");
         }
         if(_root.navBar.btnGrapple._visible)
         {
            _root.navBar.grappleHit._visible = false;
         }
      }
      vSpeed = 0;
      avatar._y = avatarStartY + Math.abs(avatar._rotation / 18);
      this._y = ground;
      roll();
   }
}
function roll()
{
   if(spin < -1)
   {
      if(avatar._rotation < 0 && avatar._rotation > -45)
      {
         spin = Math.round(avatar._rotation / 2);
      }
      else
      {
         spin = (- fastSpin) * 1.2;
      }
   }
   else if(spin > 1)
   {
      if(avatar._rotation > 0 && avatar._rotation < 45)
      {
         spin = Math.round(avatar._rotation / 2);
      }
      else
      {
         spin = fastSpin * 1.2;
      }
   }
   else
   {
      rolling = false;
      spin = 0;
      if(Math.abs(avatar._rotation) > 0.1)
      {
         avatar._rotation -= avatar._rotation / 4;
      }
      else
      {
         avatar._rotation = 0;
      }
   }
}
function dust()
{
   var _loc3_;
   if((charState == "run" || charState == "skid") && Math.abs(speed) > 2 && !npc)
   {
      i = 0;
      while(i < 1)
      {
         _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
         _loc3_.xVel = Math.random() * 4 - 2;
         _loc3_.yVel = (- Math.random()) * 2 - 2;
         _loc3_._x = this._x + Math.random() * 20 - 10;
         _loc3_._y = this._y;
         _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
         i++;
      }
   }
}
function wind()
{
   i = 0;
   var _loc3_;
   while(i < 2)
   {
      _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = (- speed) / 2;
      _loc3_.yVel = (- vSpeed) / 2;
      _loc3_._x = this._x + Math.random() * 20 - 10;
      _loc3_._y = this._y - 50 + Math.random() * 40 - 20;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 30 + 50;
      i++;
   }
}
function thud()
{
   i = 0;
   var _loc3_;
   while(i < 10)
   {
      _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = Math.random() * 20 - 10;
      _loc3_.yVel = Math.random() * 6 - 3;
      _loc3_._x = this._x + Math.random() * 20 - 10;
      _loc3_._y = this._y - 65 + Math.random() * 10 - 5;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 30 + 20;
      _loc3_._alpha = 40;
      i++;
   }
}
function splash(offset, num)
{
   i = 0;
   var _loc3_;
   while(i < num)
   {
      _loc3_ = _parent.attachMovie("Drip","splash" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = Math.random() * 10 - 5;
      _loc3_.yVel = (- Math.abs(vSpeed)) / 3 + Math.random() * 8 - 8;
      _loc3_._x = this._x + Math.random() * 20 - 10;
      _loc3_._y = _loc3_.startY = this._y - offset + Math.random() * offset / 2 - offset / 4;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
      _loc3_._alpha = Math.random() * 50 + 25;
      _loc3_.onEnterFrame = doDrip;
      i++;
   }
}
function doDrip()
{
   this.yVel += 1;
   this._x += this.xVel;
   this._y += this.yVel;
   this._xscale = this._yscale -= 4;
   if(this._xscale < 0)
   {
      this.removeMovieClip();
   }
}
function makeBubbles()
{
   function doWater()
   {
      this._xscale = this._yscale += 1;
      if(this.velY > -10)
      {
         this.velY -= 1;
      }
      this._y += this.velY;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   w = 1;
   while(w <= 3)
   {
      waterBubble = _parent.attachMovie("WaterBubble","waterBubble" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      waterBubble._x = this._x - 30 + Math.random() * 60;
      waterBubble._y = this._y - 80 + Math.random() * 60;
      waterBubble._xscale = waterBubble._yscale = Math.random() * 50 + 50;
      waterBubble.velY = 0;
      waterBubble.onEnterFrame = doWater;
      w++;
   }
}
function makePaint()
{
   b = 1;
   while(b <= 10)
   {
      paint = _parent.createEmptyMovieClip("paint" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      paint.loadMovie("popups/paint.swf");
      b++;
   }
}
function jet()
{
   i = 0;
   var _loc3_;
   while(i < 2)
   {
      _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = Math.random() * 2 - 1;
      _loc3_.yVel = Math.random() * 2 + 6;
      _loc3_._x = this._x + this._xscale / 6 + Math.random() * 10 - 5;
      _loc3_._y = this._y - 30;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 100;
      i++;
   }
}
function up()
{
   if(charState != "jump" && Math.abs(avatar._rotation) < 10)
   {
      charState = "jump";
      if(swimming)
      {
         avatar.gotoAndPlay("treadjump");
         jumpSpeed = Math.abs(speed);
      }
      else if((leftIsDown || rightIsDown) && !isCreature)
      {
         avatar.gotoAndPlay("jump2");
         jumpSpeed = Math.abs(speed);
      }
      else
      {
         avatar.gotoAndPlay("jump1");
         jumpSpeed = 0;
      }
   }
}
function climb()
{
   if(charState != "climb")
   {
      charState = "climb";
      avatar.gotoAndPlay("climb");
      climbing = true;
   }
   if(this.jumping || this.dropping)
   {
      this.speed = 0;
      this.jumping = false;
      this.dropping = false;
   }
   avatar.play();
   if(this._y - climbSpeed > currentSpecialHit._y - currentSpecialHit._height / 2 || currentSpecialHit.base)
   {
      this._y -= climbSpeed;
   }
   rolling = false;
   vSpeed = 0;
}
function climbDown()
{
   if(charState != "climbDown")
   {
      charState = "climbDown";
      avatar.gotoAndPlay("climbdown");
      climbing = true;
   }
   if(this.jumping || this.dropping || this.rolling)
   {
      this.speed = 0;
      this.jumping = false;
      this.dropping = false;
   }
   this._y += climbSpeed * 1.5;
   rolling = false;
   vSpeed = 0;
}
function down()
{
   dropping = true;
   currentHit = null;
   ground = baseGround;
}
function duck()
{
   hurting = false;
   if(ducking == false)
   {
      ducking = true;
      charState = "duck";
      if((leftIsDown || rightIsDown || spin != 0) && !isCreature)
      {
         rolling = true;
         avatar.gotoAndPlay("duckroll");
         spin = fastSpin;
         if(Math.abs(speed) < 12 && rightIsDown)
         {
            speed = 12;
         }
         if(Math.abs(speed) < 12 && leftIsDown)
         {
            speed = -12;
         }
      }
      else
      {
         avatar.gotoAndPlay("duck");
      }
   }
   if(Math.abs(spin) < 12)
   {
      accel = 0;
      speed *= drag;
   }
}
function leftRight(neg)
{
   if(neg < 0)
   {
      pushRight = false;
   }
   else
   {
      pushLeft = false;
   }
   if(jumping)
   {
      accel = 2 * highAccel * neg;
   }
   else if(charState != "duck")
   {
      accel = highAccel * neg;
   }
   if(charState != "jump")
   {
      this._xscale = (- charScale) * neg;
   }
   if(charState != "jump" && charState != "duck" && charState != "climb" && charState != "climbDown")
   {
      if(Math.abs(speed) < 3)
      {
         speed = 3 * neg;
      }
      if(speed * neg < 0)
      {
         speed *= drag;
      }
      if(swimming)
      {
         if(charState != "swim")
         {
            charState = "swim";
            avatar.gotoAndPlay("swim");
            maxSpeed = walkMaxSpeed;
         }
      }
      else if(pushLeft == true || pushRight == true)
      {
         accel = lowAccel * neg;
         if(charState != "push")
         {
            charState = "push";
            avatar.gotoAndPlay("push");
            maxSpeed = walkMaxSpeed;
         }
      }
      else if(maxSpeed > walkMaxSpeed + 4)
      {
         if(charState != "run")
         {
            charState = "run";
            avatar.gotoAndPlay("run");
         }
      }
      else
      {
         accel = highAccel * neg;
         if(charState != "walk")
         {
            charState = "walk";
            avatar.gotoAndPlay("walk");
         }
      }
   }
}
function halted()
{
   pushLeft = false;
   pushRight = false;
   accel = 0;
   if(charState != "jump" && charState != "duck" && charState != "smashed")
   {
      if(swimming)
      {
         if(charState != "tread")
         {
            charState = "tread";
            avatar.gotoAndPlay("tread");
         }
      }
      else if(Math.abs(speed) > skidSpeed && charState != "skid")
      {
         charState = "skid";
         avatar.gotoAndPlay("skid");
      }
      else if(charState != "skid" && charState != "action" && charState != "stand" && charState != "climb" && charState != "climbDown")
      {
         charState = "stand";
         if(stat == "thinking")
         {
            avatar.gotoAndPlay("think");
         }
         else
         {
            avatar.gotoAndPlay("stand");
         }
         if(_root.camera.scene.red5 && isChar)
         {
            if(_root.server)
            {
               _root.server.call("saveXY",null,Math.round(_X),Math.round(_Y));
            }
         }
      }
   }
   if(jumping == false && ducking == false)
   {
      if(Math.abs(speed) > walkMaxSpeed)
      {
         speed *= drag + (1 - drag) / 2;
      }
      else
      {
         speed *= drag;
      }
   }
   if(Math.abs(speed) < 1)
   {
      runWait = 0;
   }
}
function blink()
{
   if(Math.random() * 120 < 1 && this.avatar.head.eyes._currentframe < 4 && this.avatar.head.eyes.pupils._currentframe < 3 && charState == "stand" && !noBlink)
   {
      avatar.head.eyes.gotoAndPlay("blink");
      avatar.head.eyelashes.gotoAndPlay("blink");
   }
}
function chooseTarget()
{
   if(!engaged && !following && charState == "stand" && Math.random() * 120 < 1)
   {
      targetX = maxLeft + (maxRight - maxLeft) * Math.random();
      targetY = maxUp + (maxDown - maxUp) * Math.random();
      targetHor = true;
      targetVer = true;
      if(_parent.char.targetPlayer == this)
      {
         _root.hideMenu();
      }
   }
}
function clickTarget(tX, tY)
{
   tracking = false;
   trackingClip = false;
   targetHor = true;
   targetVer = true;
   targetX = tX;
   targetY = tY;
}
function clickClipTarget(clip)
{
   targetHor = true;
   targetVer = true;
   trackingClip = true;
   tracking = false;
   targetClip = clip;
   targetX = targetClip._x;
   targetY = targetClip._y;
   if(!npc)
   {
      _parent.useTargetControl = true;
   }
}
function targetControl()
{
   mouseX = targetX - this._x;
   if(flying)
   {
      mouseY = targetY - this._y - 80;
   }
   else
   {
      mouseY = targetY - this._y - 20;
   }
   if(following && !targeted && !engaged)
   {
      targetX = targetPlayer._x + 80 * Math.abs(targetPlayer._xscale) / targetPlayer._xscale;
      targetY = targetPlayer._y;
      if(Math.abs(this._x - targetX) < 100)
      {
         maxSpeed += (walkMaxSpeed - maxSpeed) / 4;
      }
      else
      {
         maxSpeed = targetPlayer.maxSpeed;
      }
   }
   if(trackingClip)
   {
      targetX = targetClip._x;
      targetY = targetClip._y;
      if((Math.abs(this._x - targetX) < 200 || npc) && !canRun)
      {
         maxSpeed += (walkMaxSpeed - maxSpeed) / 4;
      }
      else
      {
         maxSpeed = runMaxSpeed;
      }
      if(!targetHor && !targetVer && (charState == "stand" || charState == "tread" || charState == "climb"))
      {
         trackingClip = false;
         _parent.useTargetControl = false;
         if(targetClip.targetFunction != null && isChar)
         {
            targetClip.targetFunction();
         }
         if(reachedTargetFunction != null)
         {
            reachedTargetFunction();
         }
      }
   }
   else if(tracking)
   {
      targetX = targetPlayer._x - 110 * Math.abs(targetPlayer._xscale) / targetPlayer._xscale;
      targetY = targetPlayer._y;
      if(Math.abs(this._x - targetX) < 200)
      {
         maxSpeed += (walkMaxSpeed - maxSpeed) / 4;
      }
      else
      {
         maxSpeed = runMaxSpeed;
      }
      if(Math.abs(this._x - targetX) < padding && Math.abs(this._y - targetY) < padding * 2 && targetPlayer.speed == 0 && targetPlayer.vSpeed == 0 && charState == "stand" || charState == "push" && Math.abs(this._x - targetX) < 120)
      {
         if(charState == "push")
         {
            targetX = this._x;
            targetY = this._y;
         }
         tracking = false;
         this._xscale = (- this.charScale) * targetPlayer._xscale / Math.abs(targetPlayer._xscale);
         if(targetPlayer.engaged == false)
         {
            drag = baseDrag;
            if(targetPlayer.targetFunction != null && isChar)
            {
               targetPlayer.targetFunction();
            }
            if(reachedTargetFunction != null)
            {
               reachedTargetFunction();
            }
            targetPlayer.engaged = true;
            switch(targetPlayer.interaction)
            {
               case "none":
                  break;
               case "costume":
                  _root.popup("wardrobe.swf",false);
                  _root.useWardrobe = false;
                  _root.navBar.wardrobeSelect._visible = false;
                  _root.navBar.wardrobeDim._visible = false;
                  break;
               case "statement":
                  _root.responding = true;
                  _root.showSay(this,this.talkyText);
                  break;
               case "phrase":
                  _root.responding = true;
                  _root.showSay(targetPlayer,targetPlayer.talkyText);
                  break;
               case "chat":
                  _root.showChat(_root.camera.scene.char);
                  _root.loadChat(targetPlayer);
                  break;
               default:
                  if(_root.camera.scene.red5)
                  {
                     if(actionMMO == "comeup")
                     {
                        actionMMO = null;
                        if(_root.server && isChar)
                        {
                           _root.server.call("saveXY",null,Math.round(_X),Math.round(_Y));
                        }
                        if(targetPlayer.stat == "busy")
                        {
                           _root.showSay(targetPlayer,"Sorry, I\'m busy\nright now");
                        }
                        else if(!(targetPlayer.stat == "sudoku" || targetPlayer.stat == "hoopshot" || targetPlayer.stat == "skydive" || targetPlayer.stat == "paintwar" || targetPlayer.stat == "quizgame" || targetPlayer.stat == "dotgame" || targetPlayer.stat == "balloongame" || targetPlayer.stat == "boggle" || targetPlayer.stat == "kidcatcher" || targetPlayer.stat == "hex" || targetPlayer.stat == "thinking"))
                        {
                           _root.showMenu(targetPlayer);
                        }
                     }
                  }
                  else
                  {
                     _root.showMenu(targetPlayer);
                  }
            }
         }
      }
   }
   if(Math.abs(this._x - targetX) < padding || jumping)
   {
      targetHor = false;
   }
   else
   {
      targetHor = true;
   }
   if(Math.abs(this._y - targetY) < padding)
   {
      targetVer = false;
   }
   else if(tracking && Math.abs(this._y - targetY) < padding * 2)
   {
      targetVer = false;
   }
   else if(tracking || following)
   {
      targetVer = true;
   }
   if(targetX < this._x && targetHor == true)
   {
      leftIsDown = true;
   }
   else
   {
      leftIsDown = false;
   }
   if(targetX > this._x && targetHor == true)
   {
      rightIsDown = true;
   }
   else
   {
      rightIsDown = false;
   }
   if((targetY < this._y - padding && !_parent.common || (targetY < this._y - padding * 6 || (climbing || flying || _parent.diving) && targetY < this._y)) && Math.abs(this._x - targetX) < padding * 12 && targetVer)
   {
      upIsDown = true;
   }
   else
   {
      upIsDown = false;
   }
   if(targetY > this._y + padding && Math.abs(this._x - targetX) < padding * 6 && targetVer == true)
   {
      downIsDown = true;
   }
   else
   {
      downIsDown = false;
   }
   if(jumping && airControl && !hurting && !pushLeft && !pushRight && !_parent.common)
   {
      maxSpeed = runMaxSpeed;
      speed = mouseX / 10;
   }
}
function mouseControl()
{
   mouseX = _parent._xmouse - this._x;
   mouseY = _parent._ymouse - this._y;
   if((mouseX < -60 || leftIsDown && mouseX < 0) && mouseFollow && (!climbing || _root.pointer.directional._rotation == 180 || _root.pointer.directional._rotation == 0))
   {
      targetHor = true;
      leftIsDown = true;
      if(pushLeft || pushRight)
      {
         maxSpeed = walkMaxSpeed;
      }
      else
      {
         maxSpeed = Math.abs(mouseX / 15);
      }
      if(maxSpeed > runMaxSpeed)
      {
         maxSpeed = runMaxSpeed;
      }
      else if(maxSpeed < walkMaxSpeed)
      {
         maxSpeed = walkMaxSpeed;
      }
   }
   else if((mouseX > 60 || rightIsDown && mouseX > 0) && mouseFollow && (!climbing || _root.pointer.directional._rotation == 180 || _root.pointer.directional._rotation == 0))
   {
      targetHor = true;
      leftIsDown = false;
      if(pushLeft || pushRight)
      {
         maxSpeed = walkMaxSpeed;
      }
      else
      {
         maxSpeed = Math.abs(mouseX / 15);
      }
      if(maxSpeed > runMaxSpeed)
      {
         maxSpeed = runMaxSpeed;
      }
      else if(maxSpeed < walkMaxSpeed)
      {
         maxSpeed = walkMaxSpeed;
      }
      rightIsDown = true;
   }
   else
   {
      targetHor = false;
      leftIsDown = false;
      rightIsDown = false;
   }
   if((mouseY < -120 || upIsDown && mouseY < -65 && (Math.abs(mouseX) < 60 || flying)) && mouseFollow)
   {
      targetVer = true;
      upIsDown = true;
      downIsDown = false;
   }
   else if((mouseY > -10 || downIsDown && mouseY > -65 && Math.abs(mouseX) < 60 && !flying) && mouseFollow)
   {
      targetVer = true;
      upIsDown = false;
      downIsDown = true;
   }
   else
   {
      targetVer = false;
      upIsDown = false;
      downIsDown = false;
   }
   if(jumping && airControl && !hurting && !pushLeft && !pushRight)
   {
      maxSpeed = runMaxSpeed;
      speed = mouseX / 20;
   }
}
function playerMovement()
{
   if(_parent.diving)
   {
      speed *= 0.9;
      vSpeed *= 0.9;
      if(Math.random() * 30 < 1)
      {
         makeBubbles();
      }
   }
   if(_parent.bgBitmap && (avatar.facialFrame == "chameleon" || avatar.overpantsFrame == "chameleon"))
   {
      if(Math.abs(speed) < 1 && vSpeed == 0)
      {
         if(chamAlpha > 0)
         {
            chamAlpha -= 10;
            chamPoint1.x = this._x;
            chamPoint1.y = this._y - 40;
            chamPoint2.x = this._x - 10;
            chamPoint2.y = this._y - 70;
            chamPoint3.x = this._x + 10;
            chamPoint3.y = this._y - 70;
            c = 1;
            while(c <= 3)
            {
               if(this["chamPoint" + c].x < 1)
               {
                  this["chamPoint" + c].x = 1;
               }
               else if(this["chamPoint" + c].x > _parent.rightLimit - 4)
               {
                  this["chamPoint" + c].x = _parent.rightLimit - 4;
               }
               if(this["chamPoint" + c].y < 1)
               {
                  this["chamPoint" + c].y = 1;
               }
               else if(this["chamPoint" + c].y > _parent.downLimit - 4)
               {
                  this["chamPoint" + c].y = _parent.downLimit - 4;
               }
               this["chamColorNum" + c] = _parent.bgBitmap.getPixel(this["chamPoint" + c].x,this["chamPoint" + c].y).toString(16);
               if(this["chamColorNum" + c] == 0)
               {
                  this["chamColorNum" + c] = _parent.bgBitmap2.getPixel(this["chamPoint" + c].x - _parent.bg.half2._x,this["chamPoint" + c].y - _parent.bg.half2._y).toString(16);
               }
               if(this["chamColorNum" + c] == 0)
               {
                  this["chamColorNum" + c] = _parent.bgBitmap3.getPixel(this["chamPoint" + c].x - _parent.bg.half3._x,this["chamPoint" + c].y - _parent.bg.half3._y).toString(16);
               }
               this["chamColor" + c] = "0x" + this["chamColorNum" + c];
               setChamColor = new Color(avatar.head.facial["color" + c]);
               setChamColor.setRGB(this["chamColor" + c]);
               setChamColor = new Color(avatar.body.overpants["color" + c]);
               setChamColor.setRGB(this["chamColor" + c]);
               c++;
            }
            setSkinColor = new Color(avatar.head.eyes.eyelids.skinShape);
            setSkinColor.setRGB(chamColor3);
         }
      }
      else if(chamAlpha < 100)
      {
         chamAlpha += 10;
      }
      else
      {
         chamAlpha = 100;
         setSkinColor = new Color(avatar.head.eyes.eyelids.skinShape);
         setSkinColor.setRGB(avatar.skinColor);
      }
      avatar.head.facial.overlay._alpha = avatar.body.overpants.overlay._alpha = avatar.head.eyes.eyelids.overlay._alpha = avatar.lineAlpha = avatar.body.overshirt._alpha = avatar.pack._alpha = avatar.item._alpha = avatar.hand1.skinShape._alpha = avatar.hand2.skinShape._alpha = avatar.foot1.inner.skinShape._alpha = avatar.foot2.inner.skinShape._alpha = chamAlpha;
   }
   else if(chamAlpha < 100)
   {
      setSkinColor = new Color(avatar.head.eyes.eyelids.skinShape);
      setSkinColor.setRGB(avatar.skinColor);
      chamAlpha = 100;
      avatar.head.eyes.eyelids.overlay._alpha = avatar.lineAlpha = avatar.body.overshirt._alpha = avatar.pack._alpha = avatar.item._alpha = avatar.hand1.skinShape._alpha = avatar.hand2.skinShape._alpha = avatar.foot1.inner.skinShape._alpha = avatar.foot2.inner.skinShape._alpha = chamAlpha;
   }
   if(!_parent.pausedGame)
   {
      if(npc && Static != true)
      {
         chooseTarget();
      }
      if(_parent.useTargetControl || noHits || npc)
      {
         targetControl();
      }
      else
      {
         mouseControl();
      }
      horMove();
      avatar._rotation -= spin;
      if(climbing)
      {
         roll();
      }
      else
      {
         verMove();
      }
      dust();
      blink();
      if(upIsDown)
      {
         if(canClimb)
         {
            climb();
         }
         else if(flying && vSpeed >= -12 && !hurting)
         {
            if(jumping == false)
            {
               ground = baseGround;
               jumping = true;
               charState = "jump";
               avatar.gotoAndPlay("falling");
               vSpeed -= 10;
            }
            if(mouseY < -120)
            {
               vAccel = -1.5;
            }
            else
            {
               vAccel = 0;
               vSpeed *= 0.7;
            }
            if(vSpeed < -10)
            {
               vSpeed = -10;
            }
            if(Math.abs(mouseX) > 20)
            {
               this._xscale = (- charScale) * mouseX / Math.abs(mouseX);
            }
            jet();
         }
         else if(_parent.diving && !hurting)
         {
            if(!jumping)
            {
               ground = baseGround;
               jumping = true;
               charState = "jump";
               avatar.gotoAndPlay("tread");
               vSpeed -= 8;
            }
            if(!mouseFollow)
            {
               if(mouseY < -120)
               {
                  vAccel = -0.8;
               }
               if(vSpeed < -15)
               {
                  vSpeed = -15;
               }
            }
         }
         else if(soaring && !hurting)
         {
            if(!jumping)
            {
               ground = baseGround;
               jumping = true;
               charState = "jump";
               avatar.gotoAndPlay("soar");
               vSpeed -= 10;
            }
            if(!mouseFollow)
            {
               if(mouseY < -120)
               {
                  vAccel = -1.5;
               }
               if(vSpeed < -15)
               {
                  vSpeed = -15;
               }
            }
         }
         else
         {
            up();
            vAccel = _parent.gravity;
         }
      }
      else if(downIsDown)
      {
         if(!swimming)
         {
            if(canClimb && climbBase != true)
            {
               climbDown();
            }
            else if(_parent.useTargetControl || canDrop)
            {
               down();
            }
            else if(jumping == false)
            {
               hit._yscale = 50;
               duck();
               climbing = false;
            }
         }
         vAccel = _parent.gravity;
      }
      else
      {
         hit._yscale = 100;
         dropping = false;
         if(charState == "duck" && Math.abs(spin) < 24)
         {
            avatar.play();
         }
         ducking = false;
         vAccel = _parent.gravity;
      }
      if(leftIsDown)
      {
         leftRight(-1);
      }
      else if(rightIsDown)
      {
         leftRight(1);
      }
      else
      {
         halted();
      }
   }
   if(!_root.loadProgress._visible && warping)
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         this._alpha = 100;
         glow.strength -= 0.1;
         this.filters = filtersArray;
         if(glow.strength <= 0)
         {
            warping = false;
            avatar.FunBrain_so.data.timeWarp = false;
            glow = null;
            this.filters = filtersArray;
            avatar.setParts();
         }
      }
   }
   swapCharDepths();
   dir = Math.abs(this._xscale) / this._xscale;
   if(flames)
   {
      flames._xscale = 100 * dir;
   }
}
function setGlow()
{
   warping = true;
   glow.strength = 2;
   this.filters = filtersArray;
   this._alpha = 0;
}
function action(frameName)
{
   if(charState != "jump")
   {
      charState = "action";
      avatar.gotoAndPlay(frameName);
   }
}
function changeSkinColor(newColor)
{
   avatar.skinColor = newColor;
   rgb = avatar.hexToRgb(avatar.skinColor);
   red = rgb.red * 0.8;
   green = rgb.green * 0.8;
   blue = rgb.blue * 0.8;
   avatar.lineColor = avatar.rgbToHex(red,green,blue);
   avatar.savePartsToSO();
   avatar.setParts();
   action("pop");
}
function followPlayer(targetChar)
{
   following = true;
   targetHor = true;
   targetVer = true;
   targetPlayer = targetChar;
   baseGround = targetChar.baseGround;
}
function swapCharDepths()
{
   if(npc && !isMasked)
   {
      if(this._y > _parent.char._y + 10 && this.getDepth() < _parent.char.getDepth())
      {
         this.swapDepths(_parent.char);
      }
      else if(this._y <= _parent.char._y + 10 && this.getDepth() > _parent.char.getDepth())
      {
         this.swapDepths(_parent.char);
      }
   }
}
function grappleShoot()
{
   grappling = false;
   _root.takeClick._visible = true;
   _parent.panChar = _parent.hook;
   _parent.hook._visible = true;
   avatar.body.overshirt._visible = false;
   _parent.hook._x = this._x;
   _parent.hook._y = this._y - 50;
   _parent.hook.radians = Math.atan((_root.pointer.delY + 50) / _root.pointer.delX);
   if(_root.pointer.delX > 0)
   {
      _parent.hook.radians += 3.141592653589793;
   }
   _parent.hook.onEnterFrame = function()
   {
      this._rotation += 20;
      this._x += -50 * Math.cos(this.radians);
      this._y += -50 * Math.sin(this.radians);
      drawLine();
      if(this._x < 0 || this._x > _parent.rightLimit || this._y < 0 || this._y > _parent.downLimit)
      {
         clearGrapple();
      }
      this.coordinates.x = 0;
      this.coordinates.y = 0;
      this.localToGlobal(this.coordinates);
      if(this._y > baseGround)
      {
         this.onEnterFrame = grappleCheck;
         _parent.panChar = _parent.char;
         _root.takeClick._visible = false;
         this._y = baseGround;
         this.currentHit = null;
      }
      var _loc4_;
      for(var _loc5_ in this._parent)
      {
         _loc4_ = this._parent[_loc5_];
         if(_loc4_.id == "hit" && (_loc4_.funcName == "platformHit" || _loc4_.funcName == "platformMovingHit" || _loc4_.funcName == "ceilingHit" || _loc4_.funcName == "wallHit" || _loc4_.funcName == "grappleHit"))
         {
            if(_loc4_.hitTest(this.coordinates.x,this.coordinates.y,true))
            {
               this.onEnterFrame = grappleCheck;
               _parent.panChar = _parent.char;
               _root.takeClick._visible = false;
               this.currentHit = null;
               if(_loc4_.funcName == "platformHit" || _loc4_.funcName == "platformMovingHit")
               {
                  this._y = _loc4_._y + (this._x - _loc4_._x) * Math.tan(_loc4_._rotation * 3.141592653589793 / 180);
                  this.currentHit = _loc4_;
                  this.startX = this._x - _loc4_._x;
               }
            }
         }
         else if(_loc4_.id == "hit" && _loc4_.funcName == "enemyHit" && _loc4_.comicSound == "zap")
         {
            if(_loc4_.hit.hitTest(this))
            {
               _loc4_.chooseTarget();
               clearGrapple();
               _root.showSound("zap",this._x,this._y);
            }
         }
      }
   };
}
function grapple()
{
   if(grappling)
   {
      if(this.currentHit.funcName == "platformMovingHit")
      {
         this._x = this.currentHit._x + this.startX;
         this._y = this.currentHit._y;
      }
      this.delX = this._x - _X;
      this.delY = this._y - (_Y - 50);
      this.dist = Math.sqrt(this.delX * this.delX + this.delY * this.delY);
      this.radians = Math.atan(this.delY / this.delX);
      if(this.delX > 0)
      {
         this.radians += 3.141592653589793;
      }
      this.accelX = -3 * Math.cos(this.radians);
      this.accelY = -3 * Math.sin(this.radians);
      maxSpeed = 30;
      speed += this.accelX;
      vSpeed += this.accelY;
      drawLine();
      if(mouseFollow || !jumping || this.dist < 50 || hurting)
      {
         clearGrapple();
      }
   }
   else
   {
      clearGrapple();
   }
}
function grappleCheck()
{
   if(this.currentHit.funcName == "platformMovingHit")
   {
      this._x = this.currentHit._x + this.startX;
      this._y = this.currentHit._y;
   }
   drawLine();
   if(jumping && !grappling)
   {
      grappling = true;
      mouseFollow = false;
      airControl = false;
      maxSpeed = runMaxSpeed;
      this.onEnterFrame = grapple;
   }
   if(hurting)
   {
      clearGrapple();
   }
}
function groundCheck()
{
   drawLine();
   if(!jumping)
   {
      this.onEnterFrame = grappleCheck;
   }
}
function drawLine()
{
   grappleX = _X + _xscale / charScale * avatar.body._x * 0.36;
   grappleY = _Y + avatar._y + avatar.body._y * 0.36;
   _parent.lines.clear();
   _parent.lines.lineStyle(4,0,50);
   _parent.lines.moveTo(_parent.hook._x,_parent.hook._y);
   _parent.lines.lineTo(grappleX,grappleY);
   _parent.lines.lineStyle(2,16777215,50);
   _parent.lines.moveTo(_parent.hook._x,_parent.hook._y);
   _parent.lines.lineTo(grappleX,grappleY);
}
function clearGrapple()
{
   _root.navBar.grappleHit._visible = false;
   grappling = false;
   _parent.panChar = this;
   _root.takeClick._visible = false;
   if(_parent.hook._visible)
   {
      _parent.hook.onEnterFrame = function()
      {
         this._rotation += (- this._rotation) / 4;
         this.delX = this._x - _X;
         this.delY = this._y - (_Y - 50);
         this.dist = Math.sqrt(this.delX * this.delX + this.delY * this.delY);
         this.radians = Math.atan(this.delY / this.delX);
         if(this.delX > 0)
         {
            this.radians += 3.141592653589793;
         }
         if(this.dist > 100)
         {
            this._x += 100 * Math.cos(this.radians);
            this._y += 100 * Math.sin(this.radians);
            drawLine();
         }
         else
         {
            delete this.onEnterFrame;
            this._visible = false;
            avatar.body.overshirt._visible = true;
            _parent.lines.clear();
         }
      };
   }
}
function paintPink()
{
   delete _parent.char.onPress;
   if(!_parent.common)
   {
      delete _parent.char.onRollOver;
   }
   _parent.char.targetPlayer = this;
   _root.useWardrobe = false;
   _root.usePinkPainter = false;
   _root.navBar.wardrobeSelect._visible = false;
   _root.navBar.wardrobeDim._visible = false;
   this.avatar.hairFrame = "sponsorFLoct2";
   this.avatar.shirtFrame = "sponsorFLoct2";
   this.avatar.pantsFrame = "sponsorFLoct2";
   this.avatar.setParts();
   this.action("pop");
}
function accessCharOutfit()
{
   _root.accessCharOutfit = true;
   _root.isModel = true;
   _root.modelLook = this.avatar.getLook().split(",");
   if(_root.usePinkPainter)
   {
      this.paintPink();
   }
   else if(_root.useSelectCharacter)
   {
      _root.selectedCharacter = this;
      _root.selectCharacter();
   }
   else if(_root.useWardrobe && !isCreature && !foreigner)
   {
      this._parent.char.targetPlayer = this;
      _root.popup("wardrobe.swf",false);
      _root.useWardrobe = false;
      _root.navBar.wardrobeSelect._visible = false;
      _root.navBar.wardrobeDim._visible = false;
   }
   else
   {
      _root.useWardrobe = false;
      _root.navBar.wardrobeSelect._visible = false;
      _root.navBar.wardrobeDim._visible = false;
      _root.hideMenu();
      _root.hideChat();
      _root.responding = false;
      if(this._parent.red5)
      {
         if(!npc)
         {
            if(_root.server)
            {
               _root.server.call("actUser",null,this.login,"comeup");
            }
         }
         else if(_root.server)
         {
            _root.server.call("actUser",null,this._name,"npcact");
         }
      }
      else
      {
         _root.hideSay(this._parent.char.targetPlayer);
         _root.hideSay(this._parent.char);
         this._parent.char.targetHor = true;
         this._parent.char.targetVer = true;
         this._parent.char.tracking = true;
         this._parent.char.targetPlayer = this;
         this._parent.useTargetControl = true;
         targeted = true;
      }
   }
}
function chooseChats()
{
   chats = [];
   i = 1;
   while(i <= numChats)
   {
      chats.push(this["chat" + i]);
      i++;
   }
   i = 1;
   while(i <= 3)
   {
      curChatNum = Math.floor(Math.random() * chats.length);
      curChat = chats[curChatNum];
      this["q" + i] = curChat[0];
      this["a" + i] = curChat[1];
      chats.splice(curChatNum,1);
      i++;
   }
}
function setDefaultDialogue()
{
   if(char.avatar.checkEvent("steam_sprocketTalks"))
   {
      interaction = "chat";
      chooseChats();
      if(_root.desc == "CaptainsRoom" || _root.desc == "SteamOffice" || _root.desc == "SteamShop" || _root.desc == "ZacksRoom" || _root.desc == "SteamGarage")
      {
         targetFunction = function()
         {
            changeFace(2);
         };
      }
      else
      {
         targetFunction = function()
         {
            chooseChats();
            changeFace(2);
         };
      }
      askFunction1 = askFunction2 = askFunction3 = function()
      {
         changeFace(1);
      };
      _parent.initSprocketTalk();
   }
   else
   {
      interaction = "chat";
      q1 = "So, what\'s your name?";
      a1 = "...";
      q2 = "It\'s awfully quiet\naround here, huh?";
      a2 = "...";
      q3 = "Ah, the silent type.\nAre you, um, broken\nor something?";
      a3 = "...";
      targetFunction = function()
      {
         changeFace(2);
      };
      askFunction1 = askFunction2 = askFunction3 = function()
      {
         changeFace(3);
      };
   }
}
function moveSprocket()
{
   if(!_parent.pausedGame)
   {
      body.t += 0.1;
      body._y = body.by + 4 * Math.sin(body.t);
      char = _parent.char;
      if(targetClip != char)
      {
         tx = targetClip._x + targetOffset;
         ty = targetClip._y;
      }
      else if(engaged || targeted)
      {
         if(Math.abs(_X - char._x) > 110)
         {
            tx = char._x - 110 * char.dir;
         }
         if(!char.jumping)
         {
            ty = char._y;
         }
      }
      else if(!(_parent.useTargetControl && _parent.roomName != "Ad Ground Horizontal"))
      {
         tx = char._x + 250 * char.dir;
         ty = char._y - 20;
         if(faceFrame != 1)
         {
            changeFace(1);
         }
      }
      if(_X > targetClip._x)
      {
         _xscale = 100;
      }
      else
      {
         _xscale = -100;
      }
      dir = Math.abs(_xscale) / _xscale;
      ax = (tx - _X) / 50;
      ay = (ty - _Y) / 50;
      if(ax > aMax)
      {
         ax = aMax;
      }
      else if(ax < - aMax)
      {
         ax = - aMax;
      }
      if(ay > aMax)
      {
         ay = aMax;
      }
      else if(ay < - aMax)
      {
         ay = - aMax;
      }
      vx += ax;
      vy += ay;
      vx *= damp;
      vy *= damp;
      _X = _X + vx;
      _Y = _Y + vy;
      body._rotation = dir * vx;
   }
}
function changeFace(whichFrame)
{
   faceFrame = whichFrame;
   body.head.gotoAndPlay(1);
   switch(whichFrame)
   {
      case 1:
         body.arm1.rotations = [0,0,0];
         body.arm2.rotations = [0,0,0];
         break;
      case 2:
         body.arm1.rotations = [-30,50,-10];
         body.arm2.rotations = [-25,60,-15];
         break;
      case 3:
         body.arm1.rotations = [-60,160,-30];
         body.arm2.rotations = [-70,160,-40];
         break;
      case 4:
         body.arm1.rotations = [30,60,40];
         body.arm2.rotations = [40,75,50];
         break;
      case 5:
         body.arm1.rotations = [-70,80,70];
         body.arm2.rotations = [-55,110,80];
         break;
      case 6:
         body.arm1.rotations = [0,0,0];
         body.arm2.rotations = [0,0,0];
         break;
      case 7:
         body.arm1.rotations = [85,0,50];
         body.arm2.rotations = [90,0,45];
      default:
         return;
   }
}
function setArms()
{
   body.arm1.t = 0;
   body.arm2.t = 0.5;
   body.arm1.rotations = [0,0,0];
   body.arm2.rotations = [0,0,0];
   body.arm1.onEnterFrame = moveArm;
   body.arm2.onEnterFrame = moveArm;
}
function moveArm()
{
   this.t += 0.2;
   this._rotation += (this.rotations[0] + 4 * Math.sin(this.t) - this._rotation) / 4;
   this.forearm._rotation += (this.rotations[1] + 4 * Math.sin(this.t - 1) - this.forearm._rotation) / 4;
   this.forearm.hand._rotation += (this.rotations[2] + 4 * Math.sin(this.t - 2) - this.forearm.hand._rotation) / 4;
}
function hologramCharacter(c, facing)
{
   changeFace(6);
   targetOffset = facing * 90;
   c._x = c.targetX = _X - targetOffset;
   c._y = c.targetY = c.ground = _Y;
   targetClip = c;
   var _loc2_ = new flash.geom.ColorTransform();
   _loc2_.rgb = 3573759;
   _loc2_.redMultiplier = _loc2_.redOffset / 255;
   _loc2_.greenMultiplier = _loc2_.greenOffset / 255;
   _loc2_.blueMultiplier = _loc2_.blueOffset / 255;
   _loc2_.redOffset /= 2;
   _loc2_.greenOffset /= 2;
   _loc2_.blueOffset /= 2;
   var _loc4_ = new flash.geom.Transform(c);
   _loc4_.colorTransform = _loc2_;
   var _loc3_ = new flash.filters.GlowFilter(10405375,1,10,10,1,1);
   c.filters = [_loc3_];
   c._visible = false;
   c.wait = 0;
   c.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 20)
      {
         c._visible = true;
         hologramFunction();
      }
      if(Math.random() < 0.5)
      {
         this._alpha = Math.random() * 30 + 50;
      }
   };
}
function stopHologram(c)
{
   body.head.face.gotoAndStop(1);
   changeFace(1);
   targetOffset = 10;
   targetClip = char;
   delete c.onEnterFrame;
   c._visible = false;
}
isPlayer = true;
if(this._name == "char")
{
   isChar = true;
}
var npc;
if(isChar != true && _parent.home != true && interaction != "none")
{
   if(_parent.red5)
   {
      if(!npc)
      {
         this.onRollOver = function()
         {
            _root.useArrow();
            _root.navBar.userInfo.showInfo(this.login,this.avatar.getLook());
         };
         this.onRollOut = function()
         {
            _root.navBar.userInfo.hideInfo();
         };
      }
   }
   else
   {
      this.onRollOver = _root.useArrow;
   }
   this.onPress = function()
   {
      if(_root.usePinkPainter)
      {
         paintPink();
      }
      else if(_root.useSelectCharacter)
      {
         _root.selectedCharacter = this;
         _root.selectCharacter();
      }
      else if(_root.useWardrobe && !isCreature && !foreigner)
      {
         _parent.char.targetPlayer = this;
         _root.popup("wardrobe.swf",false);
         _root.useWardrobe = false;
         _root.navBar.wardrobeSelect._visible = false;
         _root.navBar.wardrobeDim._visible = false;
      }
      else
      {
         _root.useWardrobe = false;
         _root.navBar.wardrobeSelect._visible = false;
         _root.navBar.wardrobeDim._visible = false;
         _root.hideMenu();
         _root.hideChat();
         _root.responding = false;
         if(_parent.red5)
         {
            if(!npc)
            {
               if(_root.server)
               {
                  _root.server.call("actUser",null,this.login,"comeup");
               }
            }
            else if(_root.server)
            {
               _root.server.call("actUser",null,this._name,"npcact");
            }
         }
         else
         {
            _root.hideSay(_parent.char.targetPlayer);
            _root.hideSay(_parent.char);
            _parent.char.targetHor = true;
            _parent.char.targetVer = true;
            _parent.char.tracking = true;
            _parent.char.trackingClip = false;
            _parent.char.targetPlayer = this;
            _parent.useTargetControl = true;
            targeted = true;
         }
      }
   };
}
if(_parent.red5 && isChar)
{
   this.onRollOver = function()
   {
      _root.useArrow();
      _root.navBar.userInfo.showInfo(this.avatar.loadLogin(),this.avatar.getLook());
   };
   this.onRollOut = function()
   {
      _root.navBar.userInfo.hideInfo();
   };
}
onMouseDown = function()
{
   if(!_root.takeClick._visible)
   {
      airControl = true;
   }
};
baseGround = _parent.baseGround;
padding = 20;
fastSpin = 24;
slowSpin = 12;
highJump = -26;
minJump = -12;
if(_parent.useTargetControl)
{
   lowJump = -26;
}
else
{
   lowJump = -22;
}
walkMaxSpeed = 6;
runMaxSpeed = 20;
maxVSpeed = 30;
climbSpeed = 8;
lowAccel = 0.5;
highAccel = 1;
skidSpeed = 10;
avatarStartY = avatar._y;
dir = 1;
charScale = this._yscale;
charState = null;
speed = 0;
maxSpeed = walkMaxSpeed;
accel = 0;
drag = baseDrag;
vSpeed = 0;
vAccel = _parent.gravity;
ground = baseGround;
spin = 0;
jumping = false;
airControl = false;
falling = false;
runWait = 0;
dropping = false;
jumpSpeed = 0;
pushLeft = false;
pushRight = false;
canClimb = false;
climbing = false;
climbBase = false;
dropWait = 0;
leftIsDown = false;
rightIsDown = false;
upIsDown = false;
downIsDown = false;
var coordinates = new Object();
targetX = this._x;
targetY = this._y;
mouseX = 0;
mouseY = 0;
targetHor = false;
targetVer = false;
var targetPlayer = null;
var targetClip = null;
var targetFunction = null;
var sayFunction = null;
var reachedTargetFunction = null;
tracking = false;
trackingClip = false;
rolling = false;
hurting = false;
ducking = false;
springing = false;
flying = false;
soaring = false;
gliding = false;
engaged = false;
mouseFollow = false;
swimming = false;
targeted = false;
speedFactor = 1;
actionMMO = null;
var glow = new flash.filters.GlowFilter(16777215,1,100,100,0,1,true);
var blur = new flash.filters.BlurFilter(0,0,1);
filtersArray = [glow,blur];
var chamPoint1 = new flash.geom.Point();
var chamPoint2 = new flash.geom.Point();
var chamPoint3 = new flash.geom.Point();
chamColorNum1 = 0;
chamColorNum2 = 0;
chamColorNum3 = 0;
chamColor1 = 0;
chamColor2 = 0;
chamColor3 = 0;
chamAlpha = 100;
grappling = false;
_parent.hook._visible = false;
char = _parent.char;
if(_root.desc != "Hibernation2" && char.avatar.checkEvent("steam_openedHibernation"))
{
   this.unloadMovie();
   return undefined;
}
tx = 0;
ty = 0;
vx = 0;
vy = 0;
ax = 0;
ay = 0;
aMax = 4;
damp = 0.8;
body.t = 0;
body.by = body._y;
charScale = 150;
faceFrame = 1;
targetClip = char;
lookTarget = char;
targetOffset = 10;
isRobot = true;
foreigner = true;
chat1 = ["How\'s it going, Sprocket?","I\'m worried about\nmy friend, Zack."];
chat2 = ["Where do you\nthink everyone went?","I do not know.\nPlease find Zack!"];
chat3 = ["All this busted old stuff\ngives me the creeps.","Agreed, I\'m shaking\nin my bolts."];
chat4 = ["What do you like\nto do for fun?","Robot exercises. Like\nsteam stretches, crank curls,\nand pendulum pull-ups."];
chat5 = ["So what did you do\naround here all day,\nall by yourself?","I have been composing my\nautobiography. I think it\nwill be called \'\'I, Robot.\'\'"];
chat6 = ["Being able to fly\nall the time must be\npretty awesome huh?","I could say the same\nthing about walking."];
chat7 = ["Awful quiet around here.\nToo quiet... it feels like something\nbad is going to happen.","I\'m afraid something bad already\nhas happened--and I\'m afraid\nthere\'s more to come."];
chat8 = ["This place is so deserted.","There was a time when steam pumped\nand children played and men and\nwomen worked. It was glorious!"];
chat9 = ["I\'m scared Sprocket...","I too feel the emotion\nfear, my new friend."];
chat10 = ["Why are your\narms so skinny?","Why is your head so big?"];
chat11 = ["Do you think everyone\nis somewhere safe?","I do not know."];
numChats = 11;
onEnterFrame = moveSprocket;
setArms();
setDefaultDialogue();
_parent.initSprocket();
_X = targetClip._x;
_Y = targetClip._y;
