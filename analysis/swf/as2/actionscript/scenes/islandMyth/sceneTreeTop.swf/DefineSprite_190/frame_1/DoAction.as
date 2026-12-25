function init()
{
   objCount = 1;
   path.id = null;
   godScroll._visible = false;
   initFoliage();
   initPots();
   initSatyr();
   initApple();
}
function initApple()
{
   branch._visible = false;
   if(char.avatar.checkItem(160) == true)
   {
      apple._visible = false;
      if(char.avatar.checkItem(161) == false)
      {
         initScroll();
      }
   }
   else
   {
      apple.omega = 0;
      apple.onEnterFrame = checkApple;
      branch.targetFunction = dropApple;
      branch.onRollOver = _root.useArrow;
      branch.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function dropApple()
{
   delete this.onRelease;
   delete this.targetFunction;
   delete this.onRollOver;
   char.avatar.gotoAndPlay("stomp");
   apple.vy = 0;
   apple.t = 0;
   _root.camera.scene.panChar = apple;
   _root.camera.scene.getFunction = getApple;
   apple.onEnterFrame = doDrop;
}
function doDrop()
{
   if(this.t++ < 28)
   {
      return undefined;
   }
   this._y += this.vy;
   this.vy += gravity;
   if(this._y >= 770)
   {
      this._y = 770;
      delete this.onEnterFrame;
      _root.camera.scene.panChar = char;
      this.funcName = "itemHit";
      this.item = 160;
      this.id = "hit";
   }
}
function makeCloud()
{
   var _loc3_ = this.attachMovie("Cloud","cloud",objCount++);
   _loc3_._x = char._x;
   _loc3_._y = - _root.camera._y - _loc3_._height;
   _loc3_._alpha = 0;
   _loc3_.onEnterFrame = showCloud;
}
function showCloud()
{
   this._alpha += 1;
   this._y += this._height / 150;
   if(this._alpha >= 80)
   {
      this._alpha = 80;
      delete this.onEnterFrame;
   }
}
function hideCloud()
{
   this._alpha -= 1;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function getApple()
{
   _root.takeClick._visible = true;
   char._y = apple._y;
   char1.sayFunction = hideSatyr;
   _root.manualSay(char1,"Well I think I\'ll be leaving now...");
}
function hideSatyr()
{
   poofClip(char1,-50);
   char1._visible = false;
   timer = 31;
   _root.camera.scene.onEnterFrame = wait;
}
function wait()
{
   if(timer-- == 0)
   {
      _root.navBar._visible = false;
      delete this.onEnterFrame;
      doCutScene();
   }
}
function doCutScene()
{
   doLightning();
   makeCloud();
   dropZeus();
   if(char._x > char2._x)
   {
      char2._xscale = - char2.charScale;
      char._xscale = char.charScale;
      char2._x = char._x - 100;
   }
   else
   {
      char._xscale = - char.charScale;
      char2._xscale = char2.charScale;
      char2._x = char._x + 100;
   }
}
function dropZeus()
{
   char2.swapDepths(objCount++);
   char2.avatar.gotoAndStop(1304);
   char2.avatar.meanEyes();
   char2.phase = 1;
   char2.t = 0;
   char2.sayFunction = zeusTalk;
   char.sayFunction = zeusTalk;
   char2._x = - _root.camera._x + 320;
   char2._y = - _root.camera._y - 200;
   char2.onEnterFrame = function()
   {
      this._y += 3;
      if(this._y >= char._y - 100)
      {
         this.by = this._y;
         this.onEnterFrame = doFloat;
         zeusTalk();
      }
   };
}
function hideZeus()
{
   this._y -= 4;
   if(this._y <= char._y - 500)
   {
      this._visible = false;
      delete this.onEnterFrame;
      zeusDone();
   }
}
function zeusDone()
{
   _root.takeClick._visible = false;
   _root.flasher.removeMovieClip();
   initScroll();
   _root.navBar._visible = true;
   delete getFunction;
}
function initScroll()
{
   godScroll._visible = true;
   godScroll.id = "hit";
   godScroll.funcName = "itemHit";
   godScroll.item = 161;
   godScroll.by = godScroll._y;
   godScroll.t = 0;
   godScroll.onEnterFrame = myFloat;
   poofClip(godScroll,0);
   sparkle(godScroll);
}
function doLightning()
{
   var _loc2_ = _root.createEmptyMovieClip("flasher",_root.getNextHighestDepth());
   _loc2_._x = 0;
   _loc2_._y = 0;
   _loc2_.beginFill(16777215,100);
   _loc2_.moveTo(0,0);
   _loc2_.lineTo(stageWidth,0);
   _loc2_.lineTo(stageWidth,stageHeight);
   _loc2_.lineTo(0,stageHeight);
   _loc2_.lineTo(0,0);
   _loc2_.endFill();
   _loc2_._alpha = 80;
   _loc2_.t = 0;
   _loc2_.count = 0;
   _loc2_.onEnterFrame = doFlash;
}
function doFlash()
{
   this.t++;
   if(this.t > 8)
   {
      this.count++;
      if(this.count >= 3)
      {
         this.removeMovieClip();
      }
      else
      {
         this.t = 0;
         this.onEnterFrame = doPause;
      }
      return undefined;
   }
   if(this.t % 4 == 0)
   {
      this._alpha = 80;
      this._visible = true;
      this.onEnterFrame = fadeOut;
   }
}
function doPause()
{
   if(this.t++ >= 44)
   {
      this.t = 0;
      this.onEnterFrame = doFlash;
   }
}
function fadeOut()
{
   this._alpha -= 10;
   if(this._alpha <= 0)
   {
      this.onEnterFrame = doFlash;
   }
}
function zeusTalk()
{
   var _loc2_ = char2.phase++;
   if(_loc2_ == 1)
   {
      _root.manualSay(char2,"Who has picked an apple of immortality?");
   }
   else if(_loc2_ == 2)
   {
      _root.manualSay(char,"Um, sorry. Do you want it back?");
   }
   else if(_loc2_ == 3)
   {
      _root.manualSay(char2,"I will grant you immortality.\nBut first, you must perform a task.");
   }
   else if(_loc2_ == 4)
   {
      _root.manualSay(char,"What if I refuse?");
   }
   else if(_loc2_ == 5)
   {
      _root.manualSay(char2,"Then all of poptropica will feel my wrath.");
   }
   else if(_loc2_ == 6)
   {
      _root.manualSay(char,"Okay, then. What do I have to do?");
   }
   else
   {
      char2.sayFunction = char.sayFunction = null;
      cloud.onEnterFrame = hideCloud;
      char2.onEnterFrame = hideZeus;
      doLightning();
   }
}
function checkApple()
{
   var _loc2_ = char._x - this._x;
   var _loc3_ = char._y - (this._y + 40);
   if(_loc2_ * _loc2_ + _loc3_ * _loc3_ < 8100)
   {
      if(_loc2_ > 0)
      {
         this.omega += 6;
      }
      else
      {
         this.omega -= 6;
      }
   }
   this._rotation += this.omega;
   this.omega -= this._rotation / 8;
   this.omega *= 0.9;
}
function hidePots()
{
   var _loc1_ = 0;
   while(_loc1_ < pots.length)
   {
      pots[_loc1_]._visible = false;
      delete pots[_loc1_].onEnterFrame;
      _loc1_ = _loc1_ + 1;
   }
}
function initPots()
{
   var _loc3_ = 0;
   var _loc2_ = this["h" + _loc3_];
   pots = new Array();
   do
   {
      pots[_loc3_] = _loc2_;
      _loc2_.by = _loc2_._y;
      _loc2_.t = 3 * Math.random();
      _loc2_._visible = false;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["h" + _loc3_];
   }
   while(_loc2_ != null);
}
function showPots()
{
   var _loc1_;
   var _loc2_ = pots.length - 1;
   while(_loc2_ >= 0)
   {
      _loc1_ = pots[_loc2_];
      if(_loc1_._visible == false)
      {
         _loc1_._visible = true;
         _loc1_.t = 3 * Math.random();
         _loc1_.onEnterFrame = doFloat;
      }
      _loc2_ = _loc2_ - 1;
   }
}
function collect()
{
   if(--timer <= 0)
   {
      doLose();
      return undefined;
   }
   var _loc1_;
   var _loc2_ = pots.length - 1;
   while(_loc2_ >= 0)
   {
      _loc1_ = pots[_loc2_];
      if(_loc1_._visible == true && char.hit.hitTest(_loc1_) == true)
      {
         _loc1_._visible = false;
         delete _loc1_.onEnterFrame;
         num_pots++;
         doScore();
         break;
      }
      _loc2_ = _loc2_ - 1;
   }
   if(num_pots == 10)
   {
      doWin();
   }
   time_mc.fldTime.text = Math.floor(timer / 31);
}
function doScore()
{
   var _loc2_ = this.attachMovie("Score","s" + objCount,objCount++);
   _loc2_.fld.text = num_pots + " / " + "10";
   _loc2_._x = char._x;
   _loc2_._y = char._y - 120;
   _loc2_.filters = glow;
   _loc2_.onEnterFrame = fadeScore;
}
function fadeScore()
{
   this._y -= 2;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function sparkle(clip)
{
   function fallFade()
   {
      this._y += this.vy;
      this.vy += 0.1;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   var mc = this.createEmptyMovieClip("sparks",objCount++);
   mc._x = clip._x;
   mc._y = clip._y;
   var count = 1;
   mc.onEnterFrame = function()
   {
      if(clip._visible == false)
      {
         this.removeMovieClip();
         return undefined;
      }
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < 2)
      {
         _loc2_ = mc.attachMovie("Spark","s" + count,count++);
         _loc2_._y = clip._height / 2 - clip._height * Math.random();
         _loc2_._x = (- clip._width) / 2 + clip._width * Math.random();
         _loc2_.vy = 0;
         if(_loc3_ % 2 == 0)
         {
            _loc2_.stop();
         }
         else
         {
            _loc2_.gotoAndStop(2);
         }
         _loc2_.onEnterFrame = fallFade;
         _loc3_ = _loc3_ + 1;
      }
   };
}
function poofClip(clip, dy)
{
   function doSmoke()
   {
      this.vx *= 0.9;
      this.vy *= 0.9;
      this._x += this.vx;
      this._y += this.vy;
      this._xscale = this._yscale -= 4;
      if(this._xscale <= 0)
      {
         this.removeMovieClip();
      }
   }
   var _loc3_;
   var _loc5_ = 0;
   while(_loc5_ < 20)
   {
      _loc3_ = _root.camera.scene.attachMovie("Smoke","s" + objCount,objCount++);
      _loc3_._xscale = 100 + 40 * Math.random();
      _loc3_._yscale = 100 + 40 * Math.random();
      _loc3_._rotation = Math.random() * 180;
      _loc3_._x = clip._x - 30 + 60 * Math.random();
      _loc3_._y = clip._y + dy + clip._height * (-0.5 + Math.random());
      _loc3_.vx = (_loc3_._x - clip._x) / 4;
      _loc3_.vy = (_loc3_._y - (clip._y + dy)) / 6;
      _loc3_._alpha = 60 + 20 * Math.random();
      _loc3_.onEnterFrame = doSmoke;
      _loc5_ = _loc5_ + 1;
   }
}
function mySplice(a, i)
{
   a[i] = a[a.length - 1];
   a.length -= 1;
}
function initFoliage()
{
   var _loc3_ = new flash.display.BitmapData(foliage._width,foliage._height,true,16777215);
   _loc3_.draw(foliage);
   var _loc2_ = this.createEmptyMovieClip("secret",objCount++);
   _loc2_._x = foliage._x;
   _loc2_._y = foliage._y;
   _loc2_.attachBitmap(_loc3_,1);
   foliage._visible = false;
}
function showPath()
{
   char1.sayFunction = null;
   _root.camera.scene.panChar = path;
   branch._visible = true;
   secret.onEnterFrame = doReveal;
   path.id = "hit";
}
function doReveal()
{
   this._alpha -= 0.5;
   if(this._alpha <= 60)
   {
      this._alpha = 60;
      _root.camera.scene.panChar = char;
      delete this.onEnterFrame;
   }
}
function initSatyr()
{
   if(char.avatar.checkEvent("myth_gotHoney") == true)
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thanks for the honey.\nUse this secret path\n to reach the apple.";
      char1.sayFunction = showPath;
   }
   else
   {
      char1.interaction = "statement";
      char.talkyText = "Can you help me\nget the golden apple?";
      char1.targetFunction = function()
      {
         delete this.targetFunction;
         char.sayFunction = function()
         {
            delete this.sayFunction;
            char1.interaction = "phrase";
            char1.talkyText = "The nymphs hid all my honey!\nCollect 10 jars before time\nruns out and I\'ll help you.";
            char1.onPress();
         };
      };
      char1.sayFunction = startGame;
   }
}
function doWin()
{
   delete this.onEnterFrame;
   char.avatar.completeEvent("myth_gotHoney");
   hidePots();
   time_mc._visible = false;
   initSatyr();
}
function doLose()
{
   delete this.onEnterFrame;
   time_mc._visible = false;
   _root.manualSay(char,"Oops. Time\'s up!");
   hidePots();
   initSatyr();
}
function startGame()
{
   char1.interaction = "phrase";
   char1.talkyText = "Hurry and get my honey!";
   char1.chatFunction3 = null;
   char1.sayFunction = null;
   showPots();
   num_pots = 0;
   initTimer();
   onEnterFrame = collect;
}
function initTimer()
{
   timer = 1860;
   var _loc3_;
   var _loc2_;
   if(time_mc == null)
   {
      time_mc = _root.createEmptyMovieClip("MythTreeTimer",_root.getNextHighestDepth());
      _loc3_ = new TextFormat();
      _loc3_.size = 64;
      _loc3_.font = "CreativeBlock BB";
      _loc2_ = time_mc.createTextField("fldTime",1,0,0,200,80);
      _loc2_.embedFonts = true;
      _loc2_.selectable = false;
      _loc2_.textColor = 16763904;
      _loc2_.align = "center";
      _loc2_.setNewTextFormat(_loc3_);
      _loc2_._x = -50;
      time_mc._x = stageWidth / 2;
      time_mc._y = 10;
      time_mc.filters = glow;
   }
   time_mc._visible = true;
   time_mc.fldTime.text = "0";
}
function myFloat()
{
   this.t += 0.1;
   this._y = this.by + 4 * Math.sin(this.t);
}
function doFloat()
{
   this.t += 0.1;
   this._y = this.by + 10 * Math.sin(this.t);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"null",16108169,11426829,"open","astroGuard1","satyr",1,"satyr","bare","satyr","satyr","satyr",1,1);
   char1.avatar.nextFrame();
   char2.createNPC(0,0,0,0,"specific",1,null,16639670,16777215,"squint","shadyCop","zeus",1,"zeus","zeus","zeus","zeus","zeus","zeus","zeus");
   char2._xscale = char2._yscale = char2.charScale = 170;
   char2.avatar.nextFrame();
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
baseGround = 3670;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Tree Top";
roomNo = 272;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
var pots;
var num_pots;
var timer;
var objCount;
var time_mc;
var glow = [new flash.filters.GlowFilter(0,100,4,4,4)];
