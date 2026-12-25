function init2()
{
   if(char.avatar.checkEvent("beatBoss1"))
   {
      c = 1;
      while(c <= 10)
      {
         otherChar = this["char" + c];
         delete otherChar.onEnterFrame;
         this["loader" + c].unloadClip(otherChar);
         c++;
      }
   }
   else
   {
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan",getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 108.5)
         {
            _root.takeClick._visible = false;
            delete this.onEnterFrame;
         }
         if(panWait > 93)
         {
            panChar = char;
         }
         else if(panWait > 15)
         {
            panChar = char1;
            if(char1.charState != "action")
            {
               char1.action("laugh");
            }
         }
      };
      c = 2;
      while(c <= 10)
      {
         otherChar = this["char" + c];
         otherChar._visible = false;
         c++;
      }
      char1.interaction = "phrase";
      char1.talkyText = "Hee hee! You\'ll have to move\nfast to find all of us!";
      createEmptyMovieClip("checkPos",this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x < 430 && char._y > 800)
         {
            _root.takeClick._visible = true;
            _root.hideMenu();
            _root.hideChat();
            _root.responding = false;
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            useTargetControl = true;
            char.targetPlayer = char1;
            char1.targeted = true;
            delete checkPos.onEnterFrame;
         }
      };
      char1.sayFunction = function()
      {
         charWait = 0;
         charCount = 10;
         checkPos.onEnterFrame = function()
         {
            charWait++;
            if(charWait > 5 && charCount > 0)
            {
               charWait = 0;
               nextChar = this._parent["char" + charCount];
               nextChar._x = char1._x;
               nextChar._y = nextChar.baseGround = nextChar.ground = char1._y;
               nextChar._xscale = char1._xscale;
               nextChar.maxSpeed = nextChar.runMaxSpeed;
               nextChar.clickTarget(1100,nextChar._y);
               nextChar._visible = true;
               if(charCount == 1)
               {
                  nextChar.avatar.itemFrame = 1;
                  nextChar.avatar.item.gotoAndStop(1);
                  startSmoke();
               }
               charCount--;
            }
            if(char1._x > 1000)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               createEmptyMovieClip("emoteCheck",getNextHighestDepth());
               emoteCheck.onEnterFrame = function()
               {
                  if(Math.random() * 20 < 1)
                  {
                     charNum = Math.round(Math.random() * 10);
                     this._parent["char" + charNum].action("laugh");
                  }
                  if(Math.random() * 20 < 1)
                  {
                     charNum = Math.round(Math.random() * 10);
                     this._parent["char" + charNum].action("proud");
                  }
               };
               c = 1;
               while(c <= 10)
               {
                  otherChar = this._parent["char" + c];
                  otherChar._visible = true;
                  otherChar._y = otherChar.ground = otherChar.baseGround = otherChar.targetY = otherChar.startY;
                  otherChar._x = otherChar.targetX = otherChar.startX;
                  otherChar.maxSpeed = Math.random() * 12 + 6;
                  otherChar.targetFunction = function()
                  {
                     tagChar(this);
                  };
                  checkHit = createEmptyMovieClip("checkHit" + i,getNextHighestDepth());
                  checkHit.char = otherChar;
                  checkHit.onEnterFrame = function()
                  {
                     if(this.char.hitTest(char.hit) && this.char._visible)
                     {
                        delete this.onEnterFrame;
                        tagChar(this.char);
                        this.char.targetFunction = null;
                     }
                  };
                  c++;
               }
               char1.interaction = "none";
               char1.maxSpeed = char1.walkMaxSpeed;
            }
         };
         char1.sayFunction = null;
      };
   }
}
function captureVillain()
{
   _root.takeClick._visible = false;
   _root.popup("supernews.swf",false);
}
function tagChar(clip)
{
   if(!timeOut)
   {
      numCaught++;
      if(numCaught < 10)
      {
         poof(clip);
         _root.showSound("poof",clip._x,clip._y - 100);
         delete clip.onEnterFrame;
         clip._visible = false;
      }
      else
      {
         delete emoteCheck.onEnterFrame;
         _root.takeClick._visible = true;
         clip.action("dizzy");
         canister.wait = 0;
         _root.showSound("pow",clip._x,clip._y - 100);
         canister.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               captureVillain();
               char.avatar.completeEvent("beatBoss1");
            }
         };
      }
   }
}
function startSmoke()
{
   canister._visible = true;
   canister.velX = 3;
   canister.velY = -17;
   alphaNum = 0;
   canister.onEnterFrame = function()
   {
      if(this._y < 1266)
      {
         this.velY += 1;
         this._x += this.velX;
         this._y += this.velY;
         this._rotation += -10;
      }
      else
      {
         this._y = 1266;
         this._rotation = 0;
         smoke = Smoke.duplicateMovieClip("smoke" + getNextHighestDepth(),getNextHighestDepth());
         smoke._x = this._x + 20 + Math.random() * 6;
         smoke._y = this._y - Math.random() * 6;
         smoke._xscale = smoke._yscale = Math.random() * 50 + 50;
         smoke._rotation = Math.random() * 360;
         smoke.velX = Math.random() * 4 + 8;
         smoke.velY = Math.random() * 4 - 4;
         smoke.onEnterFrame = function()
         {
            this.velX *= 0.95;
            this.velY *= 0.95;
            this._x += this.velX;
            this._y += this.velY;
            this._xscale = this._yscale += 5;
            this._alpha -= 5;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
         alphaNum += 0.06;
         smokeScreen._alpha = alphaNum;
         if(alphaNum >= 85)
         {
            timeOut = true;
            delete this.onEnterFrame;
            _root.takeClick._visible = true;
            _root.manualSay(char,"**cough cough**\nI need some fresh air!");
            char.speed = 0;
            char.mouseFollow = false;
            char.sayFunction = function()
            {
               char.exitRoom(exitClip);
            };
         }
      }
   };
}
function poof(clip)
{
   i = 1;
   while(i <= 20)
   {
      puffCount++;
      puff = Puff.duplicateMovieClip("puff" + puffCount,puffCount);
      puff._x = clip._x;
      puff._y = clip._y - 50;
      puff._rotation = Math.random() * 360;
      puff._xscale = puff._yscale = Math.random() * 40 + 80;
      puff.velX = Math.random() * 40 - 20;
      puff.velY = Math.random() * 40 - 20;
      puff.step = Math.random() * 10 + 10;
      puff.onEnterFrame = function()
      {
         this.velX *= damp;
         this.velY *= damp;
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale -= this.step;
         if(this._xscale <= 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function moveElevator()
{
   if(this._y < curTarget - 30)
   {
      elevAccel = 0.5;
   }
   else if(this._y > curTarget + 30)
   {
      elevAccel = -0.5;
   }
   else
   {
      elevAccel = 0;
      elevSpeed *= 0.8;
      if(curTarget == targetDown && this._y > curTarget || curTarget == targetUp && this._y < curTarget)
      {
         this._y = curTarget;
         delete this.onEnterFrame;
      }
   }
   if(Math.abs(elevSpeed + elevAccel) < elevMax)
   {
      elevSpeed += elevAccel;
   }
   this._y = mp._y += elevSpeed;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   i = 1;
   while(i <= 10)
   {
      curChar = this["char" + i];
      curChar.createNPC(0,0,0,0,"specific",0,null,15395562,0,"squint","prisoner2","beautymark",1,"prisoner2","prisoner1",4,1,1,1,1);
      curChar.avatar.nextFrame();
      curChar.avatar.meanEyes();
      curChar.interaction = "none";
      curChar.startX = curChar._x;
      curChar.startY = curChar._y;
      delete curChar.onRollOver;
      delete curChar.onPress;
      delete curChar.onRelease;
      i++;
   }
   char1.avatar.itemFrame = "canister";
   char1.avatar.setParts();
   char1._x = char1.targetX = 120;
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1262;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2692;
upLimit = 0;
downLimit = 1308;
roomName = "The Bank";
roomNo = 101;
hasItems = false;
numCaught = 0;
timeOut = false;
canister.onRollOver = _root.useArrow;
canister.onRelease = function()
{
   _root.manualSay(char,"I\'d better hurry\nbefore I\'m smoked out!");
};
canister._visible = false;
puffCount = 500;
damp = 0.7;
targetUp = 372;
targetDown = baseGround;
curTarget = targetUp;
elevMax = 7;
elevSpeed = 0;
elevAccel = 0;
btnDown.onRollOver = btnUp.onRollOver = elevator.btnDown.onRollOver = elevator.btnUp.onRollOver = _root.useArrow;
btnDown.onRelease = elevator.btnUp.onRelease = function()
{
   this.nextFrame();
   btnUp.prevFrame();
   elevator.btnDown.prevFrame();
   curTarget = targetUp;
   elevator.onEnterFrame = moveElevator;
};
btnUp.onRelease = elevator.btnDown.onRelease = function()
{
   this.nextFrame();
   btnDown.prevFrame();
   elevator.btnUp.prevFrame();
   curTarget = targetDown;
   elevator.onEnterFrame = moveElevator;
};
_root.makeBackground();
var Chars = new Array();
numChars = 10;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
