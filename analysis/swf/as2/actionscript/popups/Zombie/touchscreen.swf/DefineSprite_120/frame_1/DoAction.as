function panelEF()
{
   this._x = panelStartX + randRange(- panelShake,panelShake);
   this._y = panelStartY + randRange(- panelShake,panelShake);
   if(panelShake != targetShake)
   {
      panelShake += (targetShake - panelShake) * 0.1;
   }
}
function startControlPanel()
{
   light1.gotoAndStop("holdGreen");
   light2.gotoAndStop("holdGreen");
   light3.gotoAndStop("holdGreen");
   alert1._visible = false;
   setupManifest();
}
function setupManifest()
{
   manifest.cargo.onRollOver = _root.useArrow;
   manifest.origin.onRollOver = _root.useArrow;
   manifest.date.onRollOver = _root.useArrow;
   manifest.cargo.gotoAndStop(2);
   manifest.origin.gotoAndStop(2);
   manifest.cargo.onPress = sortManifest;
   manifest.origin.onPress = sortManifest;
   manifest.date.onPress = sortManifest;
   manifest.slider.onRollOver = _root.useArrow;
   manifest.slider.onPress = function()
   {
      sliderOn = true;
      bg.onMouseUp = function()
      {
         delete this.onRelease;
         sliderOn = false;
      };
   };
   manifest.list.berryBtn.onPress = berryPress;
   if(allCluesFound)
   {
      manifest.list.berryBtn.onRollOver = berryBtnOnRollOver;
      manifest.list.berryBtn.onRollOut = berryBtnOnRollOut;
   }
}
function berryBtnOnRollOver()
{
   this._alpha = 50;
   _root.useArrow();
}
function berryBtnOnRollOut()
{
   this._alpha = 0;
}
function sortManifest()
{
   switch(this)
   {
      case manifest.cargo:
         manifest.list.gotoAndStop(2);
         manifest.list.berryBtn._y = 121;
         manifest.cargo.gotoAndStop(1);
         manifest.origin.gotoAndStop(2);
         manifest.date.gotoAndStop(2);
         break;
      case manifest.origin:
         manifest.list.gotoAndStop(3);
         manifest.list.berryBtn._y = 349;
         manifest.cargo.gotoAndStop(2);
         manifest.origin.gotoAndStop(1);
         manifest.date.gotoAndStop(2);
         break;
      case manifest.date:
         manifest.list.gotoAndStop(1);
         manifest.list.berryBtn._y = 692;
         manifest.cargo.gotoAndStop(2);
         manifest.origin.gotoAndStop(2);
         manifest.date.gotoAndStop(1);
      default:
         return;
   }
}
function berryPress()
{
   manifest._visible = false;
   containers._visible = true;
   runCargoSelected();
}
function runCargoSelected()
{
   panelShake = 1;
   targetShake = 0.5;
   alert1._visible = true;
   alert1.alert.gotoAndStop(2);
   var wait = 0;
   alert1.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         setupContainers();
         delete this.onEnterFrame;
      }
   };
}
function setupContainers()
{
   light1.gotoAndPlay("blinkGreen");
   light2.gotoAndPlay("blinkGreen");
   light3.gotoAndPlay("blinkGreen");
   alert1._visible = false;
   containers.crane.onEnterFrame = craneEF;
   startBoxes();
}
function craneEF()
{
   craneTarget = _xmouse - this._parent._x;
   if(craneTarget < -220)
   {
      craneTarget = -220;
   }
   if(craneTarget > 220)
   {
      craneTarget = 220;
   }
   this._x += (craneTarget - this._x) * 0.1;
}
function startBoxes()
{
   setBoxes();
   boxes.cont3.targetBox._visible = false;
   boxes.onEnterFrame = boxesEF;
}
function boxesEF()
{
   bCount++;
   var _loc1_;
   if(bCount > 10 && bCount <= 20)
   {
      boxes._y = 10;
      boxes._xscale = boxes._yscale = 73;
      boxes._alpha = 35;
   }
   else if(bCount > 20 && bCount <= 30)
   {
      boxes._y = 35;
      boxes._xscale = boxes._yscale = 86;
      boxes._alpha = 60;
   }
   else if(bCount > 30 && bCount <= 40)
   {
      boxes._y = 60;
      boxes._xscale = boxes._yscale = 100;
      boxes._alpha = 100;
   }
   else if(bCount > 40)
   {
      _loc1_ = 0;
      while(_loc1_ < 9)
      {
         if(boxesArray[_loc1_]._alpha > 0)
         {
            if(containers.crane.hit.hitTest(boxesArray[_loc1_]))
            {
               hitBox = true;
            }
         }
         _loc1_ = _loc1_ + 1;
      }
      if(hitBox)
      {
         delete boxes.onEnterFrame;
         delete containers.crane.onEnterFrame;
         alert1._visible = true;
         boxes.cont3.targetBox._visible = false;
         alert1.alert.gotoAndStop(3);
         hitBox = false;
         runCollision();
      }
      else
      {
         setBoxes();
      }
   }
}
function runCollision()
{
   panelShake = 5;
   targetShake = 0.5;
   light1.gotoAndPlay("blinkRed");
   light2.gotoAndPlay("blinkRed");
   light3.gotoAndPlay("blinkRed");
   var wait = 0;
   alert1.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         if(rowNum > 5)
         {
            rowNum -= 5;
         }
         else
         {
            rowNum = 1;
         }
         boxes.onEnterFrame = boxesEF;
         containers.crane.onEnterFrame = craneEF;
         setBoxes();
         alert1._visible = false;
         light1.gotoAndPlay("blinkGreen");
         light2.gotoAndPlay("blinkGreen");
         light3.gotoAndPlay("blinkGreen");
         delete this.onEnterFrame;
      }
   };
}
function setBoxes()
{
   if(rowNum < 73)
   {
      bCount = 0;
      boxes._y = -15;
      boxes._xscale = boxes._yscale = 60;
      boxes._alpha = 35;
      if(rowNum == 72)
      {
         targetShake = 0;
         boxes.cont3.targetBox._visible = true;
         boxes.cont1.gotoAndStop(7);
         boxes.cont2.gotoAndStop(5);
         boxes.cont3.gotoAndStop(13);
      }
      else
      {
         boxes.cont1.gotoAndStop(randRange(1,22));
         boxes.cont2.gotoAndStop(randRange(1,22));
         boxes.cont3.gotoAndStop(randRange(1,22));
      }
      rowNum++;
      containers.row.text = rowNum;
   }
   else
   {
      delete boxes.onEnterFrame;
      boxes.cont3.targetBox.onRollOver = _root.useArrow;
      boxes.cont3.targetBox.onPress = runRetrieveContainer;
   }
}
function runRetrieveContainer()
{
   targetShake = 0.5;
   light1.gotoAndStop("holdGreen");
   light2.gotoAndStop("holdGreen");
   light3.gotoAndStop("holdGreen");
   alert1._visible = true;
   alert1.alert.gotoAndStop(4);
   delete containers.crane.onEnterFrame;
   delete boxes.targetBox.onPress;
   var wait = 0;
   alert1.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         _root.camera.scene.runCraneComplete();
         delete this.onEnterFrame;
      }
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
var sliderOn = false;
var manifestTarget;
var craneTarget;
var sliderPercent;
var listStart = 58;
var boxes = containers.boxes;
var bCount = 0;
var rowNum = 60;
var hitBox = false;
var boxesArray = [boxes.cont1.b1,boxes.cont1.b2,boxes.cont1.b3,boxes.cont2.b1,boxes.cont2.b2,boxes.cont2.b3,boxes.cont3.b1,boxes.cont3.b2,boxes.cont3.b3];
var panelStartX = this._x;
var panelStartY = this._y;
var panelShake = 0;
var targetShake = 0;
this.onEnterFrame = panelEF;
var allCluesFound = false;
containers._visible = false;
light1.gotoAndStop("holdRed");
light2.gotoAndStop("holdRed");
light3.gotoAndStop("holdRed");
tempOverride = false;
char = _root.camera.scene.char;
if(char.avatar.checkEvent("zombie_solvedWhiteboard"))
{
   allCluesFound = true;
}
if(char.avatar.checkEvent("zombie_usedKeycard") || tempOverride)
{
   if(!char.avatar.checkEvent("zombie_containerRetrieved"))
   {
      keycard.gotoAndStop(2);
      startControlPanel();
   }
   else
   {
      keycard.gotoAndStop(2);
      light1.gotoAndStop("holdGreen");
      light2.gotoAndStop("holdGreen");
      light3.gotoAndStop("holdGreen");
      alert1._visible = true;
      alert1.alert.gotoAndStop(4);
   }
}
manifest.slider.onEnterFrame = function()
{
   if(sliderOn)
   {
      manifestTarget = _ymouse - manifest._y;
      if(manifestTarget < 25)
      {
         manifestTarget = 25;
      }
      if(manifestTarget > 242)
      {
         manifestTarget = 242;
      }
      sliderPercent = (manifestTarget - 25) / 217;
      this._parent.list._y += (listStart - 632 * sliderPercent - this._parent.list._y) * 0.3;
      this._y += (manifestTarget - this._y) * 0.6;
   }
};
bg.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
