function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function init()
{
   char.avatar.deleteEvent("japan_warpToGarden");
   if(!char.avatar.checkEvent("japan_enteredBackyard") || char.avatar.checkItem(glassesNum) || char.avatar.checkEvent("japan_gaveGlasses"))
   {
      item1._visible = false;
   }
   else
   {
      item1.id = "hit";
      item1.item = glassesNum;
      item1.funcName = "itemHit";
      item1.onRollOver = _root.useArrow;
      item1.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   Platform.InitWidth(this);
   initSectors();
}
function init2()
{
   if(char.avatar.FunBrain_so.data.tireScene == "woods")
   {
      tire_mc._x = char.avatar.FunBrain_so.data.tireXpos;
      tire_mc._y = char.avatar.FunBrain_so.data.tireYpos;
      if(tire_mc._x > 5410)
      {
         tire_mc._x = 5410;
      }
      if(tire_mc._x < 140)
      {
         tire_mc._x = 140;
      }
      this.onEnterFrame = doRun;
      tire_mc.onEnterFrame = dotire_mc;
   }
   else if(char.avatar.FunBrain_so.data.pushingTire == true)
   {
      if(char.avatar.FunBrain_so.data.tireScene == "main")
      {
         char.avatar.FunBrain_so.data.tireScene = "woods";
         tire_mc._x = 5400;
         tire_mc._y = 1103;
      }
      else if(char.avatar.FunBrain_so.data.tireScene == "adscene")
      {
         char.avatar.FunBrain_so.data.tireScene = "woods";
         tire_mc._x = 5400;
         tire_mc._y = 1103;
      }
      this.onEnterFrame = doRun;
      tire_mc.onEnterFrame = dotire_mc;
   }
   else if(!char.avatar.FunBrain_so.data.tireScene && char.avatar.checkEvent("japan_enteredTreehouse"))
   {
      tire_mc._x = 548;
      tire_mc._y = 1338;
      char.avatar.FunBrain_so.data.tireScene = "woods";
      char.avatar.FunBrain_so.data.tireXpos = tire_mc._x;
      char.avatar.FunBrain_so.data.tireYpos = tire_mc._y;
      setTire();
   }
   else
   {
      tire_mc._y = 1500;
      setHitsPositions();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function doRun()
{
   var _loc4_ = sectors[Math.floor(tire_mc._x / SECTOR_LEN)];
   var _loc3_;
   if(_loc4_ == null)
   {
      return undefined;
   }
   var _loc2_ = _loc4_.length - 1;
   var _loc1_;
   var _loc5_;
   while(_loc2_ >= 0)
   {
      _loc3_ = _loc4_[_loc2_];
      if(_loc3_.hitTest(tire_mc) != false)
      {
         _loc1_ = _loc3_.doHit(tire_mc);
         if(_loc1_ != null)
         {
            if(_loc1_.fx != null)
            {
               tire_mc.vx += _loc1_.fx;
               tire_mc.vy += _loc1_.fy;
               _loc5_ = _loc1_.fx * _loc1_.fx + _loc1_.fy * _loc1_.fy;
            }
            if(_loc1_.fa != null)
            {
               tire_mc.omega += _loc1_.fa;
            }
         }
      }
      _loc2_ = _loc2_ - 1;
   }
}
function dotire_mc()
{
   var _loc1_ = char._y - 50 * char.charScale / 100 - tire_mc._y;
   var _loc2_ = tire_mc._x - char._x;
   if(Math.abs(_loc1_) < 80 && Math.abs(_loc2_) < tire_mc.radius + 30)
   {
      if(_loc1_ > 40 && tire_mc.vy > 0)
      {
         tire_mc.vy += -200 / _loc1_;
         if(tire_mc.vy < 0)
         {
            tire_mc.vy = 0;
         }
         char.avatar.FunBrain_so.data.pushingTire = false;
      }
      else
      {
         doPush(_loc2_);
         char.avatar.FunBrain_so.data.pushingTire = true;
      }
   }
   else
   {
      char.avatar.FunBrain_so.data.pushingTire = false;
   }
   tire_mc.image._rotation += tire_mc.omega / RAD_PER_DEG;
   tire_mc.omega *= 0.98;
   tire_mc.vy += 1;
   tire_mc.vx *= 0.97;
   tire_mc.vy *= 0.97;
   tire_mc._x += tire_mc.vx;
   tire_mc._y += tire_mc.vy;
   char.avatar.FunBrain_so.data.tireXpos = tire_mc._x;
   char.avatar.FunBrain_so.data.tireYpos = tire_mc._y;
   if(tire_mc._x < 140)
   {
      tire_mc._x = 140;
   }
   if(tire_mc._x > 5550)
   {
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
}
function setHitsPositions()
{
   sp0._x = tire_mc._x + 0.75;
   sp0._y = tire_mc._y - 33.55;
   sp1._x = tire_mc._x + 24.35;
   sp1._y = tire_mc._y - 24.05;
   sp2._x = tire_mc._x - 25.95;
   sp2._y = tire_mc._y - 24.55;
}
function doPush(dx)
{
   if(Math.abs(dx) < MIN_DIST)
   {
      if(dx < 0)
      {
         dx = - MIN_DIST;
      }
      else
      {
         dx = MIN_DIST;
      }
      char._x = tire_mc._x - dx;
   }
   tire_mc.vx += 45 / dx;
   tire_mc.omega += 45 / dx / tire_mc.radius;
}
function setSector(newSector)
{
   var _loc3_;
   var _loc1_ = curSector.length - 1;
   while(_loc1_ >= 0)
   {
      curSector[_loc1_]._visible = false;
      _loc1_ = _loc1_ - 1;
   }
   _loc1_ = newSector.length - 1;
   while(_loc1_ >= 0)
   {
      newSector[_loc1_]._visible = true;
      _loc1_ = _loc1_ - 1;
   }
   curSector = newSector;
}
function initSectors()
{
   sectors = new Array(NUM_SECTORS);
   var _loc3_ = 0;
   while(_loc3_ < NUM_SECTORS)
   {
      sectors[_loc3_] = [];
      _loc3_ = _loc3_ + 1;
   }
   SECTOR_LEN = this._width / NUM_SECTORS;
   var _loc2_;
   var _loc5_;
   var _loc4_;
   for(var _loc6_ in this)
   {
      _loc2_ = this[_loc6_];
      if(typeof _loc2_ == "movieclip")
      {
         if(_loc2_.type == "entity")
         {
            _loc2_.init();
            _loc5_ = Math.floor((_loc2_._x - _loc2_._width / 2) / SECTOR_LEN);
            _loc4_ = Math.floor((_loc2_._x + _loc2_._width / 2) / SECTOR_LEN);
            _loc3_ = _loc5_;
            while(_loc3_ <= _loc4_)
            {
               sectors[_loc3_].push(_loc2_);
               _loc3_ = _loc3_ + 1;
            }
         }
      }
   }
}
baseGround = 1390;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Japan Woods";
roomNo = 444;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
var NUM_SECTORS = 10;
var SECTOR_LEN;
var RAD_PER_DEG = 0.017453292519943295;
var MIN_DIST = 45;
var sectors;
var curSector;
var saveObj;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
