function initShubbery()
{
   this.createEmptyMovieClip("shrubbery", 1);
   myDropFilter = new flash.filters.DropShadowFilter(0, 45, 1585184, 0.8, 20, 20, 1, 2, true, false, false);
   myDropFilter2 = new flash.filters.DropShadowFilter(0, 45, 1585184, 0.8, 20, 20, 1, 2, false, false, false);
   var _loc4_ = shrubbery.filters;
   _loc4_.push(myDropFilter);
   _loc4_.push(myDropFilter2);
   shrubbery.filters = copiedFilters;
   for(i = 0; i < 1000; i++)
   {
      shrub = shrubbery.attachMovie("shrub", "shrub" + i, i++);
      shrub.gotoAndStop(getRandom(0, shrub._totalframes));
      shrub._xscale = shrub._yscale = getRandom(100, 200);
      shrub._x = getRandom(0, 640);
      shrub.num = i;
      if(shrub._x > 200 && shrub._x < 440)
      {
         shrub._y = getRandom(75, 480);
      }
      else if(shrub._x > 100 && shrub._x < 200 || shrub._x > 440 && shrub._x < 540)
      {
         shrub._y = getRandom(125, 480);
      }
      else
      {
         shrub._y = getRandom(175, 480);
      }
      shrub._rotation = getRandom(0, 360);
      if(i < 300)
      {
         shrub.mat = [1, 0, 0, 0, -30, 0, 1, 0, 0, -30, 0, 0, 1, 0, -30, 0, 0, 0, 1, 0];
      }
      else if(i < 700)
      {
         shrub.mat = [1, 0, 0, 0, -15, 0, 1, 0, 0, -15, 0, 0, 1, 0, -15, 0, 0, 0, 1, 0];
      }
      else
      {
         shrub.mat = [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0];
      }
      _loc3_ = new flash.filters.ColorMatrixFilter(shrub.mat);
      shrub.filters = [_loc3_];
      shrub.cacheAsBitmap = true;
      shrub.onRollOver = function()
      {
         this.shakeIt();
      };
      shrub.onRollOut = function()
      {
         this.stopShake();
      };
   }
   shears_mc.onPress = function()
   {
      if(!cutting)
      {
         for(i = 0; i < 1000; i++)
         {
            _loc2_ = this._parent.shrubbery["shrub" + i];
            if(shears_mc.hit.hitTest(_loc2_.hit))
            {
               doCut(_loc2_._currentframe, _loc2_._x, _loc2_._y, _loc2_._rotation, _loc2_._xscale, _loc2_.mat, _loc2_);
            }
         }
         shears_mc.t.gotoAndPlay(2);
         shears_mc.b.gotoAndPlay(2);
      }
   };
}
function getRandom(min, max)
{
   rand = Math.ceil(Math.random() * (max - min)) + min;
   return rand;
}
function dropShrub()
{
   this.an += this.av * 180 / 3.14;
   this._rotation = Math.cos(this.an) * 10;
   this._y += this.vs;
   this._x += this.hs + Math.cos(this.an) * 2;
   if(this._y > 550)
   {
      removeMovieClip(this);
   }
}
var bmd = new flash.display.BitmapData(840, 680, true, 0);
var translateMatrix = new flash.geom.Matrix();
translateMatrix.translate(100, 100);
if(!_root.savedClose)
{
   _root.savedClose = _root.popupClose.btnClose.onRelease;
}
_root.popupClose.btnClose.onRelease = function()
{
   copiedFilters[0].blurX = 14;
   copiedFilters[0].blurY = 14;
   copiedFilters[0].strength = 1.5;
   copiedFilters[1].blurX = 8;
   copiedFilters[1].blurY = 8;
   copiedFilters[1].strength = 8;
   shrubbery.filters = copiedFilters;
   bmd.draw(shrubbery, translateMatrix);
   _root.camera.scene.hedge.attachBitmap(bmd, 1, false, true);
   if(!autoHiding)
   {
      _root.camera.scene.finishTrimming();
   }
   _root.savedClose();
};
copiedFilters = filterSample.filters;
shears_mc.swapDepths(10);
vx = 0;
vy = 0;
ax = 0;
ay = 0;
dp = 0.5;
vr = 0;
ar = 0;
depth = 11;
mvs = 4;
mhs = 3;
moveShears = function()
{
   if(!cutting)
   {
      curX = _xmouse;
      curY = _ymouse;
   }
   else
   {
      curX = cutX;
      curY = cutY;
   }
   dx = curX - shears_mc._x;
   dy = curY - shears_mc._y;
   ax = dx / 5;
   ay = dy / 5;
   vx += ax;
   vy += ay;
   vx *= dp;
   vy *= dp;
   shears_mc._x += vx;
   shears_mc._y += vy;
   shears_mc._rotation += vx / 2;
   dr = -shears_mc._rotation;
   ar = dr / 10;
   vr += ar;
   vr *= 0.6;
   shears_mc._rotation += vr;
};
onEnterFrame = moveShears;
MovieClip.prototype.doCut = function(f, x, y, r, s, m, mc) /*: 9 8 7 6 4 3 5 0 */
{
   cutting = true;
   cutShrub = this.createEmptyMovieClip("cutShrub" + (depth + 1), depth++);
   cutShrub.attachMovie("shrub", "shrub", 1);
   cutShrub._x = x;
   cutShrub._y = y;
   cutX = cutShrub._x;
   cutY = cutShrub._y;
   cutShrub.shrub._rotation = r;
   cutShrub._xscale = cutShrub._yscale = s;
   cutShrub.shrub.gotoAndStop(f);
   var _loc2_ = new flash.filters.ColorMatrixFilter(m);
   cutShrub.filters = [_loc2_];
   cutShrub.cacheAsBitmap = true;
   cutShrub._visible = false;
   cutShrub.onEnterFrame = function()
   {
      if(shears_mc.t._currentframe == 5)
      {
         removeMovieClip(mc);
         this._visible = true;
         this.generateExplosion(0, 0);
      }
      else if(shears_mc.t._currentframe == 9)
      {
         this.vs = 2 + Math.random() * mvs;
         this.hs = Math.random() * mhs - mhs / 2;
         this.an = 0;
         this.av = Math.random() * 0.003;
         delete this.onEnterFrame;
         this.onEnterFrame = dropShrub;
      }
   };
};
MovieClip.prototype.shakeIt = function()
{
   this.storedXpos = this._x;
   this.onEnterFrame = function()
   {
      averageX = this._x - random(2);
      if(this._x < this.storedXpos - 1 || this._x > this.storedXpos + 1)
      {
         this._x = this.storedXpos + 1;
      }
      else
      {
         this._x = averageX;
      }
   };
};
MovieClip.prototype.stopShake = function()
{
   delete this.onEnterFrame;
   this._x = this.storedXpos;
};
MovieClip.prototype.generateExplosion = function(xPos, yPos) /*: 8 7 6 */
{
   var _loc5_ = getRandom(0, 5);
   for(i = 0; i < _loc5_; i++)
   {
      _loc2_ = this.attachMovie("particle_mc", "particle_mc" + i, this.getNextHighestDepth());
      _loc2_._x = xPos - getRandom(0, 40) + 20;
      _loc2_._y = yPos - getRandom(0, 40) + 20;
      _loc2_._rotation = getRandom(0, 360);
      _loc2_.dirX = Math.random() > 0.5;
      _loc2_.speedX = getRandom(5, 7);
      _loc2_.speedY = getRandom(7, 10);
      _loc2_._xscale = _loc2_._yscale = getRandom(80, 130);
      _loc2_._alpha = getRandom(60, 80);
      _loc2_.cacheAsBitmap = true;
      _loc2_.onEnterFrame = function()
      {
         var _loc2_ = this.speedX * Math.random();
         var _loc3_ = this.speedY * Math.random();
         this._y += _loc3_;
         this._x -= this.dirX ? _loc2_ : -_loc2_;
         this._xscale = this._yscale -= 10;
         if(this._xscale < 1)
         {
            delete this.onEnterFrame;
            removeMovieClip(this);
         }
      };
   }
};
initShubbery();
if(_root.camera.scene.grabbingHedgeBitmap)
{
   _root.camera.scene.grabbingHedgeBitmap = false;
   autoHiding = true;
   _root.popupClose.btnClose.onRelease();
}
