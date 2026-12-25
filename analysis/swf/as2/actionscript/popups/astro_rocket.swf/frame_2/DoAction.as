function palletteGlow(mc)
{
   var _loc2_ = new flash.filters.GlowFilter(16776960,0.75,10,10,2,3);
   var _loc1_ = 0;
   while(_loc1_ < colorsArray.length)
   {
      if(colorsArray[_loc1_].mc != mc)
      {
         _loc2_.strength = 0;
         colorsArray[_loc1_].isSelected = false;
         colorsArray[_loc1_].mc.filters = [_loc2_];
      }
      else
      {
         _loc2_.strength = 3;
         colorsArray[_loc1_].isSelected = true;
         colorsArray[_loc1_].mc.filters = [_loc2_];
      }
      _loc1_ = _loc1_ + 1;
   }
   if(mc == backdrop)
   {
      pallette_overlay._visible = true;
   }
   else
   {
      pallette_overlay._visible = false;
   }
}
function setInstruction(from, part)
{
   switch(from)
   {
      case "backdrop":
      case "random":
         instructions.instText1.text = "";
         instructions.instText2.text = "Click on part of the space ship to change it.";
         return;
      case "Wings":
      case "Window":
         instructions.instText1.text = from;
         instructions.instText2.text = "Click again to change part.\nClick and drag to move it.";
         return;
      case "Gun":
      case "Body":
      case "Door":
      case "Engine":
         instructions.instText1.text = from;
         instructions.instText2.text = "Click again to change part.";
         return;
      default:
         instructions.instText2.text = "where did you just click?";
         return;
   }
}
function updateStats(mc)
{
   ship.calculateStats();
   totalstats.speed.bar._yscale = ship.speed / ship.MAXSPEED * 100;
   totalstats.shield.bar._yscale = ship.shield / ship.MAXSHIELD * 100;
}
function randomizeShip()
{
   var _loc3_ = 0;
   var _loc2_ = 1;
   var _loc1_ = 2;
   i = 0;
   while(i <= ship.PARTKINDS)
   {
      ship.style_vals[3 * i + _loc3_] = Math.ceil(Math.random() * ship.partsArray[i].mc._totalframes);
      ship.style_vals[3 * i + _loc2_] = Math.ceil(Math.random() * 16);
      i++;
   }
   ship.initShip();
   i = 0;
   while(i <= ship.PARTKINDS)
   {
      if(ship.partsArray[i].guide)
      {
         ship.style_vals[3 * i + _loc1_] = Math.floor(ship.partsArray[i].guide._y + Math.random() * ship.partsArray[i].guide._height);
      }
      else
      {
         ship.style_vals[3 * i + _loc1_] = Math.floor(ship.partsArray[i].mc._y);
      }
      i++;
   }
   ship.initShip();
   i = 0;
   while(i <= ship.PARTKINDS)
   {
      ship.recordChanges(ship.partsArray[i]);
      i++;
   }
   updateStats(backdrop);
   palletteGlow(backdrop);
   ship.setGlow(backdrop);
   setInstruction("random");
}
function init()
{
   if(cookie.userData.rocket == undefined)
   {
      randomizeShip();
   }
   totalstats.shield.bar._yscale = 0;
   totalstats.speed.bar._yscale = 0;
   updateStats(backdrop);
   palletteGlow(backdrop);
   ship.setGlow(backdrop);
   totalstats._alpha = 100;
   partstats._alpha = 100;
   overlay._visible = false;
   pallette_overlay.onRelease = function()
   {
   };
}
stop();
if(!colorsArray)
{
   var colorsArray = new Array();
   var i = 1;
   while(i <= 16)
   {
      colorsArray[i] = new Object();
      colorsArray[i].isSelected = false;
      colorsArray[i].mc = pallette["color" + i];
      colorsArray[i].mc.num = i;
      colorsArray[i].mc.onRollOver = _root.useArrow;
      colorsArray[i].mc.onRelease = function()
      {
         ship.colorPart(this.num);
         palletteGlow(this);
      };
      i++;
   }
}
var cantMoveOnRelease = function()
{
   if(this.parRef.isSelected)
   {
      if(this._currentFrame == this._totalFrames)
      {
         this.gotoAndStop(1);
      }
      else
      {
         this.nextFrame();
      }
      ship.colorPart(this.parRef.colorNum);
      this.parRef.startFrame = this._currentFrame;
   }
   else
   {
      if(this.parRef.canColor)
      {
         palletteGlow(colorsArray[this.parRef.colorNum].mc);
      }
      else
      {
         palletteGlow(backdrop);
      }
      ship.setGlow(this);
   }
   ship.recordChanges(this.parRef);
   updateStats(this);
   setInstruction(this.parRef.name);
};
var movableOnPress = function()
{
   this.starty = this._y;
   var _loc3_ = this.parRef.guide;
   var _loc2_ = new flash.geom.Rectangle(_loc3_._x,_loc3_._y,0,_loc3_._height);
   this.startDrag(false,_loc2_.left,_loc2_.top,_loc2_.left,_loc2_.bottom);
};
var movableOnRelease = function()
{
   if(Math.abs(this.starty - this._y) < 5 && this.parRef.isSelected)
   {
      if(this._currentFrame == this._totalFrames)
      {
         this.gotoAndStop(1);
      }
      else
      {
         this.nextFrame();
      }
      ship.colorPart(this.parRef.colorNum);
      this.parRef.startFrame = this._currentFrame;
   }
   else
   {
      palletteGlow(colorsArray[this.parRef.colorNum].mc);
      ship.setGlow(this);
   }
   this.stopDrag();
   this._y = Math.floor(this._y);
   ship.recordChanges(this.parRef);
   updateStats(this);
   setInstruction(this.parRef.name);
};
ship.nose.onRelease = cantMoveOnRelease;
ship.wings.onRelease = ship.wings.onReleaseOutside = movableOnRelease;
ship.wings.onPress = movableOnPress;
ship.body.onRelease = ship.body.onReleaseOutside = cantMoveOnRelease;
ship.window.onRelease = ship.window.onReleaseOutside = movableOnRelease;
ship.window.onPress = movableOnPress;
ship.door.onRelease = cantMoveOnRelease;
ship.engine.onRelease = cantMoveOnRelease;
ship.gun.onRelease = cantMoveOnRelease;
random_btn.onRollOver = ship.nose.onRollOver = ship.wings.onRollOver = ship.body.onRollOver = ship.window.onRollOver = ship.door.onRollOver = ship.engine.onRollOver = ship.gun.onRollOver = _root.useArrow;
backdrop.onRollOver = pallette_overlay.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
backdrop.onRelease = function()
{
   setInstruction("backdrop");
   updateStats(this);
   palletteGlow(this);
   ship.setGlow(this);
};
random_btn.onRelease = randomizeShip;
init();
