function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car",getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   panControl = new PanControl(this);
   _root.nextFrame();
}
function init()
{
   var _loc2_ = char.avatar.FunBrain_so;
   if(_loc2_.data.shrinkDishX != null)
   {
      catDish._x = _loc2_.data.shrinkDishX;
   }
   control = this.attachMovie("Controller","control",this.getNextHighestDepth());
   control._visible = false;
   control.init(this);
   topLeftExit.desc = ["KitchenShrunk01",2700,1180];
   topLeftExit.angle = 0;
   topLeftExit.scale = 100;
   topLeftExit.labelText = "GO LEFT";
   botLeftExit.desc = ["KitchenShrunk01",2700,1715];
   botLeftExit.angle = 0;
   botLeftExit.scale = 100;
   botLeftExit.labelText = "GO LEFT";
   oilSpill._visible = false;
   initGrape();
   setTeapot();
   if(_loc2_.data.shrinkMovedPot != true)
   {
      initRollingPin();
      startRollingPin();
   }
   else
   {
      teapot._x = teapot.wall._x = teapot.platform._x = teapot.targetX;
      rollingPin._x = 436;
      initRollingPin();
   }
   if(_loc2_.data.shrinkSpilledOil == true)
   {
      oilBottle.doSpill();
   }
   setItem(blankPaper,blankPaperNum);
   if(blankPaper._visible == true)
   {
      panControl.onPanEnd = endPaperPan;
      panControl.waitPan(blankPaper,50,blankPaper);
   }
}
function setItem(mc, item_id)
{
   if(char.avatar.checkItem(item_id) == true)
   {
      mc._visible = false;
      return undefined;
   }
   mc.funcName = "itemHit";
   mc.item = item_id;
   mc.id = "hit";
   if(mc.hit == null)
   {
      mc.hit = mc;
   }
   mc.onRollOver = _root.useArrow;
   mc.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
function initGrape()
{
   var _loc2_ = char.avatar.FunBrain_so;
   var _loc3_;
   if(_loc2_.data.shrinkHasGrape == true)
   {
      grape.doCarry();
      _loc2_.data.shrinkGrapeScene = "Kitchen02";
   }
   else
   {
      _loc3_ = _loc2_.data.shrinkGrapeScene;
      if(_loc3_ == "Kitchen01")
      {
         grape._visible = false;
         grape.doDisable();
      }
      else if(_loc3_ == "Kitchen02")
      {
         if(_loc2_.data.shrinkGrapeX != null)
         {
            grape.moveTo(_loc2_.data.shrinkGrapeX,_loc2_.data.shrinkGrapeY);
         }
      }
      else
      {
         tableHit.onEnterFrame = waitGrape;
         grape.disableClick();
         grape.onRollOver = _root.useArrow;
         grape.onPress = function()
         {
            char.clickClipTarget(grape);
         };
         grape.targetFunction = pickGrape;
      }
   }
}
function waitGrape()
{
   if(char.currentHit != this)
   {
      return undefined;
   }
   delete this.onEnterFrame;
   panControl.onPanArrive = dropGrape;
   panControl.waitPan(grape,50,this);
}
function dropGrape()
{
   grape.onEnterFrame = grape.doRoll;
}
function pickGrape()
{
   delete grape.onPress;
   delete grape.targetFunction;
   char.avatar.FunBrain_so.data.shrinkGrapeScene = "Kitchen02";
   char.action("plant");
   grape.enableClick();
   grape.doCarry();
   _root.manualSay(char,"This is one heavy grape!");
}
function init2()
{
   control.doEnable();
}
function endPaperPan()
{
   _root.manualSay(char,"That paper might have\nsome clues. If only I could\nreach it...");
}
function initRollingPin()
{
   rollingPin.wall = attachMovie("WallHit","rollingPinWall",getNextHighestDepth());
   rollingPin.wall._width = rollingPin.wall._height = rollingPin._width;
   rollingPin.wall._alpha = 0;
   rollingPin.platform = attachMovie("PlatformHit","rollingPinPlatform",getNextHighestDepth());
   rollingPin.platform._width = rollingPin._width - 20;
   rollingPin.platform._alpha = 0;
   rollingPin.wall._x = rollingPin._x;
   rollingPin.wall._y = rollingPin._y + 15;
   rollingPin.platform._x = rollingPin._x;
   rollingPin.platform._y = rollingPin._y - rollingPin._width / 2 + 10;
}
function startRollingPin()
{
   rollingPin.startX = rollingPin._x;
   rollingPin.startY = rollingPin._y;
   rollingPin.vx = 0;
   rollingPin.size = rollingPin._width;
   rollingPin.onEnterFrame = moveRollingPin;
}
function moveRollingPin()
{
   if(this.rolling)
   {
      this.vx += 0.5;
   }
   else if(char._x > this._x == (char.dir + 1) / 2 && char.currentWallHit == this.wall)
   {
      this.vx = (- char.dir) * 1;
   }
   else
   {
      this.vx += (this.startX - this._x) / 30;
      this.vx *= 0.9;
   }
   this._x += this.vx;
   if(this.rolling)
   {
      this._y += (this.startY + 12 - this._y) / 20;
   }
   else
   {
      this._y = this.startY - Math.abs(this._x - this.startX) / 3;
   }
   if(this._x < this.startX - 30)
   {
      this._x = this.startX - 30;
      this.vx = 0;
   }
   else if(!this.rolling && this._x > this.startX + 50)
   {
      this.rolling = true;
      char.mouseFollow = false;
   }
   else if(this._x > 436)
   {
      this._x = 436;
      this.vx = 0;
      delete this.onEnterFrame;
      teapot.vx = 20;
      teapot.nextFrame();
   }
   this._rotation += this.vx * 2;
   this.wall._x = this._x;
   this.wall._y = this._y + 15;
   this.platform.speed = this.vx;
   this.platform._x = this._x;
   this.platform._y = this._y - this.size / 2 + 10;
}
function setTeapot()
{
   teapot.targetX = 840;
   teapot.wall = teapotWall;
   teapot.platform = teapotPlatform;
   teapot.onEnterFrame = moveTeapot;
}
function moveTeapot()
{
   this.vx *= 0.94;
   this._x += this.vx;
   if(this._x > this.targetX)
   {
      char.avatar.FunBrain_so.data.shrinkMovedPot = true;
      this._x = TargetX;
      this.vx = 0;
   }
   this.wall._x = this._x;
   this.platform._x = this._x;
   if(this.hit.hitTest(char.coordinates.x,char.coordinates.y - 50,true))
   {
      char.airControl = false;
      char.vSpeed += -3;
      char.speed += 2;
   }
}
baseGround = 1712;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Kitchen Shrunk Right";
roomNo = 474;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
loadCar();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var panControl;
var control;
