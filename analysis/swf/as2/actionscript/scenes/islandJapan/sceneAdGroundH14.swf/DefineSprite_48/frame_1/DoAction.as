function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   checkTirePush();
}
function init2()
{
}
function checkTirePush()
{
   if(char.avatar.FunBrain_so.data.tireScene == "adscene")
   {
      tire_mc._x = char.avatar.FunBrain_so.data.tireXpos;
      if(tire_mc._x > 673)
      {
         tire_mc._x = 673;
      }
      if(tire_mc._x < 104)
      {
         tire_mc._x = 104;
      }
      tire_mc._y = 387;
      tire_mc.onEnterFrame = dotire_mc;
   }
   else if(char.avatar.FunBrain_so.data.pushingTire == true)
   {
      if(char.avatar.FunBrain_so.data.tireScene == "main")
      {
         char.avatar.FunBrain_so.data.tireScene = "adscene";
         tire_mc._x = 673;
      }
      else if(char.avatar.FunBrain_so.data.tireScene == "woods")
      {
         char.avatar.FunBrain_so.data.tireScene = "adscene";
         tire_mc._x = 104;
      }
      tire_mc._y = 387;
      tire_mc.onEnterFrame = dotire_mc;
   }
   else
   {
      tire_mc._y = 550;
      setHitsPositions();
   }
}
function dotire_mc()
{
   var _loc1_ = tire_mc._x - char._x;
   if(Math.abs(_loc1_) < tire_mc.radius + 10 && char._y >= baseGround - 5)
   {
      if(Math.abs(_loc1_) < MIN_DIST)
      {
         if(_loc1_ < 0)
         {
            _loc1_ = - MIN_DIST;
         }
         else
         {
            _loc1_ = MIN_DIST;
         }
         char._x = tire_mc._x - _loc1_;
      }
      tire_mc.vx += 45 / _loc1_;
      tire_mc.omega += 45 / _loc1_ / tire_mc.radius;
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
   else
   {
      char.avatar.FunBrain_so.data.pushingTire = false;
   }
   tire_mc._rotation += tire_mc.omega / RAD_PER_DEG;
   tire_mc.omega *= 0.91;
   tire_mc.vx *= 0.9;
   tire_mc._x += tire_mc.vx;
   if(tire_mc._x < 104)
   {
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
   if(tire_mc._x > 673)
   {
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
   char.avatar.FunBrain_so.data.tireXpos = tire_mc._x;
   setHitsPositions();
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
baseGround = char._y;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Ground Horizontal";
var RAD_PER_DEG = 0.017453292519943295;
var MIN_DIST = 45;
_root.makeBackground();
_root.loadSceneChars(0);
