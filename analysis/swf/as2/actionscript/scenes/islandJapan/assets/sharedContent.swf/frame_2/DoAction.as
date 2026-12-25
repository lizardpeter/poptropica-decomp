function loadNinjaMenu()
{
   function movieLoaded(menu)
   {
      loader.removeListener(this);
      delete loader;
      delete this.onLoadInit;
      ninjaMenuLoaded();
   }
   var loader = new MovieClipLoader();
   loader.addListener(this);
   this.onLoadInit = movieLoaded;
   this.ninjaMenu = _root.createEmptyMovieClip("ninjaMenu",_root.popupBackDepth - 5);
   ninjaMenu.loadMovie("scenes/islandJapan/assets/ninjaMenu.swf");
   loader.loadClip("scenes/islandJapan/assets/ninjaMenu.swf",ninjaMenu);
}
function ninjaMenuLoaded()
{
   scene.hitManager = new NinjaHitManager(scene,scene.char);
   scene.ninjaMenuLoaded();
   scene.hitManager.doStart();
   setNinja();
   _root.nextFrame();
}
function setNinja()
{
   char.avatar.gotoAndPlay("standNinja");
   char.animationFrameSuffix = "Ninja";
   char.fastSpin = 24;
   char.slowSpin = 24;
   i = 1;
   while(i <= 2)
   {
      hand = char.avatar["hand" + i];
      hand.createEmptyMovieClip("shuko",10);
      hand.shuko.loadMovie("scenes/islandJapan/assets/shuko.swf");
      i++;
   }
}
function throwBomb()
{
   if(throwingObject || _root.takeClick._visible)
   {
      return undefined;
   }
   throwingObject = true;
   if(char.charState != null)
   {
      char.action("blockNinja");
   }
   sb = attachMovie("SmokeBomb","sb" + getNextHighestDepth(),getNextHighestDepth());
   sb._x = char._x;
   sb._y = char._y - 35;
   var _loc4_ = _xmouse - sb._x;
   var _loc3_ = _ymouse - sb._y;
   var _loc2_ = Math.atan2(_loc3_,_loc4_);
   sb.vx = 22 * Math.cos(_loc2_);
   sb.vy = 22 * Math.sin(_loc2_);
   sb._x += sb.vx;
   sb._y += sb.vy;
   sb.coordinates = new Object();
   sb.onEnterFrame = moveSmokeBomb;
   panToThrow(sb);
}
function moveSmokeBomb()
{
   this.coordinates.x = 0;
   this.coordinates.y = 0;
   this.localToGlobal(this.coordinates);
   this.vy += scene.gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx * 0.5;
   for(var _loc2_ in scene)
   {
      hitClip = scene[_loc2_];
      if(hitClip.funcName == "platformHit" && hitClip.hitTest(this.coordinates.x,this.coordinates.y - 20,true))
      {
         explodeSmokeBomb(this);
      }
      else if((hitClip.ninjaHit == "GrabHit" || hitClip.funcName == "wallHit") && hitClip.hitTest(this.coordinates.x,this.coordinates.y,true))
      {
         explodeSmokeBomb(this);
      }
   }
   if(this._y > scene.baseGround)
   {
      explodeSmokeBomb(this);
   }
}
function explodeSmokeBomb(clip)
{
   var _loc3_;
   var _loc2_;
   var _loc4_;
   if(scene.numSceneChars)
   {
      i = 1;
      while(i <= scene.numSceneChars)
      {
         curChar = scene["char" + i];
         if(curChar.isEnemy)
         {
            _loc3_ = curChar._x - clip._x;
            _loc2_ = curChar._y - 50 - clip._y;
            _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
            if(_loc4_ < 150)
            {
               blindEnemy(curChar);
            }
         }
         i++;
      }
   }
   i = 1;
   while(i <= 6)
   {
      smoke = attachMovie("Smoke","smoke" + getNextHighestDepth(),getNextHighestDepth());
      smoke._x = clip._x + Math.random() * 10 - 5;
      smoke._y = clip._y + Math.random() * 8 - 6;
      smoke.vx = (smoke._x - clip._x) * 1.5;
      smoke.vy = (smoke._y - clip._y) * 1.5;
      smoke._rotation = Math.random() * 360;
      smoke._xscale = smoke._yscale = Math.random() * 50 + 100;
      smoke.onEnterFrame = moveSmoke;
      i++;
   }
   delete clip.onEnterFrame;
   clip.removeMovieClip();
   endPanToThrow(20);
}
function moveSmoke()
{
   this.vy += -0.1;
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 6;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function panToThrow(clip)
{
   throwPan = scene.createEmptyMovieClip("throwPan",scene.getNextHighestDepth());
   scene.panChar = throwPan;
   _root.takeClick._visible = true;
   throwPan.throwObject = clip;
   throwPan.onEnterFrame = function()
   {
      this._x = this.throwObject._x;
      this._y = this.throwObject._y;
   };
   char.airControl = false;
}
function endPanToThrow(waitTime)
{
   throwPan.wait = 0;
   throwPan.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > waitTime)
      {
         _root.takeClick._visible = false;
         throwingObject = false;
         scene.panChar = char;
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   };
}
function throwStar()
{
   if(throwingObject || _root.takeClick._visible)
   {
      return undefined;
   }
   throwingObject = true;
   if(char.charState != null)
   {
      char.action("blockNinja");
   }
   star = attachMovie("Star","star" + getNextHighestDepth(),getNextHighestDepth());
   star._x = char._x;
   star._y = char._y - 35;
   var _loc4_ = _xmouse - star._x;
   var _loc3_ = _ymouse - star._y;
   var _loc2_ = Math.atan2(_loc3_,_loc4_);
   star.vx = 20 * Math.cos(_loc2_);
   star.vy = 20 * Math.sin(_loc2_);
   star._x += star.vx;
   star._y += star.vy;
   star.coordinates = new Object();
   star.onEnterFrame = moveStar;
   panToThrow(star);
}
function moveStar()
{
   this.coordinates.x = 0;
   this.coordinates.y = 0;
   this.localToGlobal(this.coordinates);
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += (- this.vx) * 0.5;
   if(this._x < 0 || this._x > scene.rightLimit || this._y < 0 || this._y > scene.downLimit)
   {
      endPanToThrow(0);
      this.removeMovieClip();
   }
   for(var _loc2_ in scene)
   {
      hitClip = scene[_loc2_];
      if(hitClip.funcName == "platformHit" && hitClip.hitTest(this.coordinates.x,this.coordinates.y - 20,true))
      {
         destroyStar(this);
      }
      else if((hitClip.starHit || hitClip.ninjaHit == "GrabHit" || hitClip.funcName == "wallHit") && hitClip.hitTest(this.coordinates.x,this.coordinates.y,true))
      {
         if(hitClip.starHitFunction)
         {
            hitClip.starHitFunction(this);
         }
         else
         {
            destroyStar(this);
         }
      }
   }
}
function destroyStar(clip)
{
   clip.onEnterFrame = function()
   {
      this._alpha -= 20;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   };
   endPanToThrow(10);
}
function setLight(lightClip, viewClip, shadowClip)
{
   if(!shadowClip)
   {
      shadowClip = scene.shadowsVector;
   }
   lightClip.starHit = true;
   lightClip.viewClip = viewClip;
   lightClip.shadowClip = shadowClip;
   lightClip.starHitFunction = function()
   {
      this._visible = false;
      this.starHit = false;
      this.viewClip.nextFrame();
      this.shadowClip[this._name]._visible = false;
      scene.bitmapShadows();
   };
}
function useStaff()
{
   if(!(char.jumping || char.charState == null))
   {
      if(char.accel == 0)
      {
         char.action("blockNinja");
      }
      else
      {
         char.ground = char.baseGround;
         char.jumping = true;
         char.charState = "jump";
         char.avatar.gotoAndPlay("vaultNinja");
         savedEnterFrame = char.onEnterFrame;
         vaultWait = 0;
         char.onEnterFrame = function()
         {
            this._x += this.speed;
            vaultWait++;
            if(vaultWait > 2)
            {
               this.onEnterFrame = savedEnterFrame;
               char.vSpeed = (- Math.abs(char.speed)) * 2;
               if(char.vSpeed < char.highJump - 7)
               {
                  char.vSpeed = char.highJump - 7;
               }
            }
         };
      }
   }
}
function initEnemyAI()
{
   i = 1;
   while(i <= scene.numSceneChars)
   {
      curChar = scene["char" + i];
      curChar.isEnemy = true;
      curChar.avatar.meanEyes();
      delete curChar.onRollOver;
      delete curChar.onPress;
      curChar.starHit = true;
      curChar.starHitFunction = function(starClip)
      {
         endPanToThrow(10);
         starClip.vx *= -1;
         starClip.vy = -5;
         starClip.onEnterFrame = function()
         {
            this.vy += scene.gravity;
            this._x += this.vx;
            this._y += this.vy;
            this._alpha -= 2;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
         startChasing(this);
      };
      i++;
   }
   createEmptyMovieClip("enemyCheck",getNextHighestDepth());
   enemyCheck.onEnterFrame = checkEnemyLocations;
}
function checkEnemyLocations()
{
   i = 1;
   var _loc2_;
   var _loc1_;
   var _loc3_;
   while(i <= scene.numSceneChars)
   {
      curChar = scene["char" + i];
      curViewArea = scene["viewArea" + i];
      if(curChar.isBlinded)
      {
         curChar.targetX = curChar._x;
         curChar.targetY = curChar._y;
         curChar.avatar.head.eyes.gotoAndStop("angry");
         if(curChar.charState == "stand")
         {
            curChar.action("duckNinja");
            curChar.avatar.head.mouth.gotoAndPlay("cry");
         }
         curChar.blindWait++;
         if(curChar.blindWait > 155)
         {
            curChar.isBlinded = false;
            curChar.avatar.play();
            curChar.Static = false;
         }
      }
      else if(curChar.isChasingPlayer)
      {
         curChar.clickTarget(char._x,char._y);
         if(curChar.avatar.hit.hitTest(char.hit))
         {
            if(char.ninjaBlocking && (char.dir + 1) / 2 == curChar._x < char._x)
            {
               if(!curChar.hurting)
               {
                  curChar.hitChar(-2,-10,curChar.dir * 10,"whack");
               }
            }
            else
            {
               lose();
            }
         }
      }
      else if(curChar.isEnemy)
      {
         _loc2_ = char._x - curChar._x;
         _loc1_ = char._y - curChar._y;
         _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
         if(_loc3_ < 300 && (curChar.dir + 1) / 2 == curChar._x > char._x && (curViewArea == undefined || curViewArea.hitTest(char.coordinates.x,char.coordinates.y,true)))
         {
            startChasing(curChar);
         }
      }
      i++;
   }
}
function startChasing(enemy)
{
   enemy.isChasingPlayer = true;
   enemy.animationFrameSuffix = "Ninja";
   enemy.baseGround = scene.baseGround;
   enemy.checkHits = true;
   enemy.canRun = true;
   enemy.maxSpeed = enemy.runMaxSpeed - 8;
   enemy.fastSpin = enemy.slowSpin = 0;
   _root.manualSay(enemy,"Intruder!");
}
function blindEnemy(enemy)
{
   if(enemy.isPlayer)
   {
      _root.manualSay(enemy,"Aaah! My eyes!");
   }
   enemy.isBlinded = true;
   enemy.Static = true;
   enemy.blindWait = 0;
   enemy.isChasingPlayer = false;
   enemy.animationFrameSuffix = "";
}
function lose()
{
   _root.popup("Japan/loseScreen.swf");
}
function initDoorKey()
{
   scene.doorKey.onEnterFrame = function()
   {
      if(this.hitTest(char.avatar.hit))
      {
         getDoorKey();
      }
   };
   scene.doorExit.targetFunction = function()
   {
      if(haveKey)
      {
         if(scene.doorPassFunction)
         {
            scene.doorPassFunction();
         }
         else
         {
            char.exitRoom(this);
         }
      }
      else
      {
         _root.manualSay(char,"It\'s locked! The key must\nbe in here somewhere.");
      }
   };
}
function getDoorKey()
{
   delete scene.doorKey.onEnterFrame;
   scene.doorKey._visible = false;
   haveKey = true;
   dk = char.avatar.createEmptyMovieClip("doorKey",char.avatar.getNextHighestDepth());
   dk.loadMovie("scenes/islandJapan/assets/doorKey.swf");
}
scene = _parent;
char = scene.char;
haveKey = false;
scene.sharedContentLoaded();
if(_root.desc != "FortressDoorway" || char.avatar.checkEvent("japan_ninjaTrained"))
{
   loadNinjaMenu();
}
else
{
   _root.nextFrame();
}
