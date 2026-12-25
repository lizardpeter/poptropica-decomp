function loadPoptropolis()
{
   poptropolis = new polis.Poptropolis();
}
function hideExit()
{
   btnExit._visible = false;
}
function showExit()
{
   btnExit._visible = true;
   btnExit.dx = btnExit._x;
   btnExit.dy = btnExit._y;
   btnExit.onRelease = clickExit;
   btnExit.onEnterFrame = moveExit;
}
function clickExit()
{
   poptropolis.exitPractice();
}
function moveExit()
{
   btnExit._x = - _root.camera._x + btnExit.dx;
   btnExit._y = - _root.camera._y + btnExit.dy;
}
function loadTribalChars(char_cnt)
{
   var numChars = char_cnt + 1;
   var Chars = new Array();
   Chars.push(char);
   var _loc4_ = new MovieClipLoader();
   _loc4_.loadClip("scenes/islandTribal/assets/char.swf",char);
   var _loc3_;
   var _loc2_ = 1;
   while(_loc2_ < numChars)
   {
      _loc3_ = scene["char" + _loc2_];
      Chars.push(_loc3_);
      _loc4_.loadClip("scenes/islandTribal/assets/char.swf",_loc3_);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("loadCheck",getNextHighestDepth());
   loadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < Chars.length)
      {
         if(Chars[_loc2_].loadingFinished)
         {
            Chars[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         scene.initChars();
         this.removeMovieClip();
      }
   };
}
function makeCrowd(swfName, crowdClip)
{
   if(crowdClip == undefined)
   {
      var crowdClip = scene.createEmptyMovieClip("crowdClip" + scene.getNextHighestDepth(),scene.getNextHighestDepth());
   }
   var _loc3_;
   var _loc4_;
   if(swfName == "crowdSingle")
   {
      curBitmapClip = createEmptyMovieClip(swfName + "BitmapClip" + crowdClip.getDepth(),getNextHighestDepth());
      _loc3_ = new MovieClipLoader();
      _loc4_ = new Object();
      _loc3_.loadClip("scenes/islandTribal/assets/" + swfName + ".swf",curBitmapClip);
      _loc3_.addListener(_loc4_);
      _loc4_.onLoadInit = function(target_mc)
      {
         crowdClip.bmClip = target_mc;
         crowdClip.framesArray = target_mc.framesArray;
         setCrowdBitmaps(target_mc);
         setCrowdAnimation(crowdClip);
      };
   }
   else if(this[swfName + "BitmapClip"] == undefined)
   {
      curBitmapClip = createEmptyMovieClip(swfName + "BitmapClip",getNextHighestDepth());
      _loc3_ = new MovieClipLoader();
      _loc4_ = new Object();
      _loc3_.loadClip("scenes/islandTribal/assets/" + swfName + ".swf",curBitmapClip);
      _loc3_.addListener(_loc4_);
      _loc4_.onLoadInit = function(target_mc)
      {
         crowdClip.bmClip = target_mc;
         setCrowdBitmaps(target_mc);
         setCrowdAnimation(crowdClip);
      };
   }
   else
   {
      curBitmapClip = this[swfName + "BitmapClip"];
      crowdClip.bmClip = curBitmapClip;
      crowdClip.onEnterFrame = waitForCrowdBitmapClip;
   }
}
function setCrowdBitmaps(bmClip)
{
   bmClip.i = 1;
   bmClip.onEnterFrame = function()
   {
      this["bm" + bmClip._currentframe] = new flash.display.BitmapData(this.maxArea._width,this.maxArea._height,true,16777215);
      this["bm" + bmClip._currentframe].draw(this);
      this.nextFrame();
      this.i++;
      if(this.i > this._totalframes)
      {
         delete this.onEnterFrame;
      }
   };
   bmClip.isLoaded = true;
   bmClip._visible = false;
}
function waitForCrowdBitmapClip()
{
   if(this.bmClip.isLoaded)
   {
      delete this.onEnterFrame;
      setCrowdAnimation(this);
   }
}
function setCrowdAnimation(cClip)
{
   cClip.createEmptyMovieClip("art",1);
   cClip.frameNum = Math.ceil(Math.random() * cClip.bmClip._totalframes);
   if(cClip.framesArray)
   {
      cClip.frameIndex = Math.round(Math.random());
   }
   cClip.onEnterFrame = animateCrowd;
}
function animateCrowd()
{
   this.art.attachBitmap(this.bmClip["bm" + this.frameNum],1,false,true);
   this.frameNum++;
   if(this.framesArray)
   {
      if(this.frameNum >= this.framesArray[this.frameIndex + 1])
      {
         this.frameNum = this.framesArray[this.frameIndex];
      }
      if(!this.hasResponded && crowdResponding)
      {
         this.hasResponded = true;
         this.frameIndex = Math.floor(Math.random() * 3) + 2;
         this.frameNum = this.framesArray[this.frameIndex] + Math.round(Math.random() * 4);
      }
   }
   else if(this.frameNum > this.bmClip._totalframes)
   {
      this.frameNum = 1;
   }
}
function doCrowdResponse()
{
   crowdResponding = true;
}
function makeWaterDrops()
{
   waterDropsBMD = new flash.display.BitmapData(gameWidth,gameHeight,true,16777215);
   createEmptyMovieClip("waterDrops",getNextHighestDepth());
   waterDrops.onEnterFrame = function()
   {
      if(Math.random() < 0.3)
      {
         addWaterDrop();
      }
   };
}
function addWaterDrop()
{
   var _loc3_ = new flash.geom.Matrix();
   _loc3_.translate(camera._x,camera._y);
   waterDropsBMD.fillRect(waterDropsBMD.rectangle,0);
   waterDropsBMD.draw(scene.bg,_loc3_);
   var _loc2_ = Math.random() * gameWidth;
   var _loc1_ = Math.random() * gameHeight;
   if(_loc1_ - camera._y < scene.baseGround - 200 && waterDropsBMD.getPixel(_loc2_,_loc1_))
   {
      drop = scene.bg.attachMovie("Drip","drop" + scene.bg.getNextHighestDepth(),scene.bg.getNextHighestDepth());
      drop._x = _loc2_ - camera._x;
      drop._y = _loc1_ - camera._y;
      drop._xscale = drop._yscale = 0;
      drop.vy = 0;
      drop.onEnterFrame = moveWaterDrop;
   }
}
function moveWaterDrop()
{
   if(this._xscale < 50)
   {
      this._xscale = this._yscale += 3;
   }
   else
   {
      this.vy += 1;
      this._y += this.vy;
      this._yscale = this._xscale + this.vy * 4;
   }
   if(this._y > scene.baseGround || this._y > - camera._y + gameHeight)
   {
      if(this._y > scene.baseGround)
      {
         makeRainSplash(this._x,this._y);
      }
      this.removeMovieClip();
   }
}
function makeRainSplash(posX, posY, rot)
{
   if(rot == undefined)
   {
      rot = 0;
   }
   rainSplash = scene.bg.createEmptyMovieClip("rainSplash" + scene.bg.getNextHighestDepth(),scene.bg.getNextHighestDepth());
   rainSplash.loadMovie("scenes/islandVampire/assets/rainSplash.swf");
   rainSplash._x = posX;
   rainSplash._y = posY;
   rainSplash._rotation = rot;
}
function doIntroPan()
{
   introPan = scene.createEmptyMovieClip("introPan",scene.getNextHighestDepth());
   introPan.radiusX = (scene.rightLimit - gameWidth) / 2;
   introPan.radiusY = (scene.downLimit - gameHeight) / 2;
   introPan.centerX = scene.rightLimit / 2;
   introPan.centerY = scene.downLimit / 2 + 90;
   introPan.radians = Math.atan2(char._y - introPan.centerY,char._x - introPan.centerX);
   introPan._x = char._x;
   introPan._y = char._y;
   scene.panChar = introPan;
   introPan.onEnterFrame = moveIntroPan;
}
function moveIntroPan()
{
   this.radians += -0.01;
   this._x = this.centerX + this.radiusX * Math.cos(this.radians);
   this._y = this.centerY + this.radiusY * Math.sin(this.radians);
}
function endIntroPan()
{
   delete introPan.onEnterFrame;
   introPan.removeMovieClip();
   scene.panChar = char;
}
var poptropolis;
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
isLoaded = true;
scene.sharedContentLoaded();
btnExit._visible = false;
