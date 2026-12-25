function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function init()
{
   initDarkness();
   fallCount = 0;
   WindSource.Char = char;
   torchState = TORCH_UNLIT;
   charFalling = false;
   bottomExit.desc = ["LighthouseExterior", 1485, 1858];
   bottomExit.labelText = "EXIT";
   bottomExit.angle = 360;
   topExit.desc = ["LighthouseExterior", 1513, 723];
   topExit.labelText = "EXIT";
   topExit.angle = 360;
}
function init2()
{
   char1.phantom(40);
   if(char.avatar.checkEvent("ghost_placedThermometer") == true)
   {
      usedThermo = true;
      thermoHit._visible = false;
      thermoClip._visible = true;
   }
   else
   {
      usedThermo = false;
      thermoHit.onEnterFrame = checkThermo;
      thermoClip._visible = false;
   }
   if(char.avatar.checkItem(medalNum) == true)
   {
      char1._visible = false;
      delete char1.onEnterFrame;
   }
   else if(char.avatar.checkEvent("ghost_saidCheckLighthouse") == true)
   {
      if(char.avatar.checkEvent("ghost_shipWreckOpen") == true)
      {
         char1.talkyText = "Travel north past the rocks\nand see for yourself!";
         char1.isGhost = true;
      }
      else
      {
         initGhostTalk();
         startGhostTorch();
         char1.isGhost = true;
      }
      this.onEnterFrame = cryLoop;
   }
   else
   {
      char1._visible = false;
      delete char1.onEnterFrame;
      startWind();
      this.onEnterFrame = updateTorch;
   }
}
function initGhostTalk()
{
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete this.targetFunction;
   };
   char1.talkyText = "Oh, mortal, it is cruel indeed that\na short nap while living would\ncause my soul to have no rest\nin the afterlife.";
   char1.askFunction = startTalk;
   char1.sayFunction = function()
   {
      char.sayFunction = function()
      {
         char1.sayFunction = function()
         {
            char1.sayFunction = endTalk;
            _root.manualSay(char1, "The ship crashed upon jagged rocks.\nTravel north past the rocks\nand see for yourself!");
         };
         _root.manualSay(char1, "When the doomed ship departed for England,\ninstead of shining my light on the dangerous\nharbor, I slept on this cot.");
      };
      _root.manualSay(char, "What happened?");
   };
}
function startWind()
{
   windSource0.init();
   windSource1.init();
   windSource2.init();
}
function startGhostTorch() /*: 8 */
{
   ghostTorch = this.attachMovie("GhostTorch", "ghostTorch", this.getNextHighestDepth());
   ghostTorch._x = gTorch0._x;
   ghostTorch._y = gTorch0._y;
   ghostTorchLoc = {x: ghostTorch._x, y: ghostTorch._y};
   var _loc4_ = gTorch1._x - gTorch0._x;
   var _loc3_ = gTorch1._y - gTorch0._y;
   var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   ghostTorch.dx = _loc4_ / _loc5_;
   ghostTorch.dy = _loc3_ / _loc5_;
   darkOverlay.pushLight(ghostTorchLoc);
   this.savedPanMax = _root.panMax;
   _root.trc(_root.panMax);
   _root.panMax = 40;
   ghostTorch.t = 0;
   ghostTorch.onEnterFrame = waitPan;
   _root.takeClick._visible = true;
}
function waitPan()
{
   if(this.t++ > 20)
   {
      if(_root.camera.scene.panChar != this)
      {
         _root.camera.scene.panChar = this;
         this.t = 0;
      }
      else
      {
         this.t = 0;
         this.onEnterFrame = moveGhostTorch;
      }
   }
}
function moveGhostTorch()
{
   this._x += this.dx * 8;
   this._y += this.dy * 8 - 3 * Math.cos(this.t / 6);
   ghostTorchLoc.x = this._x;
   ghostTorchLoc.y = this._y;
   if(this.t++ > 120)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
      darkOverlay.removeLight(ghostTorchLoc);
      _root.camera.scene.panChar = char;
      _root.takeClick._visible = false;
      _root.panMax = savedPanMax;
   }
}
function useThermometer()
{
   _root.takeClick._visible = true;
   thermoClip.targetFunction = reachedThermometer;
   char.clickClipTarget(thermoClip);
}
function reachedThermometer()
{
   char.action("throw");
   delete thermoHit.onEnterFrame;
   thermoHit._visible = false;
   delete thermoClip.targetFunction;
   thermoClip._visible = true;
   usedThermo = true;
   char.avatar.completeEvent("ghost_placedThermometer");
   _root.takeClick._visible = false;
}
function checkThermo()
{
   if(char.hitTest(thermoHit))
   {
      char.sayFunction = function()
      {
         _root.manualSay(char, "I wonder if one of these gadgets\ncan tell me if the temperature\nchanges.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
         };
      };
      sharedContent.showGadgetAlert("thermometer");
      _root.manualSay(char, "I've heard that it gets really\ncold when ghosts are around,\nbut it feels pretty warm\nin here.");
      _root.takeClick._visible = true;
      delete this.onEnterFrame;
   }
}
function promptThermometer()
{
   _root.manualSay(char, "I should probably place\nthe thermometer before\nI leave.");
}
function updateTorch()
{
   if(char.avatar.itemFrame != "GhostTorch")
   {
      if(torchState != TORCH_UNLIT)
      {
         torchState = TORCH_UNLIT;
         darkOverlay.popLight();
      }
      return;
   }
   var _loc1_ = char.avatar.item.flame;
   if(torchState == TORCH_LIT)
   {
      if(_loc1_._xscale < 100)
      {
         _loc1_._xscale = _loc1_._yscale += 10;
      }
   }
   else if(torchState == TORCH_FADING)
   {
      _loc1_._xscale = _loc1_._yscale -= 10;
      if(_loc1_._xscale <= 0)
      {
         _loc1_._xscale = _loc1_._yscale = 0;
         _loc1_._visible = false;
         torchState = TORCH_UNLIT;
         darkOverlay.popLight();
      }
   }
   else if(char.avatar.item.hitTest(bigTorch) == true)
   {
      torchState = TORCH_LIT;
      _loc1_._visible = true;
      darkOverlay.pushLight(torchLoc);
   }
   torchLoc.x = char._x;
   torchLoc.y = char._y - 80;
}
function blowChar(mc)
{
   if(charFalling == true || char._y == baseGround || char.ducking == true && torchState == TORCH_LIT)
   {
      return;
   }
   char.speed += mc.vx;
   char.airControl = false;
   char.falling = true;
   useTargetControl = true;
   char.clickTarget(char._x, baseGround);
   _root.takeClick._visible = true;
   if(torchState == TORCH_LIT)
   {
      torchState = TORCH_FADING;
   }
   charFalling = true;
   this.onEnterFrame = waitLand;
}
function waitLand()
{
   char.targetX = char._x;
   updateTorch();
   if(char._y >= baseGround)
   {
      charFalling = false;
      useTargetControl = false;
      _root.takeClick._visible = false;
      if(char.avatar.itemFrame != "GhostTorch")
      {
         _root.manualSay(char, "I'll never make it up without more light.");
      }
      else if(fallCount++ % 4 == 0)
      {
         _root.manualSay(char, "I should probably duck when\nthat wind starts up.");
      }
      this.onEnterFrame = updateTorch;
   }
}
function startTalk()
{
   _root.takeClick._visible = true;
   _root.camera.scene.onEnterFrame = _root.camera.scene.updateTorch;
   delete this.askFunction;
}
function endTalk()
{
   _root.takeClick._visible = false;
   char.avatar.completeEvent("ghost_shipWreckOpen");
   delete char.sayFunction;
   delete char1.sayFunction;
   char1.talkyText = "Travel north past the rocks\nand see for yourself!";
}
function cryLoop()
{
   if(char1.charState == null || char1.charState == "stand")
   {
      char1.action("cry");
   }
   updateTorch();
}
function initDarkness() /*: 5 */
{
   darkOverlay = this.attachMovie("DarkOverlay", "lhDarkOverlay", 100356);
   darkOverlay.init(_root.camera, 3657433088.0);
   darkOverlay.pushLight({x: 1450, y: 3224});
   darkOverlay.pushLight({x: 1164, y: 1406}, 2);
   torchLoc = {};
   torchLoc.x = char._x;
   torchLoc.y = char._y - 80;
   torchState = TORCH_UNLIT;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 5257770, "casual", "rat", "shadow2", "Glighthouse", "Sears6", "Glighthouse", "policeman", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   _root.nextFrame();
}
baseGround = 3377;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Lighthouse Interior";
roomNo = 555;
var TORCH_LIT = 2;
var TORCH_FADING = 1;
var TORCH_UNLIT = 0;
var torchState;
var fallCount;
var usedThermo;
var darkOverlay;
var torchLoc;
var ghostTorch;
var ghostTorchLoc;
var charFalling;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
_root.loadSceneChars(1);
