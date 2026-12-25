function init()
{
   initFloor();
   if(_root.camera.scene.char.avatar.checkEvent("boardwalk_startedDay2") == true)
   {
      day2 = true;
      removeRowley();
   }
   else if(_root.camera.scene.char.avatar.checkItem(_root.camera.scene.rabbitFootNum) == true)
   {
      removeRowley();
      dialog._visible = false;
   }
   else
   {
      this.rowleyHits = 0;
   }
   initCars();
   initAI();
   numTokens = 0;
   tokens = [];
   if(dialog._visible == true)
   {
      doDialog();
   }
   else
   {
      doStart();
   }
}
function clickStart()
{
   this._parent._parent.doStart();
}
function doDialog()
{
   _root.pointer.gotoAndStop("pointer");
   timeClip._visible = false;
   dialog.swapDepths(10000);
   dialog.btnStart.onRelease = clickStart;
   if(day2 == true)
   {
      dialog.fld.text = "Hit other cars to make them drop tokens. Collect as many tokens as you can before time runs out.";
   }
   else
   {
      dialog.fld.text = "Hit Rowley\'s red car to make him drop the rabbit\'s foot. Pick up the rabbit\'s foot before the time runs out.";
   }
}
function removeRowley()
{
   var _loc2_ = this.attachMovie("NpcCar","npc3",this.getNextHighestDepth());
   _loc2_._x = rowley._x;
   _loc2_._y = rowley._y;
   _loc2_.swapDepths(rowley);
   rowley._name = "temp";
   rowley.removeMovieClip();
}
function initCars()
{
   cars = [];
   pCar.swapDepths(2001);
   cars.push(pCar);
   pCar.init(FLOOR_W / 2,FLOOR_H / 2);
   if(rowley != null)
   {
      rowley.init(rowley._x,rowley._y);
      rowley.swapDepths(2000);
      cars.push(rowley);
   }
   var _loc3_ = 0;
   var _loc2_ = this["npc" + _loc3_];
   while(_loc2_ != null)
   {
      _loc2_.swapDepths(1000 + _loc3_);
      _loc2_.init(_loc2_._x,_loc2_._y);
      cars.push(_loc2_);
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["npc" + _loc3_];
   }
   if(rowley != null && cars.length > 2 && Math.random() > 0.25)
   {
      _loc2_ = cars[2 + Math.floor(Math.random() * (cars.length - 2))];
      _loc2_.setPos(rowley._x,rowley._y);
      rowley.setPos(_loc2_._y,_loc2_._y);
      _loc2_._x = _loc2_.x;
      _loc2_._y = _loc2_.y;
      rowley._x = rowley.x;
      rowley._y = rowley.y;
   }
   moveFloor();
   _loc3_ = cars.length - 1;
   while(_loc3_ > 0)
   {
      _loc2_ = cars[_loc3_];
      _loc2_._x = floor._x + _loc2_.x;
      _loc2_._y = floor._y + _loc2_.y;
      _loc3_ = _loc3_ - 1;
   }
}
function initAI()
{
   BumperAI.Base = this;
   BumperAI.Cars = cars;
   ais = [];
   var _loc3_;
   if(rowley != null)
   {
      _loc3_ = new BumperAI(rowley);
      _loc3_.curState = BumperAI.FLEE;
      _loc3_.randomize = false;
      _loc3_.goalCar = pCar;
      ais.push(_loc3_);
   }
   else
   {
      _loc3_ = new BumperAI(cars[1]);
      _loc3_.randState();
      ais.push(_loc3_);
   }
   var _loc2_ = cars.length - 1;
   while(_loc2_ > 1)
   {
      _loc3_ = new BumperAI(cars[_loc2_]);
      _loc3_.randState();
      ais.push(_loc3_);
      _loc2_ = _loc2_ - 1;
   }
}
function doStart()
{
   _root.pointer.gotoAndStop("target");
   timeClip.timer = 3100;
   var _loc3_ = timeClip.timer / 31;
   timeClip.fld.text = Math.floor(_loc3_ / 60) + ":" + _loc3_ % 60;
   timeClip.onEnterFrame = doTimer;
   timeClip.swapDepths(10000);
   timeClip._visible = true;
   dialog._visible = false;
   pCar._x = 320;
   pCar._y = 240;
   pThrust = false;
   this.onMouseUp = doMouseUp;
   this.onMouseDown = doMouseDown;
   this.onEnterFrame = doUpdate;
}
function doUpdate()
{
   var _loc1_;
   getInput();
   if(pThrust == true)
   {
      pCar.thrust();
   }
   _loc1_ = ais.length - 1;
   while(_loc1_ >= 0)
   {
      ais[_loc1_].act();
      _loc1_ = _loc1_ - 1;
   }
   pCar.doUpdate();
   doBounds(pCar);
   moveFloor();
   _loc1_ = cars.length - 1;
   while(_loc1_ > 0)
   {
      car = cars[_loc1_];
      car.doUpdate();
      doBounds(car);
      car._x = floor._x + car.x;
      car._y = floor._y + car.y;
      _loc1_ = _loc1_ - 1;
   }
   var _loc2_;
   _loc1_ = cars.length - 1;
   var _loc4_;
   var _loc3_;
   var _loc5_;
   while(_loc1_ >= 1)
   {
      car = cars[_loc1_];
      _loc4_ = _loc1_ - 1;
      while(_loc4_ >= 0)
      {
         _loc2_ = car.testHit(cars[_loc4_]);
         if(_loc4_ == 0 && _loc2_ != null)
         {
            _loc3_ = pCar.rect;
            _loc5_ = _loc2_.nx * (_loc3_.x1 - _loc3_.x0) + _loc2_.ny * (_loc3_.y1 - _loc3_.y0);
            if(_loc5_ > 0)
            {
               if(day2 == true)
               {
                  if(_loc2_.vdot < -10)
                  {
                     makeToken(car,2);
                  }
               }
               else if(car == rowley && numTokens == 0)
               {
                  showTalk();
                  if(_loc2_.vdot < -10 && ++rowleyHits == 3)
                  {
                     makeToken(car,1);
                  }
               }
            }
         }
         _loc4_ = _loc4_ - 1;
      }
      _loc1_ = _loc1_ - 1;
   }
   _loc1_ = tokens.length - 1;
   while(_loc1_ >= 0)
   {
      car = tokens[_loc1_];
      if(pCar.hitTest(car) == true)
      {
         hitToken(car,_loc1_);
      }
      _loc1_ = _loc1_ - 1;
   }
}
function doTimer()
{
   this.timer--;
   var _loc3_ = Math.floor(this.timer / 31);
   if(_loc3_ % 60 < 10)
   {
      this.fld.text = Math.floor(_loc3_ / 60) + ":0" + _loc3_ % 60;
   }
   else
   {
      this.fld.text = Math.floor(_loc3_ / 60) + ":" + _loc3_ % 60;
   }
   if(this.timer <= 0)
   {
      delete this.onEnterFrame;
      _root.manualSay(_root.camera.scene.char,"Time is up.");
      _root.closePopup();
   }
}
function hitToken(mc, i)
{
   tokens[i] = tokens[tokens.length - 1];
   tokens.length -= 1;
   mc.removeMovieClip();
   var _loc4_;
   var _loc3_;
   if(day2 == true)
   {
      _root.camera.scene.sharedContent.addToken();
   }
   else
   {
      _root.pickedItem = _root.camera.scene.rabbitFootNum;
      if(_root.pickedItem == undefined || _root.pickedItem == null)
      {
         trace("error: rabbitfoot undefined.");
         timeClip.endTimer = 0;
         return undefined;
      }
      _root.camera.scene.gotRabbitFoot();
      _loc4_ = this.createEmptyMovieClip("tempGetCard",this.getNextHighestDepth());
      _root.camera.scene.char.avatar.getItem(_root.pickedItem);
      timeClip.onLoadInit = cardLoaded;
      _loc3_ = new MovieClipLoader();
      _loc3_.addListener(timeClip);
      _loc3_.loadClip("./popups/getcard.swf",_loc4_);
      timeClip.ldr = _loc3_;
      delete timeClip.onEnterFrame;
   }
}
function cardLoaded(mc)
{
   this.ldr.removeListener(this);
   delete this.ldr;
   this.clip = mc;
   this.onEnterFrame = waitEnd;
}
function waitEnd()
{
   if(this.clip._currentframe == this.clip._totalframes)
   {
      delete this.onEnterFrame;
      _root.closePopup();
   }
}
function makeToken(car, type)
{
   var _loc1_ = foreground.attachMovie("Token","t" + numTokens,foreground.getNextHighestDepth());
   _loc1_.gotoAndStop(type);
   _loc1_.typeFrame = type;
   _loc1_._x = car.x;
   _loc1_._y = car.y;
   _loc1_._z = 0;
   if(type == 2)
   {
      _loc1_.spinning = true;
   }
   _loc1_.vx = 4 + 4 * Math.random();
   if(Math.random() < 0.5)
   {
      _loc1_.vx = - _loc1_.vx;
   }
   _loc1_.vy = 4 + 4 * Math.random();
   if(Math.random() < 0.5)
   {
      _loc1_.vy = - _loc1_.vy;
   }
   _loc1_.vz = -25;
   _loc1_.onEnterFrame = moveToken;
}
function moveToken()
{
   this.vz += 1.5;
   this._x += this.vx;
   this._y += this.vy;
   this._z += this.vz;
   if(this._x - 16 < LEFT_WALL)
   {
      this._x = LEFT_WALL + 16;
      this.vx *= -1;
   }
   else if(this._x + 16 > RIGHT_WALL)
   {
      this._x = RIGHT_WALL - 16;
      this.vx *= -1;
   }
   if(this._y - 16 < TOP_WALL)
   {
      this._y = TOP_WALL + 16;
      this.vy *= -1;
   }
   else if(this._y + 16 > BOTTOM_WALL)
   {
      this._y = BOTTOM_WALL - 16;
      this.vy *= -1;
   }
   this._xscale = this._yscale = 100 - this._z;
   this._rotation += 5;
   var _loc2_;
   if(this._z > 0)
   {
      delete this.onEnterFrame;
      _loc2_ = floor.attachMovie("Token","t" + numTokens,++numTokens + 2);
      _loc2_._x = this._x;
      _loc2_._y = this._y;
      _loc2_._rotation = this._rotation;
      _loc2_.gotoAndStop(this.typeFrame);
      tokens.push(_loc2_);
      this.removeMovieClip();
   }
}
function doBounds(car)
{
   var _loc1_ = car.rect;
   if(car.vx < 0 && car.x - LEFT_WALL < BumperCar.RADIUS)
   {
      if(_loc1_.x0 <= LEFT_WALL)
      {
         car.hitWallX(LEFT_WALL - _loc1_.x0);
      }
      else if(_loc1_.x1 <= LEFT_WALL)
      {
         car.hitWallX(LEFT_WALL - _loc1_.x1);
      }
      else if(_loc1_.x2 <= LEFT_WALL)
      {
         car.hitWallX(LEFT_WALL - _loc1_.x2);
      }
      else if(_loc1_.x3 <= LEFT_WALL)
      {
         car.hitWallX(LEFT_WALL - _loc1_.x3);
      }
   }
   else if(car.vx > 0 && RIGHT_WALL - car.x < BumperCar.RADIUS)
   {
      if(_loc1_.x0 >= RIGHT_WALL)
      {
         car.hitWallX(RIGHT_WALL - _loc1_.x0);
      }
      else if(_loc1_.x1 >= RIGHT_WALL)
      {
         car.hitWallX(RIGHT_WALL - _loc1_.x1);
      }
      else if(_loc1_.x2 >= RIGHT_WALL)
      {
         car.hitWallX(RIGHT_WALL - _loc1_.x2);
      }
      else if(_loc1_.x3 >= RIGHT_WALL)
      {
         car.hitWallX(RIGHT_WALL - _loc1_.x3);
      }
   }
   if(car.vy < 0 && car.y - TOP_WALL < BumperCar.RADIUS)
   {
      if(_loc1_.y0 <= TOP_WALL)
      {
         car.hitWallY(TOP_WALL - _loc1_.y0);
      }
      else if(_loc1_.y1 <= TOP_WALL)
      {
         car.hitWallY(TOP_WALL - _loc1_.y1);
      }
      else if(_loc1_.y2 <= TOP_WALL)
      {
         car.hitWallY(TOP_WALL - _loc1_.y2);
      }
      else if(_loc1_.y3 <= TOP_WALL)
      {
         car.hitWallY(TOP_WALL - _loc1_.y3);
      }
   }
   else if(car.vy > 0 && BOTTOM_WALL - car.y < BumperCar.RADIUS)
   {
      if(_loc1_.y0 >= BOTTOM_WALL)
      {
         car.hitWallY(BOTTOM_WALL - _loc1_.y0);
      }
      else if(_loc1_.y1 >= BOTTOM_WALL)
      {
         car.hitWallY(BOTTOM_WALL - _loc1_.y1);
      }
      else if(_loc1_.y2 >= BOTTOM_WALL)
      {
         car.hitWallY(BOTTOM_WALL - _loc1_.y2);
      }
      else if(_loc1_.y3 >= BOTTOM_WALL)
      {
         car.hitWallY(BOTTOM_WALL - _loc1_.y3);
      }
   }
}
function getInput()
{
   var _loc3_ = _xmouse - pCar._x;
   var _loc2_ = _ymouse - pCar._y;
   var _loc1_ = pCar.cos * _loc2_ - pCar.sin * _loc3_;
   if(_loc1_ < 10 && _loc1_ > -10)
   {
      return undefined;
   }
   pCar.turn(_loc1_);
}
function moveFloor()
{
   if(pCar.x < 420)
   {
      pCar._x = 0.7619047619047619 * pCar.x;
      floor._x = pCar._x - pCar.x;
   }
   else if(pCar.x > FLOOR_W - 420)
   {
      pCar._x = 640 - 0.7619047619047619 * (FLOOR_W - pCar.x);
      floor._x = pCar._x - pCar.x;
   }
   else
   {
      pCar._x = 320;
      floor._x = 320 - pCar.x;
   }
   if(pCar.y < 320)
   {
      pCar._y = 0.75 * pCar.y;
      floor._y = pCar._y - pCar.y;
   }
   else if(pCar.y > FLOOR_H - 320)
   {
      pCar._y = 480 - 0.75 * (FLOOR_H - pCar.y);
      floor._y = pCar._y - pCar.y;
   }
   else
   {
      pCar._y = 240;
      floor._y = 240 - pCar.y;
   }
   foreground._x = floor._x;
   foreground._y = floor._y;
}
function showTalk()
{
   if(curTalk != null)
   {
      return undefined;
   }
   curTalk = this.attachMovie("TalkClip","curTalk",this.getNextHighestDepth());
   curTalk.t = 0;
   curTalk._xscale = curTalk._yscale = 0;
   curTalk.fld.htmlText = says[Math.floor(Math.random() * says.length)];
   curTalk.sizeBubbles();
   curTalk.onEnterFrame = waitTalk;
}
function waitTalk()
{
   this.sizeBubbles();
   this._y = rowley._y - this.clipHeight - 40;
   this.line._y = this.txtBox._y + this.clipHeight - 30;
   this._x = rowley._x;
   if(this._x - this._width / 2 < 0)
   {
      this._x = this._width / 2;
   }
   else if(this._x + this._width / 2 > FLOOR_W)
   {
      this._x = FLOOR_W - this._width / 2;
   }
   if(this.t++ > 64)
   {
      this.onEnterFrame = shrinkTalk;
   }
   else if(this._xscale < 99)
   {
      this._y += (100 - this._xscale) / 2;
      this._xscale = this._yscale += (100 - this._xscale) / 2;
   }
   else
   {
      this._xscale = this._yscale = 100;
   }
}
function shrinkTalk()
{
   if(this._xscale > 10)
   {
      this._y += 10;
      this._xscale = this._yscale += (- this._xscale) / 2;
   }
   else
   {
      curTalk = null;
      this.removeMovieClip();
   }
}
function initFloor()
{
   var _loc3_ = new flash.display.BitmapData(FLOOR_W,FLOOR_H,false,0);
   var _loc2_ = new flash.geom.Point(0,0);
   this.localToGlobal(_loc2_);
   backVector.globalToLocal(_loc2_);
   var _loc4_ = new flash.geom.Matrix(1,0,0,1,- _loc2_.x,- _loc2_.y);
   _loc3_.draw(backVector,_loc4_);
   floor = this.createEmptyMovieClip("floor",this.getNextHighestDepth());
   floor.attachBitmap(_loc3_,1,null,true);
   floor._x = 0;
   floor._y = 0;
   floor.swapDepths(backVector);
   foreground.swapDepths(5000);
   backVector.removeMovieClip();
}
function doMouseUp()
{
   pThrust = false;
}
function doMouseDown()
{
   pThrust = true;
}
_root.useArrow();
var FLOOR_W = 1269;
var FLOOR_H = 953;
var LEFT_WALL = 60;
var RIGHT_WALL = 1220;
var TOP_WALL = 42;
var BOTTOM_WALL = 912;
var floor;
createEmptyMovieClip("foreground",this.getNextHighestDepth());
var pCar;
var rowley;
var ais;
var cars;
var day2 = false;
var numTokens;
var tokens;
var pThurst;
var says = ["Hey!","Cut it out!","You bumped me!","Tee hee!","Ouch!"];
var curTalk;
init();
