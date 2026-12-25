function update()
{
   moveBlimp();
}
function moveBlimp()
{
   if(blimp.targetIsland)
   {
      gx = blimp.targetIsland._x;
      gy = blimp.targetIsland._y;
   }
   else
   {
      gx = map._xmouse;
      gy = map._ymouse;
   }
   var _loc3_ = gx - blimp._x;
   var _loc2_ = gy - blimp._y;
   var _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   var _loc4_ = Math.atan2(_loc2_,_loc3_);
   if(_loc5_ > 50)
   {
      a = 0.5;
   }
   else
   {
      a = 0;
      if(blimp.targetIsland && Math.abs(vx) < 1 && Math.abs(vy) < 1)
      {
         delete onEnterFrame;
         _root.scene.reloadScene(blimp.targetIsland.biome - 1);
      }
   }
   vx += a * Math.cos(_loc4_);
   vy += a * Math.sin(_loc4_);
   vx *= damp;
   vy *= damp;
   blimp._x += vx;
   blimp._y += vy;
   map._x += (- blimp._x + gameWidth / 2 - map._x) / 8;
   map._y += (- blimp._y + gameHeight / 2 - map._y) / 8;
   if(map._x > mapExtents)
   {
      map._x = mapExtents;
   }
   else if(map._x < gameWidth - mapExtents)
   {
      map._x = gameWidth - mapExtents;
   }
   if(map._y > mapExtents)
   {
      map._y = mapExtents;
   }
   else if(map._y < gameHeight - mapExtents)
   {
      map._y = gameHeight - mapExtents;
   }
   if(vx < 0 && blimp.shape._xscale > 0 && blimp.shape._currentframe == 1)
   {
      blimp.shape.play();
   }
   else if(vx > 0 && blimp.shape._xscale < 0 && blimp.shape._currentframe == 1)
   {
      blimp.shape.play();
   }
   blimp.shape._rotation = vx * (blimp._xscale / 100);
   blimp.shape.t += 0.1;
   blimp.shape._y = blimp.shape.by + 4 * Math.sin(blimp.shape.t);
}
function getRandomInteger(min, max)
{
   var _loc1_ = Math.round(Math.random() * (max - min)) + min;
   return _loc1_;
}
function createIsland(px, py, w, h)
{
   var _loc16_ = Math.round((py + mapExtents) * 100) + 1000;
   var _loc3_ = map.createEmptyMovieClip("island" + _loc16_,_loc16_);
   _loc3_.biome = Math.ceil(Math.random() * numBiomes);
   _loc3_.createEmptyMovieClip("elevationClip",1);
   _loc3_.createEmptyMovieClip("ripplesClip",2);
   _loc3_.createEmptyMovieClip("artClip",3);
   _loc3_._x = px;
   _loc3_._y = py;
   _loc3_.elevationWidth = Math.ceil(w / elevationPixelSize);
   _loc3_.elevationHeight = Math.ceil(h / elevationPixelSize);
   _loc3_.elevationBMD = new flash.display.BitmapData(_loc3_.elevationWidth,_loc3_.elevationHeight,false,4294967295);
   _loc3_.elevationBMD.perlinNoise(40 / elevationPixelSize,40 / elevationPixelSize,1,Math.round(Math.random() * 100000),false,true,1,true);
   _loc3_.elevationClip.attachBitmap(_loc3_.elevationBMD,1);
   islandMask.size._width = _loc3_.elevationWidth;
   islandMask.size._height = _loc3_.elevationHeight;
   _loc3_.elevationBMD.draw(islandMask);
   _loc3_.elevationClip._xscale = _loc3_.elevationClip._yscale = elevationPixelSize * 100;
   _loc3_.elevationClip._x = _loc3_.artClip._x = _loc3_.ripplesClip._x = (- w) / 2;
   _loc3_.elevationClip._y = _loc3_.artClip._y = _loc3_.ripplesClip._y = (- h) / 2;
   _loc3_.artClip.filters = [islandOutline];
   _loc3_.elevationClip._visible = false;
   _loc3_.ripplesClip.cacheAsBitmap = true;
   var _loc14_ = _loc3_.elevationWidth * _loc3_.elevationHeight;
   var _loc6_ = 0;
   var _loc11_;
   var _loc10_;
   var _loc4_;
   var _loc2_;
   var _loc7_;
   var _loc9_;
   var _loc13_;
   var _loc12_;
   var _loc5_;
   while(_loc6_ < _loc14_)
   {
      _loc11_ = _loc6_ % _loc3_.elevationWidth;
      _loc10_ = Math.floor(_loc6_ / _loc3_.elevationWidth);
      _loc4_ = _loc3_.elevationBMD.getPixel(_loc11_,_loc10_) / 16777215;
      if(_loc4_ > seaLevel)
      {
         _loc2_ = _loc3_.artClip.attachMovie("IslandChunk","islandChunk" + _loc6_,_loc6_);
         _loc2_._x = _loc11_ * elevationPixelSize + Math.random() * 10 - 5;
         _loc7_ = 0.6;
         _loc9_ = (_loc10_ * elevationPixelSize + Math.random() * 10 - 5) * _loc7_;
         _loc2_._y = _loc9_ + h * (1 - _loc7_) / 2;
         _loc2_._xscale = _loc2_._yscale = (_loc4_ - seaLevel + 0.6) * 50;
         _loc2_.colorsMask.hill.gotoAndStop(Math.ceil(Math.random() * _loc2_.colorsMask.hill._totalframes));
         _loc2_.colorsMask.hill._yscale = (_loc4_ - seaLevel) * 800;
         _loc13_ = (_loc4_ - seaLevel) / (1 - seaLevel - 0.2);
         _loc2_.colors._y += _loc2_.colorsMask.hill._yscale * 0.4;
         _loc2_.colors.gotoAndStop(_loc3_.biome);
         _loc12_ = Math.round(_loc9_ * 100000);
         _loc2_.swapDepths(_loc12_);
         _loc5_ = _loc3_.ripplesClip.attachMovie("IslandChunkRipples","ripples" + _loc6_,_loc6_);
         _loc5_._x = _loc2_._x;
         _loc5_._y = _loc2_._y;
         _loc5_._xscale = _loc5_._yscale = _loc2_._xscale;
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   var _loc8_;
   while(_loc6_ < islandsArray.length)
   {
      _loc8_ = islandsArray[_loc6_];
      if(_loc3_.hitTest(_loc8_))
      {
         islandsArray.splice(_loc6_,1);
         _loc8_.removeMovieClip();
      }
      _loc6_ = _loc6_ + 1;
   }
   islandsArray.push(_loc3_);
   _loc3_.onRollOver = _root.useArrow;
   _loc3_.onRelease = clickIsland;
}
function clickIsland()
{
   blimp.targetIsland = this;
   blimp.targetIsland.artClip.filters = [islandGlow];
   onMouseDown = function()
   {
      blimp.targetIsland.artClip.filters = [islandOutline];
      blimp.targetIsland = null;
      delete onMouseDown;
   };
}
function parallaxChunk()
{
   this._x = this.bx - (this._y - 100) * this._xmouse / 600;
}
var islandsArray = new Array();
var minIslandSize = 50;
var maxIslandSize = 400;
var elevationPixelSize = 6;
var seaLevel = 0.5;
var islandOutline = new flash.filters.GlowFilter(0,0.5,4,4,4);
var islandGlow = new flash.filters.GlowFilter(16777215,0.5,4,4,4);
var numBiomes = 8;
var contrastFilters = contrastClip.filters;
var gameWidth = 640;
var gameHeight = 480;
var mapExtents = 1000;
createEmptyMovieClip("map",1);
map._x = gameWidth / 2;
map._y = gameHeight / 2;
elevationColorsClip._visible = false;
contrastClip._visible = false;
islandMask._visible = false;
var blimp = map.attachMovie("Blimp","blimp",1000000);
var vx = 0;
var vy = 0;
var a = 1;
var damp = 0.88;
blimp.shape.t = 0;
blimp.shape.by = blimp.shape._y;
var gx = blimp._x;
var gy = blimp._y;
water.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
onEnterFrame = update;
i = 0;
while(i < 50)
{
   var wave = map.attachMovie("Wave","wave" + i,i);
   wave._x = Math.random() * mapExtents * 2 - mapExtents;
   wave._y = Math.random() * mapExtents * 2 - mapExtents;
   wave.shape._rotation = Math.random() * 360;
   wave._xscale = Math.random() * 50 + 50;
   wave._yscale = wave._xscale / 2;
   wave._alpha = 25;
   wave.cacheAsBitmap = true;
   i++;
}
i = 0;
while(i < 10)
{
   var w = getRandomInteger(minIslandSize,maxIslandSize);
   var h = getRandomInteger(Math.max(w - 50,minIslandSize),Math.min(w + 50,maxIslandSize));
   var px = Math.random() * mapExtents * 2 - mapExtents;
   var py = Math.random() * mapExtents * 2 - mapExtents;
   createIsland(px,py,w,h);
   i++;
}
generating._visible = false;
