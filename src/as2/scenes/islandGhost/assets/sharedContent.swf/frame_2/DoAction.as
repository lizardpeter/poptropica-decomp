function turnToNight()
{
   if(scene.bgVector && scene.bgVector._totalframes > 1)
   {
      scene.bgVector.nextFrame();
      _root.makeBackground();
   }
   if(scene.bdVector && scene.bdVector._totalframes > 1)
   {
      scene.bdVector.nextFrame();
      _root.makeBackdrop();
   }
   if(scene.fgVector && scene.fgVector._totalframes > 1)
   {
      scene.fgVector.nextFrame();
      _root.makeForeground();
   }
}
function startHeatVision()
{
   _root.navBar._visible = false;
   scene._visible = false;
   scene.char.mouseFollow = false;
   scene.char.airControl = false;
   _root.createEmptyMovieClip("coldOverlay", _root.navDepth - depthShift);
   coldBMD = new flash.display.BitmapData(gameWidth, gameHeight, false, 0);
   _root.coldOverlay.attachBitmap(coldBMD, 1);
   _root.createEmptyMovieClip("heatOverlay", _root.navDepth - depthShift + 1);
   heatBMD = new flash.display.BitmapData(gameWidth, gameHeight, true, 0);
   _root.heatOverlay.attachBitmap(heatBMD, 1);
   coldColorTransform = new flash.geom.ColorTransform();
   coldColorTransform.redOffset = -255;
   coldColorTransform.greenOffset = -200;
   coldColorTransform.blueOffset = 0;
   coldTransform = new flash.geom.Transform(_root.coldOverlay);
   coldTransform.colorTransform = coldColorTransform;
   heatGlow = new flash.filters.GlowFilter(16777215, 1, 100, 100, 10, 1, true);
   innerHeatGlow = new flash.filters.GlowFilter(51710, 1, 20, 20, 3, 1, true);
   outerHeatGlow = new flash.filters.GlowFilter(51710, 1, 8, 8, 2, 1, true);
   heatBlur = new flash.filters.BlurFilter(16, 16, 2);
   scene.createEmptyMovieClip("panControl", scene.getNextHighestDepth());
   scene.panChar = scene.panControl;
   ghosts = new Array();
   visibles = new Array();
   for(var _loc3_ in scene)
   {
      curTarget = scene[_loc3_];
      if(curTarget.isGhost)
      {
         ghosts.push(curTarget);
         curTarget.savedFilters = curTarget.filters;
         curTarget.filters = [heatGlow, innerHeatGlow, outerHeatGlow];
         if(curTarget._visible)
         {
            curTarget.isVisible = true;
         }
      }
      else if(curTarget._visible)
      {
         visibles.push(curTarget);
      }
   }
   scene.panControl.wait = 0;
   scene.panControl._x = scene.char._x;
   scene.panControl._y = scene.char._y;
   scene.panControl.onEnterFrame = function()
   {
      this._x += (scene._xmouse - this._x) / 4;
      this._y += (scene._ymouse - this._y) / 4;
      drawHeatVision();
   };
   _root.coldOverlay.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   _root.coldOverlay.onPress = function()
   {
      stopHeatVision();
   };
}
function stopHeatVision()
{
   _root.navBar._visible = true;
   scene._visible = true;
   scene.panChar = scene.char;
   _root.coldOverlay.removeMovieClip();
   _root.heatOverlay.removeMovieClip();
   scene.panControl.removeMovieClip();
   for(i = 0; i < visibles.length; i++)
   {
      visibles[i]._visible = true;
   }
   for(i = 0; i < ghosts.length; i++)
   {
      if(ghosts[i].isVisible)
      {
         ghosts[i]._visible = true;
      }
      ghosts[i].filters = ghosts[i].savedFilters;
   }
   if(scene.stopHeatVisionFunction != undefined)
   {
      scene.stopHeatVisionFunction();
   }
}
function drawHeatVision()
{
   mat = new flash.geom.Matrix();
   mat.translate(camera._x, camera._y);
   coldBMD.draw(scene, mat);
   for(i = 0; i < visibles.length; i++)
   {
      visibles[i]._visible = false;
   }
   for(i = 0; i < ghosts.length; i++)
   {
      ghosts[i]._visible = true;
   }
   heatBMD.draw(scene, mat);
   heatBMD.applyFilter(heatBMD, heatBMD.rectangle, new flash.geom.Point(0, 0), heatBlur);
   heatBMD.fillRect(new flash.geom.Rectangle(0, 0, 1, gameHeight), 0);
   heatBMD.fillRect(new flash.geom.Rectangle(gameWidth - 1, 0, 1, gameHeight), 0);
   heatBMD.fillRect(new flash.geom.Rectangle(0, 0, gameWidth, 1), 0);
   heatBMD.fillRect(new flash.geom.Rectangle(0, gameHeight - 1, gameWidth, 1), 0);
   doBitmapScroll();
   for(i = 0; i < visibles.length; i++)
   {
      visibles[i]._visible = true;
   }
   for(i = 0; i < ghosts.length; i++)
   {
      ghosts[i]._visible = false;
   }
}
function doBitmapScroll()
{
   cameraDelX = camera._x - lastCameraX;
   cameraDelY = camera._y - lastCameraY;
   heatBMD.scroll(cameraDelX, cameraDelY);
   lastCameraX = camera._x;
   lastCameraY = camera._y;
}
function makeDark()
{
   createEmptyMovieClip("darkOverlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandGhost/assets/darkOverlay.swf", darkOverlay);
   _loc1_.onLoadInit = function()
   {
      darkOverlay._alpha = 75;
      darkOverlay.shape.nextFrame();
      darkOverlay.onEnterFrame = moveOverlay;
   };
}
function useTorch()
{
   if(darkOverlay || _root.desc == "LighthouseInterior")
   {
      char.avatar.itemFrame = "GhostTorch";
      char.avatar.loadPart("item", char.avatar.itemFrame);
      darkOverlay.holdingTorch = true;
   }
   else
   {
      _root.manualSay(char, "It's light enough to see\nwithout the torch.");
   }
}
function lightTorch()
{
   darkOverlay.shape.nextFrame();
   char.avatar.item.flame._visible = true;
}
function killTorch()
{
   darkOverlay.shape.prevFrame();
   char.avatar.item.flame._visible = false;
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > gameWidth)
   {
      this._x = gameWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > gameHeight)
   {
      this._y = gameHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
}
function makeFog()
{
   fogBlur = new flash.filters.BlurFilter(40, 20, 1);
   for(i = 1; i <= 2; i++)
   {
      fog = _root.createEmptyMovieClip("ghostFog" + i, _root.gameMenuDepth + 300 + i);
      fog.waveSize = 550;
      fog.numWaves = Math.ceil(gameWidth / fog.waveSize) + 1;
      for(j = 0; j < fog.numWaves; j++)
      {
         fogWave = fog.createEmptyMovieClip("fogWave" + j, j);
         fogWave.loadMovie("scenes/islandGhost/assets/fogWave.swf");
         fogWave._x = fog.waveSize * j;
         fogWave._y = 400 + (i - 1) * 40;
         fogWave._yscale = 100 - (i - 1) * 40;
      }
      if(scene.fogOffsetY)
      {
         fog.offsetY = scene.fogOffsetY;
      }
      else
      {
         fog.offsetY = 0;
      }
      fog.filters = [fogBlur];
      fog.cacheAsBitmap = true;
      fog.onEnterFrame = moveFog;
   }
   _root.ghostFog1.vx = -1;
   _root.ghostFog2.vx = -3;
}
function moveFog()
{
   if(this._name == "ghostFog1")
   {
      cameraDelX = camera._x - lastCameraX;
      cameraDelY = camera._y - lastCameraY;
   }
   this._x += this.vx + cameraDelX;
   if(this._x < -fog.waveSize - 50)
   {
      this._x += fog.waveSize;
   }
   else if(this._x > 0)
   {
      this._x -= fog.waveSize;
   }
   this._y = this.offsetY + (Math.min(scene.downLimit, scene.baseGround) - gameHeight + _root.camera._y);
   if(this._name == "ghostFog1")
   {
      lastCameraX = camera._x;
      lastCameraY = camera._y;
   }
}
function useDetector()
{
   ghosts = new Array();
   for(var _loc2_ in scene)
   {
      curTarget = scene[_loc2_];
      if(curTarget.isGhost)
      {
         ghosts.push(curTarget);
      }
   }
   emfDetector = _root.navBar.createEmptyMovieClip("emfDetector", _root.navBar.getNextHighestDepth());
   emfDetector._x = 5;
   emfDetector._y = 10;
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = new Object();
   _loc4_.addListener(_loc3_);
   _loc4_.loadClip("externalAssets/ghostMeter.swf", emfDetector);
   _loc3_.onLoadInit = function()
   {
      emfDetector.needle._rotation = -45;
      emfDetector.onEnterFrame = moveDetectorNeedle;
   };
}
function moveDetectorNeedle()
{
   minDistance = 100000;
   for(i = 0; i < ghosts.length; i++)
   {
      curGhost = ghosts[i];
      this.dx = char._x - curGhost._x;
      this.dy = char._y - curGhost._y;
      this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.d < minDistance)
      {
         minDistance = this.d;
      }
   }
   if(minDistance < 2000)
   {
      this.needle._rotation = 45 - 90 * (minDistance / 2000) + Math.random() * 2;
      this.blinker.gotoAndStop("on");
   }
   else
   {
      this.blinker.gotoAndStop("off");
   }
}
function showGadgetAlert(frameLabel)
{
   _root.createEmptyMovieClip("ghostGadgetAlert", _root.getNextHighestDepth());
   _root.gadgetAlertLoader = new MovieClipLoader();
   _root.gadgetAlertListener = new Object();
   _root.gadgetAlertLoader.addListener(_root.gadgetAlertListener);
   _root.gadgetAlertLoader.loadClip("scenes/islandGhost/assets/gadgetAlert.swf", _root.ghostGadgetAlert);
   _root.gadgetAlertListener.onLoadInit = function()
   {
      _root.ghostGadgetAlert.gotoAndStop(frameLabel);
      _root.ghostGadgetAlert.t = 0;
      _root.ghostGadgetAlert.onEnterFrame = blinkGadget;
      _root.ghostGadgetAlert.onRollOver = _root.useArrow;
      _root.savedInventoryOpen = _root.navBar.btnInventory.onRelease;
      _root.ghostGadgetAlert.onRelease = _root.navBar.btnInventory.onRelease = function()
      {
         _root.savedInventoryOpen();
         removeGadgetAlert();
      };
   };
}
function removeGadgetAlert()
{
   _root.navBar.btnInventory.onRelease = _root.savedInventoryOpen;
   _root.gadgetAlertLoader.unloadClip(_root.ghostGadgetAlert);
}
function blinkGadget()
{
   this.t += 0.5;
   this._alpha = 200 * Math.sin(this.t) + 100;
   if(this._alpha > 100)
   {
      this._alpha = 100;
   }
}
_parent.sharedContentLoaded();
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
depthShift = 30;
lastCameraX = camera._x;
lastCameraY = camera._y;
maxArmLength = 80;
if(_root.desc == "FoggyForest" || _root.desc == "GhostMain" || _root.desc == "GhostDwellings" || _root.desc == "GhostPrisonExterior" || _root.desc == "GraveLotA" || _root.desc == "GraveLotB" || _root.desc == "LighthouseExterior")
{
   makeFog();
}
