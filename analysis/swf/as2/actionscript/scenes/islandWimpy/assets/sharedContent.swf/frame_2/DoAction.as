function loadPaperTiles()
{
   var _loc5_ = 800;
   var _loc6_ = 800;
   var _loc3_ = Math.ceil(_parent.rightLimit / _loc5_);
   var _loc7_ = Math.ceil(_parent.downLimit / _loc6_);
   var _loc2_ = 0;
   var _loc4_ = 0;
   paperTiles = _parent.bg.createEmptyMovieClip("paperTiles",1000);
   paperTiles.blendMode = "multiply";
   i = 0;
   while(i < _loc3_ * _loc7_)
   {
      paperTile = paperTiles.createEmptyMovieClip("paperTile" + i,i);
      loader.loadClip("scenes/islandWimpy/assets/PaperTile.jpg",paperTile);
      paperTile._x = _loc2_ * _loc5_;
      paperTile._y = _loc4_ * _loc6_;
      _loc2_ = _loc2_ + 1;
      if(_loc2_ >= _loc3_)
      {
         _loc2_ = 0;
         _loc4_ = _loc4_ + 1;
      }
      i++;
   }
}
function loadSnow()
{
   i = 1;
   while(i <= 20)
   {
      snow = attachMovie("Snow","snow" + i,i);
      snow._x = - _root.camera._x + Math.random() * w;
      snow._y = - _root.camera._y + Math.random() * h;
      snow._xscale = snow._yscale = Math.random() * 50 + 50;
      snow._rotation = Math.random() * 360;
      snow.vx = snow._xscale * (Math.random() * 2 - 1) / 100;
      snow.vy = snow._xscale * (Math.random() * 2 + 2) / 100;
      snow.onEnterFrame = moveSnow;
      i++;
   }
}
function moveSnow()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._x < - _root.camera._x)
   {
      this._x += w;
   }
   else if(this._x > - _root.camera._x + w)
   {
      this._x -= w;
   }
   if(this._y < - _root.camera._y)
   {
      this._y += h;
   }
   else if(this._y > - _root.camera._y + h)
   {
      this._y -= h;
   }
}
function dropSnow(px, py)
{
   wait = 0;
   onEnterFrame = function()
   {
      snow = attachMovie("Snow","snow" + getNextHighestDepth(),getNextHighestDepth());
      snow._x = px + Math.random() * 20 - 10;
      snow._y = py + Math.random() * 10;
      snow._xscale = snow._yscale = Math.random() * 100 + 50;
      snow._rotation = Math.random() * 360;
      snow.vx = (snow._x - px) / 6;
      snow.vy = 0;
      snow.onEnterFrame = fallSnow;
      wait++;
      if(wait > 5)
      {
         delete onEnterFrame;
      }
   };
}
function fallSnow()
{
   this.vy += 1;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > - _root.camera._y + h + 50)
   {
      this.removeMovieClip();
   }
}
function loadBigWheel()
{
   bw = _parent.createEmptyMovieClip("bw",_parent.getNextHighestDepth());
   if(_parent.fg)
   {
      bw.swapDepths(_parent.fg);
   }
   bw.loadMovie("scenes/islandWimpy/assets/bigwheel.swf");
}
function loadFootprints()
{
   createEmptyMovieClip("footprintCheck",getNextHighestDepth());
   footprintWait = 0;
   footprintCheck.onEnterFrame = function()
   {
      if((_parent.char.charState == "walk" || _parent.char.charState == "run") && (_parent.char._y == _parent.baseGround || _parent.char.currentHit.hasPrints))
      {
         footprintWait++;
         if(footprintWait > 4)
         {
            footprintWait = 0;
            makeFootprint();
         }
      }
   };
}
function makeFootprint()
{
   footprintDir *= -1;
   footprint = _parent.bg.createEmptyMovieClip("footprint" + _parent.bg.getNextHighestDepth(),_parent.bg.getNextHighestDepth());
   footprint.loadMovie("scenes/islandWimpy/assets/footprint.swf");
   footprint._x = _parent.char._x;
   footprint._y = _parent.char._y + footprintDir * 2;
   footprint._rotation = (- footprintDir) * 2 * _parent.char.dir;
}
preloadTile.removeMovieClip();
w = 640;
h = 480;
footprintDir = 1;
loadPaperTiles();
if(_parent.isOutdoor)
{
   loadSnow();
   loadBigWheel();
   loadFootprints();
}
else if(_parent.windowSnow)
{
   loadSnow();
   this.swapDepths(_parent.windowSnow);
   this.setMask(_parent.windowSnow);
   _root.nextFrame();
}
else
{
   _root.nextFrame();
}
_parent.char.platformHit = function(hitClip, friction)
{
   if(this.vSpeed >= 0 && !this.dropping)
   {
      if(hitClip.hasSnow && this.currentHit != hitClip)
      {
         dropSnow(this._x,this._y);
      }
      this.currentHit = hitClip;
      if(!this.targetPlayer.engaged)
      {
         this.drag = friction;
      }
      this.swimming = false;
   }
};
