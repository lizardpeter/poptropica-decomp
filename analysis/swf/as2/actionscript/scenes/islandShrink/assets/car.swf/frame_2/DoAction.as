function setPlatforms()
{
   i = 1;
   while(i <= 2)
   {
      platform = this["platform" + i];
      platform.sceneCopy = scene.attachMovie("PlatformHit","shrinkCarPlatform" + i,scene.getNextHighestDepth());
      platform._alpha = platform.sceneCopy._alpha = 0;
      platform.sceneCopy._x = _X + platform._x;
      platform.sceneCopy._y = _Y + platform._y;
      i++;
   }
}
function targetFunction()
{
   if(!char.avatar.checkItem(scene.remoteNum))
   {
      _root.manualSay(char,"I have nothing to\ncontrol it with.");
   }
   else if(!car.body.battery._visible)
   {
      _root.manualSay(char,"It needs a battery.");
   }
   else
   {
      inCar = !inCar;
      char.avatar.FunBrain_so.data.inShrinkCar = inCar;
      if(inCar)
      {
         enterCar();
      }
      else
      {
         exitCar();
      }
   }
}
function enterCar()
{
   hit.labelText = "GET OUT";
   char._visible = false;
   char.avatar.FunBrain_so.data.ShrinkCarX = char._x;
   char.hit._width = 250;
   onEnterFrame = moveCar;
}
function exitCar()
{
   hit.labelText = "DRIVE";
   char._visible = true;
   char._y -= 50;
   char.avatar.FunBrain_so.data.ShrinkCarX = char._x;
   char.hit._xscale = 100;
   delete onEnterFrame;
}
function moveCar()
{
   char._y = scene.baseGround;
   this._x = char._x;
   batteryTarget._x = this._x + 150;
   batteryTarget._y = this._y;
   car.wheel1._rotation = car.wheel2._rotation += char.speed * 0.75;
   ar = (- car.body._rotation) / 10;
   vr += ar;
   vr *= 0.9;
   vr += (- char.speed) / 40;
   car.body._rotation += vr;
   i = 1;
   while(i <= 2)
   {
      platform = this["platform" + i];
      platform.sceneCopy._x = _X + platform._x;
      platform.sceneCopy._y = _Y + platform._y;
      i++;
   }
}
function openHatch()
{
   car.body.battery._visible = true;
   car.body.hatch.onEnterFrame = function()
   {
      if(this._rotation < 10)
      {
         this._rotation += 1;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function replaceBattery()
{
   car.body.battery._visible = true;
   car.body.hatch.onEnterFrame = function()
   {
      if(this._rotation > 0)
      {
         this._rotation -= 1;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function removeBattery()
{
   car.body.hatch._rotation = 10;
   car.body.battery._visible = false;
}
function useScrewDriver()
{
   if(Math.abs(char._x - _X) < 300 && Math.abs(char._y - _Y) < 100)
   {
      if(inCar)
      {
         _root.manualSay(char,"I\'ll need to\nget out first.");
         return undefined;
      }
      if(!char.avatar.checkItem(scene.batteryNum) && !char.avatar.checkEvent("shrink_putBatteryInRemote"))
      {
         char.clickClipTarget(batteryTarget);
         batteryTarget.targetFunction = function()
         {
            char._xscale = char.charScale;
            removeCarBatteryHatch();
         };
      }
      else
      {
         _root.manualSay(char,"I don\'t need to use\nthe screwdriver here.");
      }
   }
   else
   {
      _root.manualSay(char,"I don\'t need to use\nthe screwdriver here.");
   }
}
function removeCarBatteryHatch()
{
   openHatch();
   car.body.battery.onRollOver = _root.useArrow;
   car.body.battery.onRelease = function()
   {
      if(inCar)
      {
         _root.manualSay(char,"I\'ll need to\nget out first.");
         return undefined;
      }
      char.clickClipTarget(batteryTarget);
      batteryTarget.targetFunction = function()
      {
         char._xscale = char.charScale;
         car.body.battery._visible = false;
         char.avatar.getItem(scene.batteryNum);
         _root.pickedItem = scene.batteryNum;
         _root.popup("getcard.swf");
      };
   };
}
function useBattery()
{
   if(Math.abs(char._x - _X) < 300 && Math.abs(char._y - _Y) < 100)
   {
      if(char.avatar.checkEvent("shrink_turnedOnTV"))
      {
         char.clickClipTarget(batteryTarget);
         batteryTarget.targetFunction = function()
         {
            char._xscale = char.charScale;
            replaceBattery();
            char.avatar.deleteItem(scene.batteryNum);
            char.avatar.completeEvent("shrink_putBatteryInCar");
         };
      }
      else
      {
         _root.manualSay(char,"I might be able to use\nthis somewhere else first.");
      }
   }
   else if(_root.desc == "LivingRoomShrunk")
   {
      scene.useBatteryWithRemote();
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to use\nthe battery right here.");
   }
}
_root.convertToBitmap(car.body.bodyVector,true);
_root.convertToBitmap(car.body.battery,true);
_root.convertToBitmap(car.body.hatch,true);
_root.convertToBitmap(car.wheel1.wheelVector,true);
_root.convertToBitmap(car.wheel2.wheelVector,true);
scene = _parent;
char = scene.char;
inCar = false;
ar = 0;
vr = 0;
batteryTarget = scene.createEmptyMovieClip("batteryTarget",scene.getNextHighestDepth());
_root.setExitClick(hit);
hit.angle = 360;
hit.labelText = "DRIVE";
hit.onRelease = function()
{
   char.clickClipTarget(this._parent);
};
if((char.avatar.checkItem(scene.batteryNum) || char.avatar.checkEvent("shrink_putBatteryInRemote")) && !char.avatar.checkEvent("shrink_putBatteryInCar"))
{
   removeBattery();
}
if(char.avatar.FunBrain_so.data.ShrinkCarScene == undefined)
{
   char.avatar.FunBrain_so.data.ShrinkCarScene = "LivingRoomShrunk";
   char.avatar.FunBrain_so.data.ShrinkCarX = 2800;
}
if(char.avatar.FunBrain_so.data.inShrinkCar)
{
   char.avatar.FunBrain_so.data.ShrinkCarScene = _root.desc;
   inCar = true;
   enterCar();
}
_X = char.avatar.FunBrain_so.data.ShrinkCarX;
_Y = scene.baseGround;
batteryTarget._x = _X + 150;
batteryTarget._y = _Y;
if(char.avatar.FunBrain_so.data.ShrinkCarScene != _root.desc)
{
   this.unloadMovie();
}
else
{
   setPlatforms();
}
