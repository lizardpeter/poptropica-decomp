function init()
{
   if(_root.desc == "SurreyStreet")
   {
      usePointReferences = true;
      attachMovie("PointReferences","pr",getNextHighestDepth());
      pr._visible = false;
   }
   if(_parent.char.avatar.FunBrain_so.data.inBigWheel)
   {
      this._x = _parent.char._x;
      findGround();
      targetFunction();
   }
   else
   {
      _visible = false;
   }
}
function useBigWheel()
{
   if(_root.desc == "WhirleyStreet")
   {
      _root.manualSay(_parent.char,"It\'s too dangerous to ride\nthe Rumble Bike here.");
      return undefined;
   }
   if(_visible)
   {
      return undefined;
   }
   this._x = _parent.char._x;
   findGround();
   _parent.char.clickClipTarget(this);
}
function targetFunction()
{
   vx = 0;
   _xscale = _parent.char.dir * 100;
   _visible = true;
   char._visible = true;
   vehicle._xscale = vehicle._yscale = 0;
   char.avatar.head._y -= 70;
   savedCharEnterFrame = _parent.char.onEnterFrame;
   delete _parent.char.onEnterFrame;
   _parent.char._visible = false;
   _parent.panChar = this;
   onEnterFrame = moveBigWheel;
   _parent.char.avatar.FunBrain_so.data.inBigWheel = true;
}
function moveBigWheel()
{
   vehicle._xscale = vehicle._yscale += (100 - vehicle._xscale) / 2;
   if(vx > 0)
   {
      _xscale = -100;
   }
   else if(vx < 0)
   {
      _xscale = 100;
   }
   if(_parent.char.mouseFollow)
   {
      ax = (2 * (_parent._xmouse > _X) - 1) * 1.5;
   }
   else
   {
      ax = 0;
   }
   if(usePointReferences)
   {
      ax += slope * 2;
   }
   vx += ax;
   vx *= damp;
   _X = _X + vx;
   findGround();
   vehicle.wheel1._rotation -= Math.abs(vx);
   vehicle.wheel2._rotation -= Math.abs(vx) * 0.8;
   vehicle.pedalStick._rotation -= Math.abs(vx);
   vehicle.pedalStick.pedal._rotation += Math.abs(vx);
   var _loc2_ = 3.141592653589793 * vehicle.wheel1._rotation / 180;
   char.avatar.foot1._x = -40 - 30 * Math.cos(_loc2_);
   char.avatar.foot1._y = 50 - 30 * Math.sin(_loc2_);
   _parent.char._x = _X;
   _parent.char._y = _Y;
   if(Math.abs(vx) > 1)
   {
      vehicle._y = 1 * Math.sin(_X / 10);
   }
   else
   {
      vehicle._y = 0;
   }
   if(_parent.useTargetControl)
   {
      exitBigWheel();
   }
}
function findGround()
{
   if(usePointReferences)
   {
      i = 0;
      while(i < 7)
      {
         pt = pr["pt" + i];
         if(_X > pt._x)
         {
            leftPoint = pt;
            rightPoint = pr["pt" + (i + 1)];
         }
         i++;
      }
      slope = (rightPoint._y - leftPoint._y) / (rightPoint._x - leftPoint._x);
      _Y = slope * (_X - leftPoint._x) + leftPoint._y;
      slopeRadians = Math.atan2(rightPoint._y - leftPoint._y,rightPoint._x - leftPoint._x);
      _rotation = _rotation + (180 * slopeRadians / 3.141592653589793 - _rotation) / 6;
   }
   else
   {
      _Y = _parent.baseGround;
      _rotation = 0;
   }
}
function exitBigWheel()
{
   char._visible = false;
   onEnterFrame = shrink;
   _parent.char.currentHit = null;
   _parent.char.ground = _parent.baseGround;
   _parent.char._xscale = _parent.char.charScale * (2 * (_xscale > 0) - 1);
   _parent.char._x = _X;
   if(_parent.char._x < edgePadding)
   {
      _parent.char._x = edgePadding;
   }
   else if(_parent.char._x > _parent.rightLimit - edgePadding)
   {
      _parent.char._x = _parent.rightLimit - edgePadding;
   }
   _parent.char._y = _Y;
   _parent.char.onEnterFrame = savedCharEnterFrame;
   _parent.char._visible = true;
   _parent.panChar = _parent.char;
   _parent.char.speed = 0;
   _parent.char.vSpeed = -8;
   _parent.char.avatar.FunBrain_so.data.inBigWheel = false;
}
function shrink()
{
   vehicle._xscale = vehicle._yscale += (- vehicle._xscale) / 4;
   if(vehicle._xscale < 10)
   {
      delete onEnterFrame;
      _visible = false;
   }
}
_root.nextFrame();
char.avatar.gotoAndPlay("ride");
char.avatar.leg2._visible = char.avatar.foot2._visible = false;
char.avatar.foot1._rotation = 20;
char.avatar.hand1._x += 20;
char.avatar.hand2._x += 20;
angle = 360;
labelText = "HOP OFF";
onRollOver = _root.exitClickRollOver;
onRelease = exitBigWheel;
vx = 0;
ax = 0;
damp = 0.9;
slope = 0;
edgePadding = 50;
onEnterFrame = function()
{
   if(_parent.char.onEnterFrame)
   {
      delete onEnterFrame;
      init();
   }
};
