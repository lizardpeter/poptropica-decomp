function init()
{
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      _root.camera.scene.loseGame();
   };
   loseScreen._visible = false;
   winScreen._visible = false;
   instructions.onRollOver = _root.useArrow;
   instructions.onRelease = function()
   {
      this._visible = false;
   };
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   takeClick.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   takeClick._visible = false;
}
function setBases()
{
   i = 1;
   while(i <= 3)
   {
      base = this["base" + i];
      base.sections = new Array();
      base.onRollOver = _root.useArrow;
      base.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      base.onPress = selectBase;
      i++;
   }
   base1.sections = [section1,section2,section3,section4];
}
function setSections()
{
   i = 1;
   while(i <= 4)
   {
      section = this["section" + i];
      section.h = section._height - 2.2;
      section.num = i;
      i++;
   }
   section1.tr = 3;
   section2.tr = 18;
   section3.tr = 25;
   section4.tr = 35;
}
function setArms()
{
   claw.arm2._xscale *= -1;
   claw.arm1.onEnterFrame = function()
   {
      if(holdingSection)
      {
         this._rotation += (- targetSection.tr - this._rotation) / 4;
      }
      else
      {
         this._rotation += (- this._rotation) / 4;
      }
      claw.arm2._rotation = - this._rotation;
   };
}
function pickUp()
{
   takeClick._visible = true;
   holdingSection = true;
   targetBase.sections.pop();
   targetSection.onEnterFrame = followClaw;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 10)
      {
         takeClick._visible = false;
         delete onEnterFrame;
         makeDebris(targetSection,7);
         easeClipTo(claw,claw._x,clawStartY);
      }
   };
}
function putDown()
{
   takeClick._visible = true;
   holdingSection = false;
   targetBase.sections.push(targetSection);
   targetSection.t = 0;
   targetSection.shakeMag = 4;
   targetSection.onEnterFrame = settle;
   targetSection._x = claw.gx;
   targetSection._y = claw.gy + targetSection.h;
   targetSection = null;
   easeClipTo(claw,claw._x,clawStartY);
}
function settle()
{
   this.t += 0.5;
   this._rotation = this.shakeMag * Math.sin(this.t);
   this.shakeMag -= 0.2;
   if(this.shakeMag <= 0)
   {
      delete this.onEnterFrame;
      this._rotation = 0;
      takeClick._visible = false;
      i = 1;
      while(i < targetBase.sections.length)
      {
         if(targetBase.sections[i].num < targetBase.sections[i - 1].num)
         {
            showLoseScreen();
            destroyTower();
            return undefined;
         }
         i++;
      }
      if(base3.sections.length >= 4)
      {
         showWinScreen();
      }
   }
}
function destroyTower()
{
   i = 0;
   while(i < targetBase.sections.length)
   {
      curSection = targetBase.sections[i];
      curSection.vr = i / 2 + 0.5;
      curSection.vx = curSection.vr;
      curSection.vy = 0;
      curSection.onEnterFrame = sectionFall;
      i++;
   }
}
function sectionFall()
{
   this._rotation += this.vr;
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y >= ground)
   {
      this._y = ground;
      this.vy = 0;
      this.vx = 0;
      if(this.num == 1)
      {
         this.vr = (- this._rotation) / 4;
      }
      else
      {
         this.vr *= 1.1;
      }
      if(!this.hitGround)
      {
         this.hitGround = true;
         makeDebris(this,4);
      }
   }
   if(Math.abs(this._rotation) > 90)
   {
      this.vr = 0;
   }
}
function showLoseScreen()
{
   takeClick._visible = true;
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   takeClick.onRollOver();
   loseScreen._alpha = 0;
   loseScreen._visible = true;
   loseScreen.btnTryAgain.onRollOver = loseScreen.btnGiveUp.onRollOver = _root.useArrow;
   loseScreen.btnTryAgain.onRelease = function()
   {
      play();
   };
   loseScreen.btnGiveUp.onRelease = function()
   {
      _root.closePopup();
   };
   loseScreen.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function showWinScreen()
{
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      _root.camera.scene.winGame();
   };
   winScreen.onRollOver = _root.useArrow;
   winScreen.onRelease = function()
   {
      _root.closePopup();
   };
   takeClick._visible = true;
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   takeClick.onRollOver();
   winScreen._alpha = 0;
   winScreen._visible = true;
   winScreen.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function followClaw()
{
   this._x = claw._x;
   this._y = claw._y + this.h;
}
function selectBase()
{
   targetBase = this;
   delete onEnterFrame;
   targetBase.dropOffset = 0;
   i = 0;
   while(i < targetBase.sections.length)
   {
      targetBase.dropOffset += targetBase.sections[i].h;
      i++;
   }
   var _loc2_ = targetBase._y - targetBase.dropOffset - 100;
   if(holdingSection)
   {
      _loc2_ -= targetSection.h;
   }
   if(_loc2_ < clawStartY)
   {
      _loc2_ = clawStartY;
   }
   easeClipTo(claw,this._x,_loc2_,dropClaw);
}
function dropClaw()
{
   if(holdingSection)
   {
      easeClipTo(claw,targetBase._x,targetBase._y - targetBase.dropOffset - targetSection.h,putDown);
   }
   else if(targetBase.sections.length > 0)
   {
      targetSection = targetBase.sections[targetBase.sections.length - 1];
      easeClipTo(claw,targetSection._x,targetSection._y - targetSection.h,pickUp);
   }
}
function makeDebris(clip, num)
{
   if(num == undefined)
   {
      num = 8;
   }
   i = 1;
   while(i <= num)
   {
      debris = attachMovie("Debris","debris" + getNextHighestDepth(),getNextHighestDepth());
      debris.dx = Math.random() * clip._width - clip._width / 2;
      debris.dy = Math.random() * 20 - 20;
      debris._x = clip._x + debris.dx;
      debris._y = clip._y + debris.dy;
      debris.vx = debris.dx / 5;
      debris.vy = debris.dy / 5;
      debris._xscale = Math.random() * 50 + 75;
      debris._yscale = Math.random() * 50 + 75;
      debris.onEnterFrame = moveDebris;
      i++;
   }
}
function moveDebris()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx * 4;
   if(this._y >= ground)
   {
      if(this.vy < 0.5)
      {
         this.removeMovieClip();
      }
      this._y = ground;
      this.vy *= -0.3;
   }
}
function easeClipTo(clip, gx, gy, onComplete)
{
   clip.dx = gx - clip._x;
   clip.dy = gy - clip._y;
   clip.d = Math.sqrt(clip.dx * clip.dx + clip.dy * clip.dy);
   clip.steps = Math.round(clip.d / 15) + 1;
   if(clip.d > 5)
   {
      clip.steps += 7;
   }
   clip.speed = 3.141592653589793 / clip.steps;
   clip.t = 3.141592653589793;
   clip.bx = clip._x;
   clip.by = clip._y;
   clip.gx = gx;
   clip.gy = gy;
   clip.onComplete = onComplete;
   clip.onEnterFrame = function()
   {
      this.t += this.speed;
      this._x = this.bx + (this.gx - this.bx) * (Math.cos(this.t) + 1) / 2;
      this._y = this.by + (this.gy - this.by) * (Math.cos(this.t) + 1) / 2;
      this._rotation = (- this.dx) * Math.sin(this.t) / 30;
      if(this.t >= 6.283185307179586)
      {
         delete this.onEnterFrame;
         this._x = this.gx;
         this._y = this.gy;
         if(this.onComplete)
         {
            this.onComplete();
         }
      }
   };
}
var holdingSection = false;
var targetBase;
var targetSection;
var clawStartY = 80;
var ground = 470;
var gravity = 0.5;
init();
setBases();
setSections();
setArms();
