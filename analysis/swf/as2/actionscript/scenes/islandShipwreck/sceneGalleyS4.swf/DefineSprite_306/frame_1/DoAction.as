function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChef()
{
   char1.enterSave = char1.onEnterFrame;
   char1.sayFunction = resumeOomph;
   char1.iceFalling = false;
   char1.onEnterFrame = waitOomph;
   delete char1.onRollOver;
   char1.interaction = "none";
   char1.avatar.gotoAndStop(190);
   char1.avatar.head.mouth.gotoAndStop("angry");
   var _loc1_ = char1.avatar.head.eyes.pupils;
   _loc1_.enterSave = _loc1_.onEnterFrame;
   _loc1_.aimPt = char.coordinates;
   _loc1_.localPt = new flash.geom.Point(0,0);
   _loc1_.onEnterFrame = moveEyes;
}
function resumeOomph()
{
   this.avatar.head.mouth.gotoAndStop("angry");
   this.onEnterFrame = waitOomph;
}
function waitOomph()
{
   var _loc3_;
   if(this.iceFalling == true)
   {
      if(this._parent.currentHit != null || this._parent._y == this._parent.ground)
      {
         this.iceFalling = false;
         delete this.onEnterFrame;
         _loc3_ = Math.random();
         if(_loc3_ < 0.2)
         {
            _root.manualSay(this,"Ommph!");
         }
         else if(_loc3_ < 0.5)
         {
            _root.manualSay(this,"Hmmff!");
         }
         else if(_loc3_ < 0.7)
         {
            _root.manualSay(this,"Mrrmph!");
         }
         else
         {
            _root.manualSay(this,"Mmfph!");
         }
         this.avatar.head.mouth.gotoAndStop("angry");
      }
   }
   else if(this._parent.currentHit == null && this._parent._y != this._parent.ground)
   {
      this.iceFalling = true;
   }
}
function moveEyes()
{
   this.localPt.x = this.aimPt.x;
   this.localPt.y = this.aimPt.y;
   this.globalToLocal(this.localPt);
   rad1 = Math.atan((this.localPt.y - this.pupil1._y) / (this.localPt.x - this.pupil1._x));
   degrees1 = 180 * rad1 / 3.141592653589793;
   if(this.localPt.x - this.pupil1._x >= 0)
   {
      rad1 += 3.141592653589793;
      degrees1 += 180;
   }
   this.pupil1._rotation = degrees1;
   rad2 = Math.atan((this.localPt.y - this.pupil2._y) / (this.localPt.x - this.pupil2._x));
   degrees2 = 180 * rad2 / 3.141592653589793;
   if(this.localPt.x - this.pupil2._x >= 0)
   {
      degrees2 += 180;
   }
   this.pupil2._rotation = degrees2;
   if(this._parent._currentframe == 1 || this._parent._currentframe == 2)
   {
      this._parent.eyelids._y = this.pupil1._y - 10 * Math.sin(rad1) - 65;
      this._parent._parent.eyelashes._y = this.pupil1._y - 10 * Math.sin(rad1) - 32;
      if(Math.sin(rad1) > 0)
      {
         this._parent.eyelids._rotation = -4 * Math.sin(rad1);
      }
      else
      {
         this._parent.eyelids._rotation = 0;
      }
   }
   else
   {
      this._parent._parent.eyelashes._y = -32;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",16703704,6048834,"open",5,"SRflask",1,"SRflask","SRflask","mtTwain",1,"spatulla","SRflask",1);
   char1.avatar.nextFrame();
   char1.interaction = "none";
   loadSharedContent();
}
function init()
{
   loadReplay();
   initChef();
   sharedContent.makeWater(3498);
   freezerExit.desc = ["Freezer",816,368];
   freezerExit.labelText = "ENTER";
   freezerExit.angle = 360;
   hallwayExit.desc = ["HallwayS4",276,597];
   hallwayExit.labelText = "EXIT";
   hallwayExit.angle = 360;
}
function init2()
{
   if(char.avatar.checkEvent("shipwreck_wonFreezer") == true)
   {
      initStucks();
      initBoxes();
      iceBlock.ground = firstPlatform._y;
      this.onEnterFrame = doUpdate;
   }
   else
   {
      iceBlock._visible = box1Hit._visible = false;
      iceBlock.hit = box1Hit.hit = null;
      delete char1.onEnterFrame;
   }
}
function initStucks()
{
   stuck0.stuckHeight = 2;
   stuck1.stuckHeight = 3;
}
function initBoxes()
{
   boxes = [];
   var _loc3_ = 0;
   var _loc2_ = this["box" + _loc3_];
   while(_loc2_ != null)
   {
      _loc2_.autoPushFromWall = true;
      boxes[_loc3_] = _loc2_;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["box" + _loc3_];
   }
   box5.boxSize = box4.boxSize = box1.boxSize = 1;
   box0.boxSize = box2.boxSize = box3.boxSize = 2;
}
function doUpdate()
{
   if(iceBlock.currentHit.stuckHeight != null && iceBlock.currentHit.stuckHeight > 0)
   {
      startWait(50,doBlockStuck,true);
   }
   else if(iceBlock.currentHit == boxHit6)
   {
      startWait(50,doComplete,true);
   }
   var _loc1_;
   var _loc2_ = boxes.length - 1;
   while(_loc2_ >= 0)
   {
      _loc1_ = boxes[_loc2_];
      if(_loc1_.currentHit.stuckHeight > 0)
      {
         delete _loc1_.onEnterFrame;
         _loc1_.speed = _loc1_.groundClip.speed = 0;
         _loc1_._x = _loc1_.currentHit._x;
         _loc1_._y = _loc1_.currentHit._y;
         _loc1_.groundClip._x = _loc1_._x;
         _loc1_.groundClip._y = _loc1_._y - (_loc1_.hit._height + 2);
         _loc1_.groundClip._width = _loc1_.currentHit._width;
         _loc1_.groundClip.stuckHeight = _loc1_.currentHit.stuckHeight - _loc1_.boxSize;
         boxes.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ - 1;
   }
}
function doComplete()
{
   char.sayFunction = function()
   {
      _root.camera.scene.onEnterFrame = doThaw;
   };
   _root.manualSay(char,"I can use this oven\nto thaw you out.");
}
function doThaw()
{
   iceBlock.iceFront._alpha = iceBlock.iceBack._alpha -= 1;
   if(iceBlock.apple._y < 0)
   {
      if(Math.random() < 0.8)
      {
         iceBlock.apple._y += 1;
      }
   }
   if(iceBlock.orange._y < 0)
   {
      if(iceBlock.iceFront._alpha < 10)
      {
         iceBlock.orange._y += 1;
      }
   }
   if(iceBlock.lettuce._y < 0)
   {
      if(iceBlock.iceFront._alpha < 50)
      {
         iceBlock.lettuce._y += 1;
      }
   }
   if(iceBlock.iceFront._alpha <= 0)
   {
      thawDone();
      return undefined;
   }
   var _loc2_;
   var _loc4_;
   var _loc3_ = 0;
   while(_loc3_ < 1)
   {
      _loc4_ = this.getNextHighestDepth();
      _loc2_ = this.attachMovie("Drip","drip" + _loc4_,_loc4_);
      _loc2_._x = iceBlock._x + iceBlock._width * (Math.random() - 0.5);
      _loc2_._y = iceBlock._y - Math.random() * iceBlock._height;
      _loc2_.vy = 0;
      _loc2_.vx = -1 + 2 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 80;
      _loc2_.onEnterFrame = doDrip;
      _loc3_ = _loc3_ + 1;
   }
}
function thawDone()
{
   delete this.onEnterFrame;
   char1._rotation = 0;
   char1.avatar.gotoAndPlay("stand");
   char1.onEnterFrame = char1.enterSave;
   char1.sayFunction = function()
   {
      sharedContent.completeStage();
   };
   _root.manualSay(char1,"Thanks! Now let\'s get\nout of here.");
}
function doDrip()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += 1;
   this._xscale = this._yscale -= 4;
   if(this._xscale <= 4)
   {
      this.removeMovieClip();
   }
}
function doBlockStuck()
{
   char.sayFunction = doLose;
   _root.manualSay(char,"Oops. I think he\'s stuck.");
}
function startWait(time, cont, pauseGame)
{
   waitTime = time;
   continueFunc = cont;
   if(pauseGame == true)
   {
      _root.takeClick._visible = true;
      char.mouseFollow = false;
   }
   this.onEnterFrame = doWait;
}
function doWait()
{
   if(waitTime-- <= 0)
   {
      delete this.onEnterFrame;
      waitTime = 0;
      continueFunc();
   }
}
function doLose()
{
   _root.camera.scene.char.loadScene("GalleyS4");
}
function loadReplay()
{
   var _loc3_ = _root.createEmptyMovieClip("sos_galley_replay",_root.getNextHighestDepth());
   loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandShipwreck/assets/galleyReplay.swf",_loc3_);
}
function onLoadInit(mc)
{
   mc.btnReplay.onRelease = function()
   {
      _root.camera.scene.doLose();
   };
   mc.btnReplay.onRollOver = _root.useArrow;
}
baseGround = 3656;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Galley Stage 4";
roomNo = 581;
medalNum = 1024;
_root.makeBackground();
_root.makeForeground();
var char1 = iceBlock.npc;
var continueFunc;
var waitTime;
var loader;
var boxes;
_root.loadSceneChars(1);
