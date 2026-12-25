function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   if(char.avatar.FunBrain_so.data.UGC_biome != undefined)
   {
      terrainType = char.avatar.FunBrain_so.data.UGC_biome;
      groundColor = groundColors[terrainType];
      groundOutlineColor = groundOutlineColors[terrainType];
      mountainColor = blendRGB(groundColor,skyColor,0.8);
      char.avatar.FunBrain_so.data.UGC_biome = undefined;
   }
   createPerlin();
   drawSky();
   drawTerrain();
   drawScenery();
   makeWater();
   if(Math.random() < 0.2)
   {
      if(terrainType == 3)
      {
         loadSnow();
      }
      else
      {
         setRain();
      }
   }
   bitmapLayers();
   if(!hitMode)
   {
      onEnterFrame = update;
   }
   _root.nextFrame();
   loadPropsTray();
}
function propsTrayLoaded()
{
   if(char.avatar.FunBrain_so.data.UGC_gold == undefined)
   {
      char.avatar.FunBrain_so.data.UGC_gold = 100;
   }
   _root.propsTray.gold = _root.propsTray.goldDisplay = char.avatar.FunBrain_so.data.UGC_gold;
   _root.propsTray.fldGold.text = _root.propsTray.goldDisplay;
}
function init()
{
   _root.navBar._visible = false;
   _root.btnPause._visible = false;
   _root.trackCampaign(campaignName,"EnteredLand",biomeNames[terrainType]);
}
function init2()
{
}
function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function loadPropsTray()
{
   _root.createEmptyMovieClip("propsTray",_root.navDepth - 100);
   _root.propsTray.loadMovie("scenes/islandDemo/toolsTray.swf");
}
function clickProp(propNum, propCost)
{
   curPropNum = propNum;
   curPropCost = propCost;
   presentProp();
}
function presentProp()
{
   var _loc2_;
   _root.propsTray.takeClick.gotoAndStop(1);
   var _loc3_;
   if(curPropNum == 7)
   {
      _loc2_ = attachMovie("Interactive" + curPropNum,"ball" + getNextHighestDepth(),getNextHighestDepth());
      fg.swapDepths(getNextHighestDepth());
   }
   else if(curPropNum == 12)
   {
      _loc2_ = propsClip.attachMovie("Interactive" + curPropNum,"door" + propsClip.getNextHighestDepth(),propsClip.getNextHighestDepth());
      fg.swapDepths(getNextHighestDepth());
   }
   else if(tilesArray[curPropNum])
   {
      _loc2_ = sceneryClip.createEmptyMovieClip("tempClip",sceneryClip.getNextHighestDepth());
      setTileDraw();
   }
   else
   {
      _loc3_ = propsClip.createEmptyMovieClip("tempClip",propsClip.getNextHighestDepth());
      _loc2_ = _loc3_.attachMovie("Interactive" + curPropNum,"prop",1);
   }
   curProp = _loc2_;
   if(!tilesArray[curPropNum])
   {
      _loc2_._xscale = propScale;
      _loc2_._yscale = propScale;
      _loc2_.num = curPropNum;
      _loc2_.onEnterFrame = dragProp;
      _loc2_.onMouseDown = dropProp;
   }
   else
   {
      _loc2_.onEnterFrame = moveCameraPanner;
   }
   if(_loc2_.dragPoint != undefined)
   {
      _loc2_.xOffset = - _loc2_.dragPoint._x;
      _loc2_.yOffset = - _loc2_.dragPoint._y;
   }
   else
   {
      _loc2_.xOffset = 0;
      _loc2_.yOffset = 0;
   }
   cameraPanner._x = char._x;
   cameraPanner._y = char._y;
   panChar = cameraPanner;
   _root.propsTray.takeClick._visible = true;
}
function setTileDraw()
{
   _root.propsTray.takeClick.gotoAndStop(2);
   _root.propsTray.takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   _root.propsTray.takeClick.onPress = startTileDraw;
   _root.propsTray.takeClick.onRelease = stopTileDraw;
}
function startTileDraw()
{
   curProp.tileStartX = _xmouse;
   curProp.tileStartY = _ymouse;
   curProp.tileBMD = flash.display.BitmapData.loadBitmap(tilesArray[curPropNum]);
   curProp.outlineAlpha = 65;
   if(tilesArray[curPropNum] == "BarsTile")
   {
      curProp.outlineAlpha = 0;
   }
   curProp.onEnterFrame = function()
   {
      this.clear();
      this.beginBitmapFill(this.tileBMD);
      this.lineStyle(1,0,curProp.outlineAlpha);
      this.moveTo(this.tileStartX,this.tileStartY);
      this.lineTo(_xmouse,this.tileStartY);
      this.lineTo(_xmouse,_ymouse);
      this.lineTo(this.tileStartX,_ymouse);
      this.endFill();
      moveCameraPanner();
   };
}
function stopTileDraw()
{
   panChar = char;
   delete _root.propsTray.takeClick.onPress;
   delete _root.propsTray.takeClick.onRelease;
   _root.propsTray.takeClick.onRollOver = _root.useArrow;
   _root.propsTray.takeClick._visible = false;
   var _loc2_;
   var _loc3_;
   for(var _loc5_ in scene)
   {
      _loc2_ = scene[_loc5_];
      if(_loc2_.isScenery && _loc2_.id == "hit" && _loc2_ != waterHit && _loc2_.hitTest(curProp))
      {
         for(var _loc4_ in scene)
         {
            _loc3_ = scene[_loc4_];
            if(_loc3_.currentHit == _loc2_)
            {
               _loc3_.currentHit = null;
            }
         }
         _loc2_.removeMovieClip();
      }
   }
   if(tilesArray[curPropNum] == "DeleteTile")
   {
      sceneryBMD.draw(curProp,new flash.geom.Matrix(),new flash.geom.ColorTransform(),"erase");
   }
   else
   {
      sceneryBMD.draw(curProp);
   }
   delete curProp.onEnterFrame;
   curProp.removeMovieClip();
   _root.propsTray.gold -= curPropCost;
   char.avatar.FunBrain_so.data.UGC_gold = _root.propsTray.gold;
}
function checkKeyPress()
{
   if(Key.getCode() == 27 && _root.propsTray.takeClick._visible)
   {
      curProp.removeMovieClip();
      panChar = char;
      _root.propsTray.takeClick._visible = false;
   }
   if(tilesArray[curPropNum])
   {
      return undefined;
   }
   if(curPropNum != 7 && Key.getCode() == 37)
   {
      if(curProp._rotation > -45)
      {
         curProp._rotation += -5;
      }
   }
   else if(curPropNum != 7 && Key.getCode() == 39)
   {
      if(curProp._rotation < 45)
      {
         curProp._rotation += 5;
      }
   }
   else if(Key.getCode() == 38)
   {
      if(curProp._yscale < 150)
      {
         curProp._yscale += 10;
         if(curProp._xscale < 0)
         {
            curProp._xscale = - curProp._yscale;
         }
         else
         {
            curProp._xscale = curProp._yscale;
         }
      }
   }
   else if(Key.getCode() == 40)
   {
      if(curProp._yscale > 40)
      {
         curProp._yscale += -10;
         if(curProp._xscale < 0)
         {
            curProp._xscale = - curProp._yscale;
         }
         else
         {
            curProp._xscale = curProp._yscale;
         }
      }
   }
}
function dragProp()
{
   this._x = _xmouse + this.xOffset;
   this._y = _ymouse + this.yOffset;
   moveCameraPanner();
}
function moveCameraPanner()
{
   var _loc1_ = 100;
   if(cameraPanner._x < _xmouse - _loc1_)
   {
      cameraPanner._x += (_xmouse - _loc1_ - cameraPanner._x) / 4;
   }
   else if(cameraPanner._x > _xmouse + _loc1_)
   {
      cameraPanner._x += (_xmouse + _loc1_ - cameraPanner._x) / 4;
   }
   if(cameraPanner._y < _ymouse - _loc1_ + 90)
   {
      cameraPanner._y += (_ymouse - _loc1_ + 90 - cameraPanner._y) / 4;
   }
   else if(cameraPanner._y > _ymouse + _loc1_ + 90)
   {
      cameraPanner._y += (_ymouse + _loc1_ + 90 - cameraPanner._y) / 4;
   }
}
function dropProp()
{
   if(curPropNum == 7)
   {
      delete this.onEnterFrame;
      delete this.onMouseDown;
      this.nextFrame();
      _root.convertToBitmap(this.ball.vectorArt,true);
   }
   else if(curPropNum == 12)
   {
      delete this.onEnterFrame;
      delete this.onMouseDown;
      _root.convertToBitmap(this.doorOpen,true);
      _root.convertToBitmap(this.doorClosed,true);
      addHits(this);
      doorClick = attachMovie("HitClip","doorClick" + getNextHighestDepth(),getNextHighestDepth());
      doorClick.door = this;
      doorClick.wall = this.wall;
      doorClick._x = this._x;
      doorClick._y = this._y;
      doorClick._rotation = this._rotation;
      doorClick._width = 40;
      doorClick._height = this._height;
      doorClick._alpha = 0;
      doorClick.isOpen = true;
      doorClick.onRollOver = _root.useArrow;
      doorClick.onRelease = clickDoor;
      doorClick.onRelease();
   }
   else if(curPropNum == 16)
   {
      numPets++;
      addPet(numPets,this._x,this._y,this._xscale - 25);
      this.removeMovieClip();
   }
   else if(curPropNum == 8)
   {
      addHole(this._x,this._y);
      this.removeMovieClip();
   }
   else if(curPropNum == 17)
   {
      addPile(this._x,this._y);
      this.removeMovieClip();
   }
   else if(curPropNum == 6)
   {
      changeWaterLevel(this._y + 50);
      this.removeMovieClip();
   }
   else
   {
      bitmapProp(this);
      this.removeMovieClip();
   }
   panChar = char;
   _root.propsTray.takeClick._visible = false;
   _root.propsTray.gold -= curPropCost;
   char.avatar.FunBrain_so.data.UGC_gold = _root.propsTray.gold;
}
function placeProp()
{
   delete placeFunction;
   var _loc1_;
   var _loc2_;
   if(curPropNum == 7)
   {
      _loc1_ = attachMovie("Interactive" + curPropNum,"ball" + getNextHighestDepth(),getNextHighestDepth());
      fg.swapDepths(getNextHighestDepth());
   }
   else
   {
      _loc2_ = propsClip.createEmptyMovieClip("tempClip",propsClip.getNextHighestDepth());
      _loc1_ = _loc2_.attachMovie("Interactive" + curPropNum,"prop",1);
   }
   _loc1_._x = char._x;
   if(curPropNum == 7)
   {
      _loc1_._x += (- char.dir) * 20;
      _loc1_.targetScale = 80;
   }
   else
   {
      _loc1_.targetScale = -80 * char.dir;
   }
   _loc1_._y = char._y;
   _loc1_.num = curPropNum;
   _loc1_._xscale = _loc1_._yscale = 0;
   _loc1_.onEnterFrame = growProp;
}
function growProp()
{
   this._xscale += (this.targetScale - this._xscale) / 4;
   this._yscale = Math.abs(this._xscale);
   if(Math.abs(this.targetScale - this._xscale) < 0.2)
   {
      this._xscale = this.targetScale;
      this._yscale = Math.abs(this._xscale);
      delete this.onEnterFrame;
      if(curPropNum == 7)
      {
         this.nextFrame();
         _root.convertToBitmap(this.ball.vectorArt,true);
      }
      else
      {
         bitmapProp(this);
         if(curPropNum == 8)
         {
            addHole(this._x,this._y);
         }
         else if(curPropNum == 17)
         {
            addPile(this._x,this._y);
         }
         this.removeMovieClip();
      }
   }
}
function bitmapProp(refProp)
{
   createEmptyMovieClip("tempClip",getNextHighestDepth());
   var _loc1_ = tempClip.attachMovie("Interactive" + refProp.num,"prop",1);
   _loc1_._x = refProp._x;
   _loc1_._y = refProp._y;
   _loc1_._xscale = refProp._xscale;
   _loc1_._yscale = refProp._yscale;
   _loc1_._rotation = refProp._rotation;
   _loc1_.startWidth = _loc1_._width;
   _loc1_.startHeight = _loc1_._height - 5;
   _loc1_.radians = 3.141592653589793 * (_loc1_._rotation + 90) / 180;
   addHits(refProp);
   propsBMD.draw(tempClip);
   tempClip.removeMovieClip();
}
function addHits(clip, isScenery)
{
   var _loc8_ = 3.141592653589793 * clip._rotation / 180;
   var _loc1_;
   var _loc2_;
   var _loc4_;
   var _loc5_;
   var _loc6_;
   var _loc7_;
   for(var _loc10_ in clip)
   {
      _loc1_ = clip[_loc10_];
      if(_loc1_.exportName != undefined)
      {
         hitDepth--;
         if(_loc1_.exportName == "WallHit" && Math.abs(_loc1_._rotation + clip._rotation) > 5)
         {
            _loc1_.exportName = "WallAngleHit";
         }
         _loc2_ = attachMovie(_loc1_.exportName,"hit" + hitDepth,hitDepth);
         if(isScenery != undefined)
         {
            _loc2_.isScenery = isScenery;
         }
         _loc4_ = Math.abs(clip._xscale) / 100;
         _loc5_ = 1;
         if(clip._xscale < 0)
         {
            _loc5_ = -1;
         }
         _loc6_ = Math.sqrt(_loc1_._x * _loc1_._x + _loc1_._y * _loc1_._y) * _loc4_;
         _loc7_ = Math.atan2(_loc1_._y,_loc5_ * _loc1_._x);
         _loc2_._x = clip._x + _loc6_ * Math.cos(_loc7_ + _loc8_);
         _loc2_._y = clip._y + _loc6_ * Math.sin(_loc7_ + _loc8_);
         _loc2_._xscale = _loc1_._xscale * _loc4_;
         _loc2_._yscale = _loc1_._yscale * _loc4_;
         if(_loc1_.exportName == "WallHit" && _loc2_._width < 40)
         {
            _loc2_._width = 40;
         }
         else if(_loc1_.exportName == "WallAngleHit" && _loc2_._width < 60)
         {
            _loc2_._width = 60;
         }
         _loc2_._rotation = _loc5_ * _loc1_._rotation + clip._rotation;
         if(_loc1_.id == "hit")
         {
            _loc2_._alpha = 0;
         }
         if(curPropNum == 12)
         {
            clip.wall = _loc2_;
         }
      }
   }
}
function setExits()
{
   leftExit.desc = [_root.desc,rightLimit - 50,downLimit];
   leftExit.labelText = "GO LEFT";
   leftExit.angle = 0;
   rightExit.desc = [_root.desc,50,downLimit];
   rightExit.labelText = "GO RIGHT";
   rightExit.scale = -100;
   rightExit.angle = 0;
   leftExit._x = 0;
   rightExit._x = rightLimit;
   leftExit.onPress = rightExit.onPress = function()
   {
      char.exitRoom(this);
   };
   leftExit._height = rightExit._height = downLimit;
   leftExit._y = rightExit._y = downLimit;
}
function reloadScene(biome)
{
   if(biome != undefined)
   {
      char.avatar.FunBrain_so.data.UGC_biome = biome;
   }
   char.loadScene(_root.desc,rightLimit / 2,-200);
}
function createPerlin()
{
   perlinBMD = new flash.display.BitmapData(perlinWidth,perlinHeight,true,16777215);
   var _loc4_ = Math.random() + 1;
   perlinBMD.perlinNoise(perlinHeight * _loc4_,perlinHeight * _loc4_,2,Math.round(Math.random() * 9999),false,true,1,true);
   if(Math.random() < 0.5)
   {
      perlinBMD.applyFilter(perlinBMD,perlinBMD.rectangle,new flash.geom.Point(0,0),contrastFilters[0]);
   }
   var _loc1_ = new flash.display.BitmapData(perlinWidth,perlinHeight,true,16777215);
   createEmptyMovieClip("overlayTerrain",getNextHighestDepth());
   overlayTerrain.createEmptyMovieClip("clip",1);
   overlayTerrain.clip.attachBitmap(_loc1_,1);
   _loc1_.perlinNoise(perlinHeight / 1,perlinHeight / 1,2,Math.round(Math.random() * 9999),false,false,1,true);
   overlayTerrain.clip._alpha = Math.random() * 30 + 20;
   overlayTerrain.clip.blendMode = "difference";
   if(Math.random() < 0.5)
   {
      _loc1_.applyFilter(_loc1_,_loc1_.rectangle,new flash.geom.Point(0,0),contrastFilters[0]);
   }
   perlinBMD.draw(overlayTerrain);
   overlayTerrain.removeMovieClip();
   var _loc2_;
   var _loc6_;
   var _loc5_;
   var _loc3_;
   if(Math.random() < 0.5)
   {
      _loc2_ = new flash.display.BitmapData(perlinWidth,perlinHeight,true,0);
      createEmptyMovieClip("plateauClip",getNextHighestDepth());
      plateauClip.createEmptyMovieClip("clip",1);
      plateauClip.clip.attachBitmap(_loc2_,1);
      _loc6_ = new flash.geom.Point(0,0);
      _loc5_ = new flash.geom.Rectangle(0,0,perlinBMD.width,perlinBMD.height);
      _loc3_ = 4286611584;
      _loc2_.threshold(perlinBMD,_loc5_,_loc6_,">",_loc3_,_loc3_,4294967295,false);
      plateauClip.clip._alpha = 85;
      perlinBMD.draw(plateauClip);
      plateauClip.removeMovieClip();
   }
   createEmptyMovieClip("flatnessOverlay",getNextHighestDepth());
   flatnessOverlay.beginFill(terrainFlatColor,terrainFlatness);
   flatnessOverlay.lineTo(perlinWidth,0);
   flatnessOverlay.lineTo(perlinWidth,perlinHeight);
   flatnessOverlay.lineTo(0,perlinHeight);
   flatnessOverlay.endFill();
   perlinBMD.draw(flatnessOverlay);
   flatnessOverlay.removeMovieClip();
}
function drawSky()
{
   if(skyColor / 16777215 < 0.25)
   {
      drawNightSky();
   }
   bdVector.createEmptyMovieClip("sky",0);
   var _loc4_ = "linear";
   var _loc3_ = [skyColor,skyColor2];
   var _loc2_ = [100,100];
   var _loc5_ = [0,255];
   var _loc1_ = new flash.geom.Matrix();
   _loc1_.createGradientBox(rightLimit,downLimit / 2,-1.5707963267948966,0,0);
   bdVector.sky.beginGradientFill(_loc4_,_loc3_,_loc2_,_loc5_,_loc1_);
   bdVector.sky.moveTo(0,0);
   bdVector.sky.lineTo(rightLimit,0);
   bdVector.sky.lineTo(rightLimit,downLimit);
   bdVector.sky.lineTo(0,downLimit);
   bdVector.sky.endFill();
   cloudPerlinBMD = new flash.display.BitmapData(cloudPerlinWidth,cloudPerlinHeight,true,16777215);
   cloudPerlinBMD.perlinNoise(40 + Math.random() * 150,40 + Math.random() * 30,4,Math.round(Math.random() * 9999),false,false,1,true);
   bdVector.createEmptyMovieClip("clouds",20);
   bdVector.clouds.attachBitmap(cloudPerlinBMD,1);
   bdVector.clouds._xscale = bdVector.clouds._yscale = cloudPerlinPixelSize * 100;
   bdVector.clouds.filters = cloudFilters;
   bdVector.clouds.blendMode = "overlay";
   bdVector.clouds._alpha = Math.random() * 50;
   terrainPoints = new Array();
   pixelY = 0;
   terrainHeightOffset = 60;
   bdVector.createEmptyMovieClip("mountains",21);
   bdVector.mountains.lineStyle(1,0,10);
   mountainColor = blendRGB(groundColor,skyColor,0.9);
   bdVector.mountains.beginFill(mountainColor);
   bdVector.mountains.moveTo(0,downLimit);
   i = 0;
   while(i < perlinWidth)
   {
      terrainPoints.push(new flash.geom.Point(i * perlinPixelSize,getTerrainHeight(i)));
      i++;
   }
   curveThroughPoints(terrainPoints,bdVector.mountains);
   bdVector.mountains.lineTo(rightLimit,downLimit);
   bdVector.mountains.lineTo(0,downLimit);
   bdVector.mountains.endFill();
   terrainPoints = new Array();
   pixelY = Math.round(basePixelY / 2);
   terrainHeightOffset = 50;
   bdVector.createEmptyMovieClip("mountains2",22);
   mountainColor = blendRGB(groundColor,skyColor,0.7);
   bdVector.mountains2.beginFill(mountainColor);
   bdVector.mountains2.moveTo(0,downLimit);
   i = 0;
   while(i < perlinWidth)
   {
      terrainPoints.push(new flash.geom.Point(i * perlinPixelSize,getTerrainHeight(i)));
      i++;
   }
   doBackdropScenery = true;
   curveThroughPoints(terrainPoints,bdVector.mountains2);
   bdVector.mountains2.lineTo(rightLimit,downLimit + 200);
   bdVector.mountains2.lineTo(0,downLimit + 200);
   bdVector.mountains2.endFill();
   bdVector.mountains2.filters = [mountainBorder];
   terrainPoints = new Array();
   pixelY = Math.round(basePixelY / 2) + 5;
   terrainHeightOffset = 25;
   bdVector.createEmptyMovieClip("mountains3",23);
   bdVector.mountains3.lineStyle(1,0,5);
   mountainColor = blendRGB(groundColor,skyColor,0.6);
   bdVector.mountains3.beginFill(mountainColor);
   bdVector.mountains3.moveTo(0,downLimit);
   i = 0;
   while(i < perlinWidth)
   {
      terrainPoints.push(new flash.geom.Point(i * perlinPixelSize,getTerrainHeight(i)));
      i++;
   }
   curveThroughPoints(terrainPoints,bdVector.mountains3);
   doBackdropScenery = false;
   bdVector.mountains3.lineTo(rightLimit,downLimit + 200);
   bdVector.mountains3.lineTo(0,downLimit + 200);
   bdVector.mountains3.endFill();
   bdVector.mountains3.filters = [mountainBorder];
}
function drawNightSky()
{
   fgVector.createEmptyMovieClip("darkness",fgVector.getNextHighestDepth());
   fgVector.darkness.beginFill(skyColor);
   fgVector.darkness.moveTo(0,0);
   fgVector.darkness.lineTo(rightLimit,0);
   fgVector.darkness.lineTo(rightLimit,downLimit);
   fgVector.darkness.lineTo(0,downLimit);
   fgVector.darkness.endFill();
   fgVector.darkness._alpha = 50;
   var _loc3_ = bdVector.createEmptyMovieClip("stars",1);
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ <= 200)
   {
      _loc1_ = _loc3_.attachMovie("Star","star" + _loc2_,_loc2_);
      _loc1_._x = Math.random() * rightLimit;
      _loc1_._y = Math.random() * downLimit;
      _loc1_._xscale = _loc1_._yscale = Math.random() * 75 + 25;
      _loc1_._alpha = Math.random() * 100;
      _loc2_ = _loc2_ + 1;
   }
}
function drawTerrain()
{
   bgVector.createEmptyMovieClip("terrain",1000);
   pixelY = basePixelY;
   terrainHeightOffset = 0;
   terrainPoints = new Array();
   bgVector.terrain.clear();
   bgVector.terrain.lineStyle(2,groundOutlineColor);
   bgVector.terrain.beginFill(groundColor);
   bgVector.terrain.moveTo(0,downLimit);
   i = 0;
   while(i < perlinWidth)
   {
      terrainPoints.push(new flash.geom.Point(i * perlinPixelSize,getTerrainHeight(i)));
      i++;
   }
   i = 1;
   var _loc5_;
   var _loc4_;
   var _loc3_;
   var _loc2_;
   var _loc1_;
   while(i < terrainPoints.length)
   {
      _loc5_ = terrainPoints[i].x - terrainPoints[i - 1].x;
      _loc4_ = terrainPoints[i].y - terrainPoints[i - 1].y;
      _loc3_ = flash.geom.Point.distance(terrainPoints[i],terrainPoints[i - 1]);
      _loc2_ = 180 * Math.atan2(_loc4_,_loc5_) / 3.141592653589793;
      terrainAngles[i] = _loc2_;
      if(hitMode)
      {
         if(Math.abs(_loc2_) > 60)
         {
            _loc1_ = attachMovie("TerrainWallHit","terrainHit" + getNextHighestDepth(),getNextHighestDepth());
            _loc1_._width = 60;
            _loc1_._height = _loc3_ * 4 / 3;
            if(_loc2_ < 0)
            {
               _loc1_._x = terrainPoints[i - 1].x + 25;
               _loc1_._y = terrainPoints[i - 1].y;
               _loc1_._rotation = _loc2_ + 90;
            }
            else
            {
               _loc1_._x = terrainPoints[i].x - 25;
               _loc1_._y = terrainPoints[i].y;
               _loc1_._rotation = _loc2_ - 90;
            }
         }
         else
         {
            _loc1_ = attachMovie("TerrainHit","terrainHit" + getNextHighestDepth(),getNextHighestDepth());
            _loc1_._width = _loc3_ + 2;
            _loc1_._rotation = _loc2_;
            _loc1_._x = terrainPoints[i].x;
            _loc1_._y = terrainPoints[i].y;
         }
      }
      i++;
   }
   curveThroughPoints(terrainPoints,bgVector.terrain);
   bgVector.terrain.lineTo(rightLimit,downLimit);
   bgVector.terrain.lineTo(0,downLimit);
   bgVector.terrain.endFill();
   terrainPoints = new Array();
   pixelY = basePixelY + 1;
   terrainHeightOffset = -30 * ((100 - terrainFlatness) / 100) - 10;
   bgVector.terrain.lineStyle(0,0,0);
   bgVector.terrain.beginFill(0,10);
   bgVector.terrain.moveTo(0,downLimit);
   i = 0;
   while(i < perlinWidth)
   {
      terrainPoints.push(new flash.geom.Point(i * perlinPixelSize,getTerrainHeight(i)));
      i++;
   }
   curveThroughPoints(terrainPoints,bgVector.terrain);
   bgVector.terrain.lineTo(rightLimit,downLimit);
   bgVector.terrain.lineTo(0,downLimit);
   bgVector.terrain.endFill();
   pixelY = basePixelY;
   terrainHeightOffset = -10;
}
function drawScenery()
{
   pixelY = basePixelY;
   terrainHeightOffset = 0;
   createEmptyMovieClip("tempClip",getNextHighestDepth());
   createEmptyMovieClip("tempClip2",getNextHighestDepth());
   i = 1;
   var _loc3_;
   var _loc5_;
   while(i <= numGroundObjects)
   {
      _loc3_ = tempClip.attachMovie("GroundObject" + terrainType,"groundObject" + i,i);
      _loc3_._x = Math.random() * rightLimit;
      _loc3_._y = getTerrainHeight(Math.floor(_loc3_._x / perlinPixelSize)) + 20;
      _loc3_.curFrame = Math.ceil(Math.random() * _loc3_._totalframes);
      _loc3_.gotoAndStop(_loc3_.curFrame);
      _loc3_._xscale = _loc3_._yscale = Math.random() * 150 + 50;
      _loc3_._rotation = terrainAngles[Math.floor(_loc3_._x / perlinPixelSize)] + Math.random() * 10 - 5;
      _loc3_.shadow._visible = false;
      if(terrainType == 2)
      {
         _loc5_ = bg.attachMovie("Fly","fly" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
         _loc5_._x = _loc3_._x;
         _loc5_._y = _loc3_._y - 50;
      }
      i++;
   }
   i = 1;
   var _loc7_;
   var _loc4_;
   var _loc8_;
   var _loc6_;
   while(i <= numTrees)
   {
      if(i == numTrees && Math.random() < 0.1)
      {
         _loc7_ = tempClip.attachMovie("Artifact","tree" + i,i + 100);
      }
      else
      {
         _loc7_ = tempClip.attachMovie("Tree" + terrainType,"tree" + i,i + 100);
      }
      _loc7_.gotoAndStop(Math.ceil(Math.random() * _loc7_._totalframes));
      _loc7_._x = Math.random() * rightLimit;
      _loc7_._y = getTerrainHeight(Math.floor(_loc7_._x / perlinPixelSize)) + 20;
      _loc7_._xscale = _loc7_._yscale = Math.random() * 25 + 100;
      if(Math.random() < 0.5)
      {
         _loc7_._xscale *= -1;
      }
      _loc7_._rotation = 0.7 * terrainAngles[Math.floor(_loc7_._x / perlinPixelSize)] + Math.random() * 10 - 5;
      if(terrainType == 0)
      {
         _loc4_ = bg.attachMovie("Butterfly","butterfly" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
         _loc4_._x = _loc7_._x;
         _loc4_._y = _loc7_._y - 150;
      }
      _loc8_ = new flash.geom.Transform(_loc7_);
      _loc6_ = new flash.geom.ColorTransform(1,1,1,1,getRandomColorOffset(),getRandomColorOffset(),getRandomColorOffset(),0);
      _loc8_.colorTransform = _loc6_;
      i++;
   }
   i = 1;
   var _loc2_;
   while(i <= numTreasures)
   {
      _loc2_ = sceneryClip.attachMovie("Treasure","treasure" + i,i + 100);
      if(Math.random() < 0.9)
      {
         _loc2_.gotoAndStop(1);
         _loc2_._xscale = _loc2_._yscale = Math.random() * 125 + 25;
      }
      else
      {
         _loc2_.gotoAndStop(1 + Math.ceil(Math.random() * (_loc2_._totalframes - 1)));
         _loc2_._xscale = _loc2_._yscale = Math.random() * 20 + 80;
      }
      _loc2_._x = Math.random() * rightLimit;
      _loc2_._y = getTerrainHeight(Math.floor(_loc2_._x / perlinPixelSize)) + 20 + Math.random() * 200;
      if(Math.random() < 0.5)
      {
         _loc2_._xscale *= -1;
      }
      _loc2_._rotation = 0.3 * terrainAngles[Math.floor(_loc2_._x / perlinPixelSize)] + Math.random() * 10 - 5;
      _loc8_ = new flash.geom.Transform(_loc2_);
      _loc6_ = new flash.geom.ColorTransform(1,1,1,1,getRandomColorOffset(),getRandomColorOffset(),getRandomColorOffset(),0);
      _loc8_.colorTransform = _loc6_;
      _loc2_.cacheAsBitmap = true;
      _loc2_.onEnterFrame = updateTreasure;
      _loc2_.sparkle = sceneryClip2.attachMovie("TreasureSparkle","treasureSparkle" + i,i + 100);
      _loc2_.sparkle._x = _loc2_._x;
      _loc2_.sparkle._y = _loc2_._y - _loc2_._height / 2;
      _loc2_.sparkle._xscale = _loc2_._xscale;
      _loc2_.sparkle._yscale = _loc2_._yscale;
      _loc2_.sparkle.t = i;
      i++;
   }
   i = 1;
   while(i <= numGroundObjects * 2)
   {
      _loc3_ = tempClip2.attachMovie("GroundObject" + terrainType,"groundObject" + i,i);
      _loc3_._x = Math.random() * rightLimit;
      _loc3_._y = getTerrainHeight(Math.floor(_loc3_._x / perlinPixelSize)) + 50 + Math.random() * 100;
      _loc3_.swapDepths(5000 + Math.round(1000 * _loc3_._y));
      _loc3_.gotoAndStop(Math.ceil(Math.random() * _loc3_._totalframes));
      _loc3_._xscale = _loc3_._yscale = Math.random() * 75 + 25;
      _loc3_._rotation = 0.5 * terrainAngles[Math.floor(_loc3_._x / perlinPixelSize)];
      i++;
   }
   sceneryBMD.draw(tempClip);
   sceneryBMD2.draw(tempClip2);
   tempClip.onEnterFrame = function()
   {
      i = 1;
      var _loc2_;
      while(i <= numTrees)
      {
         _loc2_ = this["tree" + i];
         addHits(_loc2_,true);
         i++;
      }
      delete this.onEnterFrame;
      this.removeMovieClip();
   };
   tempClip2.removeMovieClip();
   i = 1;
   while(i <= numPets)
   {
      addPet(i);
      i++;
   }
}
function getRandomColorOffset()
{
   var _loc1_ = Math.round(Math.random() * 20 - 10);
   return _loc1_;
}
function addPet(num, px, py, baseScale, isTreasure)
{
   var _loc1_ = attachMovie("Pet","pet" + num,getNextHighestDepth());
   if(isTreasure)
   {
      _loc1_.isTreasure = true;
      _loc1_.gotoAndStop(3);
   }
   if(baseScale != undefined)
   {
      _loc1_.baseScale = _loc1_._xscale = _loc1_._yscale = baseScale;
   }
   if(px == undefined)
   {
      _loc1_._x = Math.random() * rightLimit;
   }
   else
   {
      _loc1_._x = px;
   }
   if(py == undefined)
   {
      _loc1_._y = downLimit;
   }
   else
   {
      _loc1_._y = py;
   }
   fg.swapDepths(getNextHighestDepth());
}
function makeWater()
{
   attachMovie("SwimHit","waterHit",getNextHighestDepth());
   waterHit._x = rightLimit / 2;
   waterHit._y = waterLevel;
   waterHit._width = rightLimit;
   waterHit._alpha = 0;
   drawBackdropWater();
   drawWater();
}
function changeWaterLevel(newWaterLevel)
{
   if(newWaterLevel != waterLevel)
   {
      waterLevel = newWaterLevel;
      waterHit._y = waterLevel;
      drawBackdropWater();
      bd.mc0_0.removeMovieClip();
      bd.mc1_0.removeMovieClip();
      _root.makeBackdrop();
   }
   drawWater();
   fg.mc0_0.removeMovieClip();
   fg.mc1_0.removeMovieClip();
   _root.makeForeground();
}
function drawBackdropWater()
{
   var _loc1_ = waterLevel - 150;
   bdVector.createEmptyMovieClip("water",100);
   bdVector.water.lineStyle(1,waterBorderColor,50);
   bdVector.water.beginFill(waterColor,100);
   bdVector.water.moveTo(0,_loc1_);
   bdVector.water.lineTo(rightLimit,_loc1_);
   bdVector.water.lineTo(rightLimit,downLimit);
   bdVector.water.lineTo(0,downLimit);
   bdVector.water.endFill();
}
function drawWater()
{
   var _loc2_ = waterLevel - 50;
   var _loc3_ = new Array();
   pixelY = basePixelY;
   terrainHeightOffset = 0;
   fgVector.clear();
   fgVector.lineStyle(3,waterBorderColor,0);
   fgVector.beginFill(waterColor,85);
   fgVector.moveTo(0,_loc2_);
   i = 0;
   var _loc1_;
   while(i < perlinWidth)
   {
      _loc1_ = Math.max(0,0.2 * (_loc2_ - getTerrainHeight(i)));
      if(_loc1_ > 0)
      {
         _loc1_ += 10;
      }
      _loc3_.push(new flash.geom.Point(i * perlinPixelSize,_loc2_ + _loc1_));
      i++;
   }
   curveThroughPoints(_loc3_,fgVector);
   fgVector.lineTo(rightLimit,downLimit);
   fgVector.lineTo(0,downLimit);
   fgVector.endFill();
}
function bitmapLayers()
{
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
   fg.mc1_0._x += 1;
}
function update()
{
   var _loc2_;
   var _loc6_;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   var _loc7_;
   var _loc8_;
   var _loc9_;
   for(var _loc10_ in this)
   {
      _loc2_ = this[_loc10_];
      if(_loc2_.isPlayer || _loc2_.isObject)
      {
         if(waterHit && _loc2_.currentHit == waterHit)
         {
            _loc6_ = getMidY(_loc2_._x);
            if(_loc6_ < _loc2_._y - 10)
            {
               _loc2_.baseGround = _loc6_;
               _loc2_.ground = _loc2_.baseGround;
               _loc2_.currentHit = null;
               _loc2_.swimming = false;
            }
         }
         else if(_loc2_.currentHit != null)
         {
            _loc6_ = getMidY(_loc2_._x);
            if(_loc6_ < _loc2_._y)
            {
               _loc2_.baseGround = _loc6_;
               _loc2_.ground = _loc2_.baseGround;
               _loc2_.currentHit = null;
            }
         }
         else if(_loc2_.currentHit == null)
         {
            _loc2_.baseGround = getMidY(_loc2_._x);
            _loc2_.ground = _loc2_.baseGround;
            _loc4_ = terrainAngles[Math.ceil(_loc2_._x / perlinPixelSize)];
            if(_loc2_.isPlayer)
            {
               if(!_loc2_.jumping && _loc4_ > 0 != _loc2_.speed > 0)
               {
                  _loc3_ = 2;
                  _loc2_.speed *= (Math.pow(90,_loc3_) - Math.pow(_loc4_,_loc3_)) / Math.pow(90,_loc3_);
               }
            }
            else if(!_loc2_.isPet)
            {
               if(!_loc2_.jumping)
               {
                  _loc5_ = 3.141592653589793 * _loc4_ / 180;
                  _loc7_ = 3 * _loc5_ / 1.5707963267948966;
                  _loc8_ = _loc7_ * Math.cos(_loc5_);
                  _loc9_ = _loc7_ * Math.sin(_loc5_);
                  _loc2_.speed += _loc8_;
                  _loc2_.vSpeed += _loc9_;
               }
            }
         }
         if(_loc2_.isObject && _loc2_.hit.hitTest(char.hit))
         {
            _loc2_.speed += char.speed;
            if(_loc2_.speed > 12)
            {
               _loc2_.speed = 12;
            }
            else if(_loc2_.speed < -12)
            {
               _loc2_.speed = -12;
            }
         }
      }
   }
}
function getMidY(px)
{
   var _loc1_ = Math.floor(px / perlinPixelSize);
   var _loc2_ = Math.ceil(px / perlinPixelSize);
   if(_loc2_ == _loc1_)
   {
      _loc2_ += 1;
   }
   var _loc3_ = getTerrainHeight(_loc1_);
   var _loc5_ = getTerrainHeight(_loc2_);
   var _loc6_ = Math.round(_loc3_ + (_loc5_ - _loc3_) * (px / perlinPixelSize - _loc1_) / (_loc2_ - _loc1_));
   return _loc6_;
}
function getTerrainHeight(px)
{
   var _loc1_ = downLimit * (perlinBMD.getPixel(px,pixelY) / 16777215) + terrainHeightOffset;
   return downLimit - _loc1_;
}
function curveThroughPoints(pointsArray, artClip)
{
   artClip.moveTo(pointsArray[0].x,pointsArray[0].y);
   if(pointsArray.length < 2)
   {
      return undefined;
   }
   if(pointsArray.length == 2)
   {
      artClip.lineTo(pointsArray[1].x,pointsArray[1].y);
      return undefined;
   }
   i = 1;
   var _loc3_;
   var _loc1_;
   var _loc5_;
   while(i < pointsArray.length - 1)
   {
      _loc3_ = flash.geom.Point.interpolate(pointsArray[i],pointsArray[i + 1],0.5);
      if(i == pointsArray.length - 2)
      {
         _loc3_ = pointsArray[i + 1];
      }
      artClip.curveTo(pointsArray[i].x,pointsArray[i].y,_loc3_.x,_loc3_.y);
      if(doBackdropScenery && Math.random() < 0.8)
      {
         _loc1_ = artClip.attachMovie("Tree" + terrainType,"tree" + artClip.getNextHighestDepth(),artClip.getNextHighestDepth());
         _loc1_.gotoAndStop(Math.ceil(Math.random() * _loc1_._totalframes));
         _loc1_._x = pointsArray[i].x + Math.random() * 40 - 20;
         _loc1_._y = pointsArray[i].y + 20;
         _loc1_._xscale = _loc1_._yscale = Math.random() * pixelY + pixelY / 2;
         if(Math.random() < 0.5)
         {
            _loc1_._xscale *= -1;
         }
         _loc1_._rotation = Math.random() * 20 - 10;
         _loc5_ = new Color(_loc1_);
         _loc5_.setRGB(mountainColor);
      }
      i++;
   }
}
function addPile(px, py)
{
   createEmptyMovieClip("tempPileClip",getNextHighestDepth());
   var _loc2_ = tempPileClip.attachMovie("Pile","pile",1);
   _loc2_._x = Math.round(px / perlinPixelSize);
   _loc2_._y = basePixelY;
   _loc2_._xscale = _loc2_._yscale = curProp._yscale / perlinPixelSize;
   _loc2_._alpha = 12 + (curProp._yscale - 100) / 10;
   perlinBMD.draw(tempPileClip);
   drawTerrain();
   bg.mc0_0.removeMovieClip();
   bg.mc1_0.removeMovieClip();
   _root.makeBackground();
   if(waterHit)
   {
      changeWaterLevel(waterLevel);
   }
   tempPileClip.removeMovieClip();
}
function addHole(px, py)
{
   createEmptyMovieClip("tempHoleClip",getNextHighestDepth());
   var _loc5_ = tempHoleClip.attachMovie("Hole","hole",1);
   if(py > getTerrainHeight(Math.round(px / perlinPixelSize)) - 50)
   {
      _loc5_._x = Math.round(px / perlinPixelSize);
      _loc5_._y = basePixelY;
      _loc5_._xscale = _loc5_._yscale = curProp._yscale / perlinPixelSize;
      _loc5_._alpha = 12 + (curProp._yscale - 100) / 10;
      perlinBMD.draw(tempHoleClip);
      drawTerrain();
      bg.mc0_0.removeMovieClip();
      bg.mc1_0.removeMovieClip();
      _root.makeBackground();
      if(waterHit)
      {
         changeWaterLevel(waterLevel);
      }
   }
   _loc5_.nextFrame();
   _loc5_._x = px;
   _loc5_._y = py;
   _loc5_._alpha = 100;
   _loc5_._xscale = _loc5_._yscale = 0.9 * curProp._yscale;
   sceneryBMD.draw(tempHoleClip,new flash.geom.Matrix(),new flash.geom.ColorTransform(),"erase");
   _loc5_._xscale = _loc5_._yscale = 1 * curProp._yscale;
   propsBMD.draw(tempHoleClip,new flash.geom.Matrix(),new flash.geom.ColorTransform(),"erase");
   _loc5_._xscale = _loc5_._yscale = 1 * curProp._yscale;
   sceneryBMD2.draw(tempHoleClip,new flash.geom.Matrix(),new flash.geom.ColorTransform(),"erase");
   var _loc4_;
   var _loc3_;
   for(var _loc7_ in this)
   {
      _loc4_ = this[_loc7_];
      if(_loc4_.id == "hit" && _loc4_ != waterHit && _loc4_.hitTest(_loc5_.hit))
      {
         for(var _loc6_ in this)
         {
            _loc3_ = this[_loc6_];
            if(_loc3_.currentHit == _loc4_)
            {
               _loc3_.currentHit = null;
            }
         }
         _loc4_.removeMovieClip();
      }
   }
   tempHoleClip.removeMovieClip();
   char.vSpeed -= 15;
   char.airControl = false;
   makeExplosion(px,py,200);
}
function makeExplosion(px, py, range)
{
   i = 1;
   var _loc1_;
   var _loc3_;
   while(i <= 40)
   {
      _loc1_ = fg.attachMovie("Dirt","dirt" + i,fg.getNextHighestDepth());
      _loc1_._x = px + Math.random() * range - range / 2;
      _loc1_._y = py + Math.random() * range - range / 2;
      _loc1_._xscale = _loc1_._yscale = Math.random() * 75 + 25;
      _loc1_._rotation = Math.random() * 360;
      _loc3_ = new Color(_loc1_);
      _loc3_.setRGB(groundColor + Math.round(Math.random() * 100 - 50));
      _loc1_.vx = (_loc1_._x - px) * 0.5;
      _loc1_.vy = (_loc1_._y - py) * 0.5;
      _loc1_.onEnterFrame = moveDirt;
      i++;
   }
}
function moveDirt()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setRain()
{
   _root.createEmptyMovieClip("rainEffect",_root.popupDepth - 3);
   _root.rainEffect.loadMovie("popups/Train/rain.swf");
   createEmptyMovieClip("rainCheck",getNextHighestDepth());
   rainCheck.onEnterFrame = function()
   {
      if(_root.rainEffect.rainAngle)
      {
         delete this.onEnterFrame;
         _root.rainEffect.raining = true;
         this.onEnterFrame = function()
         {
            if(Math.random() * 300 < 1)
            {
               _root.rainEffect.raining = !_root.rainEffect.raining;
            }
         };
      }
   };
   fgVector.createEmptyMovieClip("clouds",fgVector.getNextHighestDepth());
   fgVector.clouds.attachBitmap(cloudPerlinBMD,1);
   fgVector.clouds._width = rightLimit + 80;
   fgVector.clouds._height = downLimit + 80;
   fgVector.clouds._x = -40;
   fgVector.clouds._y = -40;
   fgVector.clouds.filters = [cloudBlur];
   fgVector.clouds._alpha = 50;
}
function loadSnow()
{
   i = 1;
   while(i <= 20)
   {
      snow = fg.attachMovie("Snow","snow" + i,fg.getNextHighestDepth());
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
function updateTreasure()
{
   this.sparkle._rotation += 5;
   this.sparkle.t += 0.1;
   this.sparkle._alpha = 300 * Math.sin(this.sparkle.t) - 225;
   if(this.hit.hitTest(char.avatar.hit))
   {
      _root.trackCampaign(campaignName,"ObjectCollected","Treasure");
      if(this._currentframe > 1)
      {
         _root.propsTray.gold += 100;
      }
      else
      {
         _root.propsTray.gold += 2 * Math.ceil(this._yscale / 10);
      }
      char.avatar.FunBrain_so.data.UGC_gold = _root.propsTray.gold;
      delete this.onEnterFrame;
      this.sparkle.removeMovieClip();
      this.removeMovieClip();
   }
}
function clickDoor()
{
   this.isOpen = !this.isOpen;
   if(this.isOpen)
   {
      this.door.doorClosed._visible = false;
      this.door.doorOpen._visible = true;
      this.wall.id = null;
   }
   else
   {
      this.door.doorClosed._visible = true;
      this.door.doorOpen._visible = false;
      this.wall.id = "hit";
   }
}
function hexToRGB(hex)
{
   var _loc1_ = hex >> 16;
   var _loc2_ = hex - (_loc1_ << 16);
   var _loc3_ = _loc2_ >> 8;
   var _loc4_ = _loc2_ - (_loc3_ << 8);
   return {r:_loc1_,g:_loc3_,b:_loc4_};
}
function blendRGB(color1, color2, t)
{
   var _loc1_ = hexToRGB(color1);
   var _loc2_ = hexToRGB(color2);
   var _loc4_ = _loc1_.r + (_loc2_.r - _loc1_.r) * t << 16 | _loc1_.g + (_loc2_.g - _loc1_.g) * t << 8 | _loc1_.b + (_loc2_.b - _loc1_.b) * t;
   return _loc4_;
}
function snapshot(snapSize)
{
   if(snapSize == undefined)
   {
      snapSize = 0.125;
   }
   snap = new flash.display.BitmapData(Math.floor(rightLimit * snapSize),Math.floor(downLimit * snapSize));
   snapMatrix = new flash.geom.Matrix();
   snapMatrix.scale(snapSize,snapSize);
   var _loc6_ = new flash.geom.Point(bd._width,bd._height);
   var _loc7_ = new flash.geom.Point(bd._x,bd._y);
   bd._width = rightLimit * 1.2;
   bd._height = downLimit * 1.2;
   bd._x = bd._y = 0;
   snap.draw(this,snapMatrix,new flash.geom.ColorTransform(),"normal",snap.rectangle,true);
   bd._width = _loc6_.x;
   bd._height = _loc6_.y;
   bd._x = _loc7_.x;
   bd._y = _loc7_.y;
   if(snapshotLoader == undefined)
   {
      createEmptyMovieClip("snapshotLoader",getNextHighestDepth());
   }
   if(_root.propsTray.snapshotLoader == undefined)
   {
      _root.propsTray.attachMovie("SnapshotLoader","snapshotLoader",_root.propsTray.getNextHighestDepth());
   }
   _root.propsTray.snapshotLoader.bar._xscale = 0;
   _root.propsTray.snapshotLoader._x = 320;
   _root.propsTray.snapshotLoader._y = 450;
   snapshotLoader.col = 0;
   snapshotLoader.row = 0;
   snapshotLoader.pixels = new Array();
   snapshotLoader.onEnterFrame = function()
   {
      this.row = 0;
      var _loc3_;
      while(this.row <= snap.height)
      {
         _loc3_ = snap.getPixel(this.col,this.row).toString(16);
         this.pixels.push(_loc3_);
         this.row++;
      }
      this.col++;
      var _loc4_;
      if(this.col > snap.width)
      {
         _loc4_ = new LoadVars();
         _loc4_.img = this.pixels.toString();
         _loc4_.height = snap.height;
         _loc4_.width = snap.width;
         _loc4_.login = char.avatar.loadLogin();
         _loc4_.age = _root.CharacterAge;
         _loc4_.gender = _root.CharacterGender;
         _loc4_.fullName = char.avatar.loadName();
         _loc4_.send(_root.getPrefix() + "/save_image.php","_blank","POST");
         _root.trackCampaign(campaignName,"Completed","Snapshot","Width " + snap.width);
         snap.dispose();
         delete this.onEnterFrame;
         _root.propsTray.snapshotLoader.removeMovieClip();
         this.removeMovieClip();
      }
      _root.propsTray.snapshotLoader.bar._xscale = 100 * (this.col / snap.width);
   };
}
function spawnMoreGold()
{
   numPets++;
   var _loc1_ = char._x - 200;
   if(char._x < rightLimit / 2)
   {
      _loc1_ = char._x + 200;
   }
   addPet(numPets,_loc1_,char._y - 480,Math.random() * 25 + 75,true);
}
gravity = 1.5;
leftLimit = 0;
rightLimit = 2600;
upLimit = 0;
downLimit = 1600;
baseGround = downLimit;
roomName = "Land Prototype AS2";
roomNo = 0;
var petColorsBMD = new flash.display.BitmapData(200,1,false,0);
petColorsBMD.draw(petColorsClip);
petColorsClip._visible = false;
var numPets = Math.round(Math.random() * 4);
var skyColorsBMD = new flash.display.BitmapData(200,1,false,0);
skyColorsBMD.draw(skyColorsClip);
skyColorsClip._visible = false;
var scene = this;
var hitMode = false;
var perlinBMD;
var perlinPixelSize = 30;
var perlinWidth = Math.ceil(rightLimit / perlinPixelSize) + 1;
var perlinHeight = Math.ceil(downLimit / perlinPixelSize) + 1;
var terrainPoints = new Array();
var terrainAngles = new Array();
var terrainFlatness = Math.random() * 150 - 50;
var terrainFlatColor = 5592405;
var horizonLevel = downLimit - downLimit * terrainFlatColor / 16777215 - 200;
var terrainHeightOffset = 0;
var basePixelY = Math.round(perlinHeight / 2);
var pixelY = basePixelY;
var skyColorIndex = Math.floor(Math.random() * skyColorsBMD.width);
var skyColor = skyColorsBMD.getPixel(skyColorIndex,0);
var skyColor2 = skyColorsBMD.getPixel(skyColorIndex + 30,0);
var biomeNames = ["Park","Beach","Swamp","Snow","Sandstone","Field","Crystal","Cliff"];
var groundColors = [6719284,14335585,7425579,14543340,14052152,10728793,9206948,10922380];
var groundOutlineColors = [2371602,6903576,4271384,8235959,9257245,5990190,3880514,6119502];
var mountainColors = [4890058,8890246,5199669,9354700,10393228,8239775,7507388,7906983];
var terrainType = Math.floor(Math.random() * groundColors.length);
var contrastFilters = contrastClip.filters;
var cloudBlur = new flash.filters.BlurFilter(10,10,3);
var cloudFilters = contrastClip2.filters;
cloudFilters.push(cloudBlur);
var cloudPerlinBMD;
var cloudPerlinPixelSize = 10;
var cloudPerlinWidth = Math.ceil(rightLimit / cloudPerlinPixelSize);
var cloudPerlinHeight = Math.ceil(downLimit / cloudPerlinPixelSize);
var numGroundObjects = Math.round(Math.random() * 30);
var numTrees = Math.round(Math.random() * 10);
var w = 640;
var h = 480;
var waterLevel = downLimit * (0.6 + Math.random() * 0.35);
var waterColor = blendRGB(skyColor,2129591,0.1);
var waterBorderColor = blendRGB(waterColor,16777215,0.5);
var groundColor = groundColors[terrainType];
var groundOutlineColor = groundOutlineColors[terrainType];
var mountainColor = blendRGB(groundColor,skyColor,1);
var hitDepth = 10000;
var mountainBorder = new flash.filters.GlowFilter(0,0.4,2,2,2);
var propScale = 80;
var tilesArray = new Array(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,"StoneTile","BrickTile","WoodTile","MetalTile","GlassTile","BarsTile","BambooTile","RedBrickTile","DeleteTile");
var numTreasures = Math.round(Math.random() * 4) + 3;
var campaignName = "LandPrototypeAS2";
var curPropNum;
var curPropCost;
var sceneryBMD = new flash.display.BitmapData(rightLimit,downLimit,true,0);
sceneryClip.attachBitmap(sceneryBMD,1);
var propsBMD = new flash.display.BitmapData(rightLimit,downLimit,true,0);
propsClip.attachBitmap(propsBMD,1);
var sceneryBMD2 = new flash.display.BitmapData(rightLimit,downLimit,true,0);
sceneryClip2.attachBitmap(sceneryBMD2,1);
createEmptyMovieClip("cameraPanner",getNextHighestDepth());
var curProp;
var keyListener = new Object();
keyListener.onKeyDown = checkKeyPress;
Key.addListener(keyListener);
_root.loadSceneChars(0);
contrastClip._visible = false;
contrastClip2._visible = false;
