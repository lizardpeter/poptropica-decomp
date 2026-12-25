function setRocking()
{
   _root.convertToBitmap(scene.exterior.vectorArt,true);
   setWaves();
   rockTime = 0;
   rockSpeed = 0.03;
   baseRockingAmount = 15;
   scene.onEnterFrame = doRocking;
}
function doRocking()
{
   rockTime += rockSpeed;
   scene.exterior._rotation = baseRockingAmount * Math.sin(rockTime);
   scene.exterior._x = - _root.camera._x + 320;
   scene.exterior._y = - _root.camera._y + 240;
   i = 0;
   var _loc2_;
   var _loc0_;
   for(; i < rockingObjects.length; i++)
   {
      _loc2_ = rockingObjects[i];
      switch(_loc2_.rockingType)
      {
         case "slide":
            _loc2_._x = _loc2_.bx + _loc2_.rockingAmount * Math.cos(rockTime - 0.5);
            _loc2_._y = _loc2_.by + (_loc2_._x - _loc2_.bx) * Math.tan(3.141592653589793 * _loc2_._rotation / 180);
            _loc2_.platform._x = _loc2_._x;
            _loc2_.platform._y = _loc2_._y;
            var _temp_1 = _loc2_.platform;
            _loc2_.speed = _loc0_ = -0.03 * _loc2_.rockingAmount * Math.sin(rockTime - 0.5);
            _temp_1.speed = _loc0_;
            _loc2_.wall._x = _loc2_._x;
            _loc2_.wall._y = _loc2_._y + _loc2_.wall._height / 2 + 5;
            if(char.currentWallHit == _loc2_.wall && char._x > _loc2_.wall._x == _loc2_.platform.speed > 0)
            {
               char._x += _loc2_.platform.speed;
            }
            continue;
         case "tilt":
            _loc2_._rotation = baseRockingAmount * Math.sin(rockTime - 0.5);
            _loc2_.radians = 3.141592653589793 * (_loc2_._rotation + 90) / 180;
            _loc2_.platform._x = _loc2_._x + _loc2_.rockingAmount * Math.cos(_loc2_.radians);
            _loc2_.platform._y = _loc2_._y + _loc2_.rockingAmount * Math.sin(_loc2_.radians);
            _loc2_.platform._rotation = _loc2_._rotation;
            _loc2_.platform.speed = -0.008 * _loc2_.rockingAmount * Math.cos(rockTime - 0.5);
            continue;
         case "chair":
            _loc2_._rotation = (- baseRockingAmount) * Math.sin(rockTime - 0.5);
            _loc2_._y = _loc2_.by - Math.abs(_loc2_._rotation * 0.5);
            continue;
         case "door":
            _loc2_._xscale = _loc2_.rockingAmount * 100 * Math.sin(rockTime - 0.5);
            if(_loc2_.frontArt._visible && _loc2_._xscale < 0)
            {
               _loc2_.frontArt._visible = false;
               _loc2_.backArt._visible = true;
               break;
            }
            if(_loc2_.backArt._visible && _loc2_._xscale >= 0)
            {
               _loc2_.frontArt._visible = true;
               _loc2_.backArt._visible = false;
            }
            break;
         case "hatch":
            break;
         default:
            continue;
      }
      _loc2_._rotation = (- _loc2_.rockingAmount) * Math.sin(rockTime - 0.5);
   }
}
function addRockingObject(clip, rockingType, rockingAmount, platformWidth)
{
   if(rockingObjects == undefined)
   {
      rockingObjects = new Array();
   }
   rockingObjects.push(clip);
   clip.rockingType = rockingType;
   clip.rockingAmount = rockingAmount;
   clip.bx = clip._x;
   clip.by = clip._y;
   if(platformWidth != undefined)
   {
      clip.platform = scene.attachMovie("PlatformHit",clip._name + "Platform",scene.getNextHighestDepth());
      clip.platform.funcName = "platformMovingHit";
      clip.platform._width = platformWidth;
      clip.platform._alpha = 0;
   }
   if(rockingType == "slide")
   {
      clip.wall = scene.attachMovie("WallHit",clip._name + "Wall",scene.getNextHighestDepth());
      clip.wall._width = platformWidth + 20;
      clip.wall._height = clip.vectorArt._height;
      clip.wall._alpha = 0;
   }
}
function setWaves()
{
   scene.exterior.createEmptyMovieClip("waves",10);
   curWaveX = 0;
   while(curWaveX < scene.exterior.vectorArt._width)
   {
      wave = scene.exterior.waves.attachMovie("Wave","wave" + scene.exterior.waves.getNextHighestDepth(),scene.exterior.waves.getNextHighestDepth());
      wave._x = curWaveX;
      wave._y = 0;
      curWaveX += wave._width;
   }
   waveWidth = wave._width;
   _root.convertToBitmap(scene.exterior.waves,true);
   scene.exterior.waves._x = (- scene.exterior.vectorArt._width) / 2;
   scene.exterior.waves.onEnterFrame = function()
   {
      this._x += -5;
      if(this._x < (- scene.exterior.vectorArt._width) / 2 - waveWidth)
      {
         this._x += waveWidth;
      }
   };
}
function setPirate(clip)
{
   clip.onEnterFrame = checkPirate;
}
function checkPirate()
{
   if(!caughtByPirates && this.hit.hitTest(char.avatar.hit))
   {
      alertPirate(this);
   }
}
function alertPirate(clip)
{
   _root.takeClick._visible = true;
   char.speed = 0;
   char.mouseFollow = char.airControl = false;
   caughtByPirates = true;
   scene.panChar = clip._parent;
   clip.play();
   clip.wait = 0;
   clip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 30)
      {
         delete this.onEnterFrame;
         _root.popup("Villain/loseScreen.swf");
         scene.loseText = "Oh no, you were caught! Be careful not to disturb the sleeping pirates.";
      }
   };
}
function loadWakeUpButton()
{
   _root.createEmptyMovieClip("wakeUpButton",_root.navDepth - 19);
   _root.wakeUpButton.loadMovie("scenes/islandVillain/assets/wakeUpButton.swf");
}
function startWakeEffect(sceneName, sceneX, sceneY)
{
   if(sceneName == undefined)
   {
      if(char.avatar.checkItem(scene.medallionNum))
      {
         sceneName = "PrisonLabDamaged";
      }
      else
      {
         sceneName = "PrisonLab";
      }
   }
   if(sceneX == undefined)
   {
      sceneX = 1300;
   }
   if(sceneY == undefined)
   {
      sceneY = 900;
   }
   _root.takeClick._visible = true;
   _root.pauseGame();
   wakeEffect = _root.createEmptyMovieClip("wakeEffect",_root.navDepth - 20);
   wakeEffect.sceneName = sceneName;
   wakeEffect.sceneX = sceneX;
   wakeEffect.sceneY = sceneY;
   if(_root.desc == "DrHareTop" || _root.desc == "DrHareMiddle" || _root.desc == "DrHareBottom" || _root.desc == "ZeusDay2_1" || _root.desc == "ZeusDay2_2" || _root.desc == "ZeusDay2_3")
   {
      wakeEffect.onEnterFrame = doFadeWakeEffect;
      return undefined;
   }
   _root.cameraPaused._visible = false;
   wakeEffect.tiles = new Array();
   numColumns = 16;
   numRows = 12;
   tileWidth = gameWidth / numColumns;
   tileHeight = gameHeight / numRows;
   i = 0;
   while(i < numColumns * numRows)
   {
      curColumn = i % numColumns;
      curRow = Math.floor(i / numColumns);
      bm = new flash.display.BitmapData(tileWidth,tileHeight,false,0);
      mat = new flash.geom.Matrix();
      mat.translate(camera._x - tileWidth * curColumn,camera._y - tileHeight * curRow);
      mc = wakeEffect.createEmptyMovieClip("tile" + i,i);
      mc.attachBitmap(bm,1);
      bm.draw(scene,mat);
      mc._x = mc.bx = tileWidth * curColumn;
      mc._y = mc.by = tileHeight * curRow;
      mc.t = curRow / 4 + curColumn / 8;
      mg.mag = 0;
      wakeEffect.tiles.push(mc);
      i++;
   }
   scene._visible = false;
   wakeEffect.mag = 0;
   wakeEffect.tileScale = 200;
   wakeEffect.onEnterFrame = doWakeEffect;
}
function doWakeEffect()
{
   i = 0;
   while(i < this.tiles.length)
   {
      tile = this.tiles[i];
      tile.t += 0.5;
      tile._x = tile.bx + this.mag * Math.cos(tile.t);
      tile._y = tile.by + this.mag * Math.sin(tile.t);
      tile._xscale = tile._yscale = Math.min(this.tileScale,100);
      tile._rotation = -0.5 * (tile._x - tile.bx);
      i++;
   }
   this.mag += 0.2;
   this.tileScale -= 1.5;
   if(this.tileScale <= 0)
   {
      delete this.onEnterFrame;
      char.loadScene(this.sceneName,this.sceneX,this.sceneY,_root.island);
   }
}
function doFadeWakeEffect()
{
   _root.cameraPaused._alpha -= 2;
   if(_root.cameraPaused._alpha <= 0)
   {
      delete this.onEnterFrame;
      char.loadScene(this.sceneName,this.sceneX,this.sceneY,_root.island);
   }
}
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
if(_root.desc == "BinaryBard1" || _root.desc == "BinaryBard2" || _root.desc == "BinaryBard3" || _root.desc == "BlackWidow" || _root.desc == "CaptainCrawfish" || _root.desc == "CrawfishBottle" || _root.desc == "DrHareBottom" || _root.desc == "DrHareMiddle" || _root.desc == "DrHareTop" || _root.desc == "Monet" || _root.desc == "Picasso" || _root.desc == "VanGogh" || _root.desc == "ZeusDay2_1" || _root.desc == "ZeusDay2_2" || _root.desc == "ZeusDay2_3")
{
   loadWakeUpButton();
   char.avatar.FunBrain_so.data.lastDreamScene = _root.desc;
}
