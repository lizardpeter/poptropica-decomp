function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function init()
{
   if(char.avatar.checkEvent("woodland_chatQueen") == true)
   {
      char1._visible = char2._visible = char3._visible = char4._visible = char5._visible = false;
      delete char1.onEnterFrame;
      delete char2.onEnterFrame;
      delete char3.onEnterFrame;
      delete char4.onEnterFrame;
      delete char5.onEnterFrame;
   }
   else
   {
      char2.interaction = "phrase";
      char2.talkyText = "We've had to stop work because of\nthose strange woodland creatures!\nThey're terrifying!";
      char3.interaction = "phrase";
      char3.talkyText = "The boss asked me to go investigate\nthe woods. I told him no way!";
      char4.interaction = "phrase";
      char4.talkyText = "I heard there are giant trolls\nin those woods!";
      char5.interaction = "phrase";
      char5.talkyText = "Good luck. Be careful in there.";
      if(!char.avatar.checkEvent("woodland_talkedToDeveloper") && char._x < char1._x)
      {
         setForceTalk();
         char1.interaction = "phrase";
         char1.talkyText = "Creatures from the forest have\nforced me to stop development\non my new construction project.";
         char1.sayFunction = function()
         {
            char1.talkyText = "Please, journey into the woods\nand stop the threat!";
            _root.manualSay(char1, char1.talkyText);
            char1.sayFunction = function()
            {
               delete char1.sayFunction;
               char.avatar.completeEvent("woodland_talkedToDeveloper");
               _root.popup("Woodland/intro.swf");
               _root.takeClick._visible = false;
            };
         };
      }
      else
      {
         char1.interaction = "phrase";
         char1.talkyText = "Please, journey into the woods\nand stop the threat!";
      }
   }
   initBeams();
   if(!char.avatar.checkItem(medalNum))
   {
      hole._visible = holeExit._visible = false;
   }
}
function init2()
{
   leftExit.desc = ["AdGroundH21", 730, 466];
   leftExit.angle = 0;
   leftExit.scale = 100;
   leftExit.labelText = "GO LEFT";
   leftExit.leftExit = ["WoodlandMain", 3190, 1690];
   leftExit.rightExit = ["Construction", 40, 2068];
   rightExit.desc = ["AdGroundH35", 40, 600];
   rightExit.labelText = "GO RIGHT";
   rightExit.scale = -100;
   rightExit.angle = 0;
   rightExit.leftExit = ["Construction", 5000, 2048];
   rightExit.rightExit = ["DryadHollow", 94, 776];
   holeExit.desc = ["Tunnel", 30, 384];
   holeExit.labelText = "GO DOWN";
   holeExit.scale = 100;
   holeExit.angle = -90;
   lastHit = null;
   beamRope.init(beam1, beamLever);
   toilet.init(flusher);
   tractor.init(tractorLever);
   this.onEnterFrame = doUpdate;
}
function setForceTalk()
{
   createEmptyMovieClip("char1Checker", getNextHighestDepth());
   char1Checker.onEnterFrame = function()
   {
      if(char._x > char1._x)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char1.onPress();
      }
   };
   char1.targetFunction = function()
   {
      delete this.targetFunction;
      delete char1Checker.onEnterFrame;
      _root.takeClick._visible = true;
   };
}
function doUpdate()
{
   var _loc2_ = char.currentHit;
   _loc2_._visible = true;
   _loc2_._alpha = 100;
   _loc2_._swapDepths(this.getNextHighestDepth());
   if(_loc2_ != lastHit)
   {
      if(_loc2_ == beamHit0)
      {
         beam0.enable();
      }
      else if(_loc2_ == beamHit1)
      {
         beam1.enable();
      }
      lastHit = _loc2_;
   }
}
function initBeams()
{
   var _loc2_ = new flash.display.BitmapData(beam0._width, beam0._height, true, 0);
   var _loc4_ = new flash.geom.Matrix(1, 0, 0, 1, Math.ceil(beam0._width / 2), Math.ceil(beam0._height / 2));
   _loc2_.draw(beam0, _loc4_);
   var _loc3_ = this.attachMovie("Beam", "new_beam0", this.getNextHighestDepth());
   _loc3_.init(beam0, beamHit0, _loc2_);
   _loc3_ = this.attachMovie("Beam", "new_beam1", this.getNextHighestDepth());
   _loc3_.init(beam1, beamHit1, _loc2_);
}
function flushChar()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.airControl = false;
   var _loc3_ = this.createEmptyMovieClip("myFade", this.getNextHighestDepth());
   _loc3_._x = -_root.camera._x - 128;
   _loc3_._y = -_root.camera._y - 64;
   _loc3_.beginFill(0, 100);
   _loc3_.moveTo(0, 0);
   _loc3_.lineTo(800, 0);
   _loc3_.lineTo(800, 600);
   _loc3_.lineTo(0, 600);
   _loc3_.lineTo(0, 0);
   _loc3_.endFill();
   _loc3_._alpha = 0;
   _loc3_.onEnterFrame = fadeOut;
}
function fadeOut()
{
   this._alpha += 4;
   this._x = -_root.camera._x - 128;
   this._y = -_root.camera._y - 64;
   if(this._alpha >= 100)
   {
      char.targetHor = char.targetVer = false;
      char.targetX = char._x = 116;
      char.targetY = char.ground = char._y = baseGround - 1;
      char.currentHit = null;
      _root.camera._x = 0;
      _root.camera._y = 640 - downLimit;
      this._x = -_root.camera._x - 128;
      this._y = -_root.camera._y - 64;
      this.onEnterFrame = fadeIn;
   }
}
function fadeIn()
{
   this._alpha -= 4;
   this._x = -_root.camera._x - 128;
   this._y = -_root.camera._y - 64;
   if(this._alpha <= 0)
   {
      _root.takeClick._visible = false;
      delete this.onEnterFrame;
      this.removeMovieClip;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 15764267, "squint", "astroKing", "goat1", "SS", "TT_dev", "SS", "SS", 1, "TT_dev", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, "norm", 16506822, 4470824, "open", "prisoner4", "shadow2", 1, "tt_goon", 1, "conWorker1", 1, "shovel", "WLconstr", "conWorker1");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, "norm", 13806194, 7489066, "open", "prisoner3", "wwSlouch01", 1, "tt_goon", 1, "conWorker1", 1, "wrench", "WLconstr", "conWorker1");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, "norm", 8084542, 0, "open", "shark", "wwGSEvil", 1, "tt_goon", 1, "conWorker1", 1, "pick", "WLconstr", "conWorker1");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, "norm", 16639670, 4470824, "open", 17, "PuertoRicoFarmer2", 1, "tt_goon", 1, "conWorker1", 1, "pipeWrench", "WLconstr", "conWorker1");
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2048;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Construction";
roomNo = 621;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(5);
var lastHit;
