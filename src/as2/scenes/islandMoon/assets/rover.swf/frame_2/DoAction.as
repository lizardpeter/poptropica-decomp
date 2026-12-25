function init()
{
   clickMask.onRollOver = mx.utils.Delegate.create(this, showExit);
   clickMask.onPress = mx.utils.Delegate.create(this, clickRover);
   myHook.initHook();
   var _loc3_ = _root.camera.scene;
   if(_loc3_.char.avatar.checkEvent("moon_roverCharged") == true)
   {
      battery.pct = 1;
   }
   else
   {
      battery.createEmptyMovieClip("canvas", 1);
      battery.pct = 0;
      battery.rate = 0;
      doCharge.call(battery);
   }
   if(_loc3_.char.avatar.checkEvent("moon_gotGeiger") == true)
   {
   }
   else
   {
      geiger._visible = false;
   }
   roverPlat = _loc3_.attachMovie("PlatformHit", "roverPlat", _loc3_.getNextHighestDepth());
   roverPlat._x = this._x;
   roverPlat._y = this._y - 60;
   roverPlat._visible = false;
   roverPlat.targetFunction = mx.utils.Delegate.create(this, doArrive);
}
function doHide()
{
   this._visible = false;
   this.roverPlat.id = null;
}
function doShow()
{
   this._visible = true;
   this.roverPlat.id = "hit";
}
function setDir(s)
{
   this._xscale = s * 100;
   var _loc2_ = this._x + s * myHook._x;
   var _loc3_ = this._y + s * myHook._y;
   myHook.sceneHook._x = _loc2_ + (myHook.sceneHook._x - myHook.rope._x);
   myHook.rope._x = _loc2_;
   myHook.sceneHook._y = _loc3_ + (myHook.sceneHook._y - myHook.rope._y);
   myHook.rope._y = _loc3_;
}
function setLoc(nx, ny) /*: 4 3 2 */
{
   this._x = nx;
   this._y = ny;
   roverPlat._x = nx;
   roverPlat._y = ny - 60;
   nx = this._x + this._xscale / 100 * myHook._x;
   ny = this._y + this._yscale / 100 * myHook._y;
   myHook.sceneHook._x = nx + (myHook.sceneHook._x - myHook.rope._x);
   myHook.rope._x = nx;
   myHook.sceneHook._y = ny + (myHook.sceneHook._y - myHook.rope._y);
   myHook.rope._y = ny;
}
function setUser(u)
{
   this.user = u;
   myHook.setUser(u);
}
function getHook()
{
   return myHook;
}
function driveTo(dx, exit)
{
   if(exit == true)
   {
      this.exitScene = true;
   }
   else
   {
      this.exitScene = false;
   }
   this.destX = dx;
   var _loc4_ = true;
   var _loc3_ = _root.camera.scene.char;
   if(_loc3_.currentHit != roverPlat)
   {
      _loc4_ = false;
   }
   else
   {
      _loc3_.mouseFollow = false;
      _loc3_.airControl = false;
      _loc3_.action("ride");
   }
   if(dx < this._x)
   {
      if(_loc4_)
      {
         _loc3_._xscale = _loc3_.charScale;
      }
      this._xscale = -100;
      myHook.rope._x = this._x - myHook._x;
      this.dir = -1;
   }
   else
   {
      if(_loc4_)
      {
         _loc3_._xscale = -_loc3_.charScale;
      }
      this._xscale = 100;
      myHook.rope._x = this._x + myHook._x;
      this.dir = 1;
   }
   _root.takeClick._visible = true;
   this.onEnterFrame = doDrive;
}
function startCharge(amt)
{
   if(battery.pct >= 1)
   {
      user.batteryCharged();
      return;
   }
   battery.rate = amt;
   battery.onEnterFrame = doCharge;
}
function stopCharge()
{
   delete battery.onEnterFrame;
}
function doCharge()
{
   this.pct += this.rate;
   if(this.pct >= 1)
   {
      this.pct = 1;
      delete this.onEnterFrame;
      delete this.rate;
      _root.camera.scene.char.avatar.completeEvent("moon_roverCharged");
      user.batteryCharged();
   }
   this.canvas.clear();
   this.canvas.beginFill(3355443, 100);
   this.canvas.moveTo(this._width - 1, -this._height / 2);
   this.canvas.lineTo(this._width - 1, this._height / 2);
   this.canvas.lineTo(this.pct * this._width, this._height / 2);
   this.canvas.lineTo(this.pct * this._width, -this._height / 2);
   this.canvas.endFill();
}
function clickRover()
{
   _root.camera.scene.char.clickClipTarget(roverPlat);
}
function doArrive()
{
   if(_root.desc == "VehicleBay" && _root.camera.scene.char.avatar.checkEvent("moon_roverCharged") != true)
   {
      _root.manualSay(_root.camera.scene.char, "I can't use it. The battery\nhasn't been charged.");
      return;
   }
   var _loc3_ = _root.camera.scene.char;
   _loc3_._y = roverPlat._y;
   _loc3_._x = roverPlat._x;
   _loc3_.currentHit = roverPlat;
   if(user.tryRoverExit == null || user.tryRoverExit() == true)
   {
      if(this.driveX == null)
      {
         _loc3_.exitRoom(this);
      }
      else
      {
         driveTo(driveX, true);
      }
   }
}
function doDrive()
{
   var _loc3_ = dir * driveSpeed;
   wRight._rotation = wLeft._rotation += 57.29577951308232 * (driveSpeed / wRadius);
   this._x += _loc3_;
   _root.camera.scene.char._x += _loc3_;
   myHook.rope._x = this._x + dir * myHook._x;
   myHook.sceneHook._x += _loc3_;
   roverPlat._x = this._x;
   if(this.dir < 0 && this._x > this.destX || dir > 0 && this._x < this.destX)
   {
      return;
   }
   delete this.onEnterFrame;
   _root.takeClick._visible = false;
   user.driveDone();
   if(exitScene == true)
   {
      _root.camera.scene.char.exitRoom(this);
   }
}
function showExit()
{
   _root.pointer.gotoAndStop("exit3D");
   _root.pointer.labelFld.text = this.labelText;
}
var driveSpeed = 10;
var wRadius = wRight._width / 2;
var user = _root.camera.scene;
var roverPlat;
var driveX;
init();
_root.camera.scene.roverLoaded();
var desc = ["Rover", 3385, 3481];
var labelText = "ENTER ROVER";
