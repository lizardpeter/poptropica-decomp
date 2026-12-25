function shipEF()
{
   this._x = shipStartX + randRange(-shipShake, shipShake);
   this._y = shipStartY + shipOffset + randRange(-shipShake, shipShake);
   if(shipShake != targetShake)
   {
      shipShake += (targetShake - shipShake) * 0.05;
   }
   if(acOn)
   {
      if(this.airConditioning._alpha < 100)
      {
         this.airConditioning._alpha += 2;
      }
   }
   else if(this.airConditioning._alpha > 0)
   {
      this.airConditioning._alpha -= 2;
   }
   if(currStage == 1)
   {
      if(ship.rKnob.bText == 4150 && ship.lKnob.bText == 4150)
      {
         stopInstructions();
         stopStage1();
         startStage2();
      }
   }
   _root.trc(this);
}
function startStage1()
{
   ship.rKnob.hit.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   ship.rKnob.hit.onPress = function()
   {
      startKnob(this._parent);
   };
   ship.lKnob.hit.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   ship.lKnob.hit.onPress = function()
   {
      startKnob(this._parent);
   };
   startInstructions();
   startFuelDrop();
   startDust();
}
function stopStage1()
{
   delete ship.rKnob.hit.onRollOver;
   delete ship.rKnob.hit.onPress;
   delete ship.lKnob.hit.onRollOver;
   delete ship.lKnob.hit.onPress;
   ship.onMouseUp();
   ship.rKnob.bText = 4150;
   ship.lKnob.bText = 4150;
   ship.rKnob.readout.bText.text = 4150;
   ship.lKnob.readout.bText.text = 4150;
   ship.rKnob.readout.bText.setTextFormat(fmt);
   ship.lKnob.readout.bText.setTextFormat(fmt);
}
function startStage2()
{
   stopInstructions();
   singleInstruction(120, "Good job, you're doing fine.");
   currStage = 2;
}
function startFuelTank1()
{
   setFuelTank1 = true;
   var _loc3_ = ship.fuelTanks.fuelTankSwitch;
   var tank1Switch = ship.fuelTanks.tank1Switch;
   _loc3_.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   _loc3_.onPress = function()
   {
      this.gotoAndStop(2);
      currentFuelLevel = 100;
      currentMeter = ship.fuelTanks.readout.meter2;
      currentNum = ship.fuelTanks.readout.meter2Text;
      tank1Switch.onRollOver = function()
      {
         _root.useArrow();
         _root.pointer.gotoAndStop("pointer");
      };
      tank1Switch.onPress = function()
      {
         this.gotoAndStop(2);
         this.onPress = function()
         {
            this.toggle.gotoAndStop(1);
            this._parent.readout.meter1._visible = false;
            this._parent.readout.meter1Text._visible = false;
            stopInstructions();
            startStage3();
            shipShake = 15;
            delete this.onRollOver;
            delete this.onPress;
         };
      };
      delete this.onPress;
      delete this.onRollOver;
   };
}
function startStage3()
{
   currStage = 3;
   startInstructions();
   ship.steering.handle.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   ship.steering.handle.onPress = function()
   {
      var hint3 = this._parent._parent.hint3;
      var starField = this._parent._parent._parent.starField;
      var startHintY = hint3._y;
      var startStarFieldY = starField._y;
      var startYMouse = _ymouse;
      var startY = this._y;
      this.onEnterFrame = function()
      {
         this._y = startY + (0 - (startYMouse - _ymouse));
         if(this._y > 0)
         {
            this._y = 0;
         }
         if(this._y < -90)
         {
            this._y = -90;
         }
         hint3._y = startHintY + (this._y - startY);
         this._parent.rocket._rotation = 0 - this._parent.handle._y * 2 - 90;
         this._parent.degrees.text = -this._parent.rocket._rotation + 100;
         this._parent._parent.blueSky._alpha = 100 - (this._parent.degrees.text - 78);
         if(this._parent._parent.blueSky._alpha < 70)
         {
            this._parent._parent.blueSky._alpha = 70;
         }
         starField._y = startStarFieldY + (this._y - startY);
      };
      ship.onMouseUp = function()
      {
         if(ship.steering.degrees.text == 112)
         {
            delete ship.steering.handle.onPress;
            delete ship.steering.handle.onRollOver;
            stopInstructions();
            startStage4();
            fadeBlueSky();
            stopInstructions();
            singleInstruction(240, "Excellent! I am a spectacular judge of talent.");
         }
         delete ship.steering.handle.onEnterFrame;
         delete ship.onRelease;
         delete ship.onMouseUp;
      };
   };
}
function fadeBlueSky()
{
   targetShake = 0;
   ship.blueSky.onEnterFrame = function()
   {
      if(this._alpha > 0)
      {
         this._alpha -= 0.0001;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   ship.dustContainer.onEnterFrame = function()
   {
      if(this._alpha > 0)
      {
         this._alpha--;
      }
      else
      {
         stopDust = true;
      }
   };
   starField.onEnterFrame = function()
   {
      if(this._y < 819)
      {
         this._y += 0.15;
         this._xscale += 0.004;
         this._yscale += 0.004;
      }
   };
}
function startStage4()
{
   currStage = 4;
}
function startFuelTank2()
{
   setFuelTank2 = true;
   var _loc3_ = ship.fuelTanks.tank2Switch;
   _loc3_.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   _loc3_.onPress = function()
   {
      this.gotoAndStop(2);
      this.onPress = function()
      {
         this.toggle.gotoAndStop(1);
         this._parent.readout.meter2._visible = false;
         this._parent.readout.meter2Text._visible = false;
         shipShake = 1;
         stopInstructions();
         startSpaceShow();
         delete this.onRollOver;
         delete this.onPress;
      };
   };
}
function startFuelDrop()
{
   ship.fuelTanks.onEnterFrame = function()
   {
      if(currStage == 1)
      {
         if(this._parent.rKnob.bText == 4150 && this._parent.lKnob.bText == 4150)
         {
            fuelTarget = 0;
            fuelLevelSpeed = 0.03;
         }
         else if(this._parent.rKnob.bText == 4150 || this._parent.lKnob.bText == 4150)
         {
            fuelTarget = 40;
            fuelLevelSpeed = 0.02;
         }
         else
         {
            fuelTarget = 90;
         }
      }
      if(currStage == 2)
      {
         fuelTarget = 0;
         if(currentMeter == ship.fuelTanks.readout.meter1)
         {
            fuelLevelSpeed = 0.1;
         }
         else
         {
            fuelLevelSpeed = 0.01;
         }
         if(currentFuelLevel < 30)
         {
            if(!startStage2Instructions)
            {
               startStage2Instructions = true;
               startInstructions();
            }
         }
         if(currentFuelLevel < 5)
         {
            if(!setFuelTank1)
            {
               startFuelTank1();
            }
            fuelLevelSpeed = 0.01;
            currentMeter.gotoAndStop(2);
            currentNum.textColor = 16761261;
         }
      }
      if(currStage == 3)
      {
         fuelTarget = 0;
         fuelLevelSpeed = 0.02;
         if(currentFuelLevel < 5)
         {
            fuelLevelSpeed = 0.01;
            currentMeter.gotoAndStop(2);
            currentNum.textColor = 16761261;
         }
      }
      if(currStage == 4)
      {
         fuelTarget = 0;
         fuelLevelSpeed = 0.15;
         if(currentFuelLevel < 30)
         {
            if(!startStage4Instructions)
            {
               startStage4Instructions = true;
               startFuelTank2();
               startInstructions();
            }
         }
         if(currentFuelLevel < 5)
         {
            fuelLevelSpeed = 0.01;
            currentMeter.gotoAndStop(2);
            currentNum.textColor = 16761261;
         }
      }
      if(currentFuelLevel > fuelTarget)
      {
         currentFuelLevel -= fuelLevelSpeed;
      }
      currentMeter._height = currentFuelLevel / 100 * 62;
      currentNum.text = Math.ceil(currentFuelLevel);
      currentNum._y = currentMeter._y - currentMeter._height - 24;
   };
}
function startKnob(k)
{
   var currY = _ymouse;
   k.onEnterFrame = function()
   {
      if(_ymouse < currY)
      {
         if(this.knob._currentframe > 1)
         {
            this.knob.prevFrame();
         }
         else
         {
            this.knob.gotoAndStop(this.knob._totalframes);
         }
         this.bText += 10;
      }
      else if(_ymouse > currY)
      {
         if(this.knob._currentframe < this.knob._totalframes)
         {
            this.knob.nextFrame();
         }
         else
         {
            this.knob.gotoAndStop(1);
         }
         this.bText -= 10;
      }
      currY = _ymouse;
      this.readout.bText.text = this.bText;
      this.readout.bText.setTextFormat(fmt);
   };
   ship.onMouseUp = function()
   {
      delete k.onEnterFrame;
      delete ship.onMouseUp;
   };
}
function startSpaceShow()
{
   delete starField.onEnterFrame;
   ship.blueSky._visible = false;
   var wait = 0;
   this.onEnterFrame = function()
   {
      ship._xscale += 3;
      ship._yscale += 3;
      shipOffset += 4;
      wait++;
      if(wait > 90)
      {
         this.onEnterFrame = function()
         {
            if(Math.abs(767 - starField._x) > 5 || Math.abs(814 - starField._y) > 5)
            {
               starField._x += (767 - starField._x) * 0.02;
               starField._y += (814 - starField._y) * 0.02;
            }
            else
            {
               this.onEnterFrame = function()
               {
                  if(Math.abs(-124 - starField._x) > 5 || Math.abs(703 - starField._y) > 5)
                  {
                     starField._x += (-124 - starField._x) * 0.02;
                     starField._y += (703 - starField._y) * 0.02;
                  }
                  else
                  {
                     starField.comet._alpha = 100;
                     starField.comet.gotoAndPlay(2);
                     _root.camera.scene.radioSquak("Space truly is beautiful...");
                     wait = 0;
                     this.onEnterFrame = function()
                     {
                        wait++;
                        if(wait > 90)
                        {
                           startFinalDialog();
                        }
                     };
                  }
               };
            }
         };
      }
   };
}
function startFinalDialog()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      starField._x++;
      wait++;
      if(wait > 120)
      {
         _root.camera.scene.radioSquak("Welcome to space! Let's get down to business.");
         wait = 0;
         this.onEnterFrame = function()
         {
            starField._x++;
            wait++;
            if(wait > 170)
            {
               _root.camera.scene.radioSquak("We've lost contact with an astronaut named Commander Salerno, who was stationed on the moon base. Your mission is to find her and bring her home. I warn you that she is...");
               wait = 0;
               this.onEnterFrame = function()
               {
                  starField._x++;
                  wait++;
                  if(wait == 250)
                  {
                     sendAsteroid();
                  }
               };
            }
         };
      }
   };
}
function sendAsteroid()
{
   shipShake = 15;
   ship.asteroid.play();
   var wait = 0;
   this.onEnterFrame = function()
   {
      ship._xscale += (100 - ship._xscale) * 0.2;
      ship._yscale += (100 - ship._yscale) * 0.2;
      shipOffset += -shipOffset * 0.2;
      wait++;
      if(wait > 60)
      {
         _root.camera.scene.radioSquak("Asteroids! Don't let them destroy the ship!");
         wait = 0;
         this.onEnterFrame = function()
         {
            ship._xscale += (100 - ship._xscale) * 0.2;
            ship._yscale += (100 - ship._yscale) * 0.2;
            shipOffset += -shipOffset * 0.2;
            wait++;
            if(wait > 150)
            {
               _root.popup("Moon/asteroidField.swf", true, false, true);
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function singleInstruction(w, d) /*: 5 4 3 */
{
   var waitTarget = w;
   var dialog = d;
   var wait = 0;
   ship.toolbox.onEnterFrame = function()
   {
      wait++;
      if(wait > waitTarget)
      {
         _root.camera.scene.radioSquak(dialog);
         delete this.onEnterFrame;
      }
   };
}
function startInstructions()
{
   var wait = 0;
   var waitTarget = 120;
   var currDialogNum = 0;
   var dialogArray = [];
   var currHint;
   switch(currStage)
   {
      case 1:
         currHint = ship.hint1;
         dialogArray[0] = "Those booster rockets need to be adjusted. Set each to 4,150 pounds of thrust.";
         dialogArray[1] = "You've got to adjust those booster rockets. Turn the knob on the side of each booster rocket control. Set each to 4,150 pounds of thrust.";
         break;
      case 2:
         currHint = ship.hint2;
         dialogArray[0] = "Fuel Tank 1 is running low. When it reaches 5%, activate Fuel Tank 2 and release Fuel Tank 1.";
         dialogArray[1] = "When Fuel Tank 1 is at 5%, switch fuel tanks and then flip the switch for Fuel Tank 1 to release it.";
         break;
      case 3:
         currHint = ship.hint3;
         dialogArray[0] = "Now, to clear Earth's atmosphere, use the steering mechanism to adjust your angle. Push it in or pull it back until you're flying at 112 degrees.";
         dialogArray[1] = "Push in or pull back the steering mechanism until you're flying at 112 degrees.";
         break;
      case 4:
         currHint = ship.hint4;
         dialogArray[0] = "Now, just release the second fuel tank and enjoy the view. ";
         dialogArray[1] = "Now, just release the second fuel tank and enjoy the view. ";
         break;
   }
   ship.toolbox.onEnterFrame = function()
   {
      wait++;
      if(wait > waitTarget)
      {
         _root.camera.scene.radioSquak(dialogArray[currDialogNum]);
         currHint.play();
         wait = 0;
         waitTarget = randRange(300, 450);
         if(currDialogNum < dialogArray.length - 1)
         {
            currDialogNum++;
         }
         else
         {
            currDialogNum = 0;
         }
      }
   };
}
function stopInstructions()
{
   delete ship.toolbox.onEnterFrame;
}
function setupClouds()
{
   ship.blueSky.attachMovie("cloud", "cloud1", ship.blueSky.getNextHighestDepth());
   ship.blueSky.attachMovie("cloud", "cloud2", ship.blueSky.getNextHighestDepth());
   ship.blueSky.attachMovie("cloud", "cloud3", ship.blueSky.getNextHighestDepth());
   var cloud1 = ship.blueSky.cloud1;
   var cloud2 = ship.blueSky.cloud2;
   var cloud3 = ship.blueSky.cloud3;
   cloud1._alpha = ship.blueSky.cloud2._alpha = ship.blueSky.cloud3._alpha = 68;
   cloud1._x = randRange(0, 780);
   cloud1._y = randRange(0, 500);
   cloud2._x = randRange(0, 780);
   cloud2._y = randRange(0, 500);
   cloud3._x = randRange(0, 780);
   cloud3._y = randRange(0, 500);
   cloud1._rotation = randRange(0, 360);
   cloud2._rotation = randRange(0, 360);
   cloud3._rotation = randRange(0, 360);
   cloud1._xscale = cloud1._yscale = 25;
   cloud2._xscale = cloud2._yscale = 25;
   cloud3._xscale = cloud3._yscale = 25;
   ship.blueSky.onEnterFrame = function()
   {
      this.cloud1._xscale = this.cloud1._yscale = 25 + (100 - currentFuelLevel);
      this.cloud2._xscale = this.cloud2._yscale = 25 + (100 - currentFuelLevel);
      this.cloud3._xscale = this.cloud3._yscale = 25 + (100 - currentFuelLevel);
      if(cloud1._xscale > 75)
      {
         cloud1._alpha -= 0.001;
         cloud2._alpha -= 0.001;
         cloud3._alpha -= 0.001;
      }
      if(cloud1._alpha == 0)
      {
         delete this.onEnterFrame;
      }
   };
}
function startDust() /*: 3 */
{
   var counter = 0;
   var dustNum = 0;
   var totalDust = 100;
   ship.dustContainer.onEnterFrame = function()
   {
      if(counter % 2 == 0)
      {
         if(dustNum < totalDust)
         {
            ship.dustContainer.attachMovie("dust", "dust" + dustNum, ship.dustContainer.getNextHighestDepth());
            _loc2_ = ship.dustContainer["dust" + dustNum];
            _loc2_._x = randRange(0, 640);
            _loc2_._y = randRange(100, 200);
            _loc2_.growSpeed = randRange(3, 7);
            _loc2_._xscale = _loc2_._yscale = 0;
            _loc2_.onEnterFrame = dustEF;
            dustNum++;
         }
         else
         {
            delete this.onEnterFrame;
         }
      }
      counter++;
   };
}
function dustEF()
{
   var _loc2_ = 150 - this._y;
   this._xscale += this.growSpeed;
   this._yscale += this.growSpeed;
   this._y -= _loc2_ / 7;
   if(this._xscale > 200 || _loc2_ > 120)
   {
      this._xscale = this._yscale = 0;
      this._x = randRange(0, 640);
      this._y = randRange(0, 480);
   }
   if(stopDust)
   {
      delete this.onEnterFrame;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var shipStartX = ship._x;
var shipStartY = ship._y;
var acOn = false;
var fmt = ship.rKnob.readout.bText.getTextFormat();
var currStage = 1;
var fuelLevelSpeed = 0.01;
var fuelTarget = 90;
var currentFuelLevel = 100;
var currentMeter = ship.fuelTanks.readout.meter1;
var currentNum = ship.fuelTanks.readout.meter1Text;
var setFuelTank1 = false;
var setFuelTank2 = false;
var startStage2Instructions = false;
var startStage4Instructions = false;
var stopDust = false;
var shipShake = 2;
var targetShake = 2;
ship.fuelTanks.tank1Switch.toggle.gotoAndStop(2);
ship.fuelTanks.tank2Switch.toggle.gotoAndStop(2);
ship.steering.rocket._rotation = 0 - ship.steering.handle._y * 2 - 90;
ship.rKnob.bText = 3200;
ship.lKnob.bText = 4850;
ship.onEnterFrame = shipEF;
startStage1();
var shipOffset = 0;
setupClouds();
ship.wiperSwitch.onRollOver = _root.useArrow;
ship.acSwitch.onRollOver = _root.useArrow;
ship.moraleButton.onRollOver = _root.useArrow;
ship.rabbitFoot.onRollOver = _root.useArrow;
ship.wiperSwitch.onPress = function()
{
   ship.wipers.play();
};
ship.acSwitch.onPress = function()
{
   if(acOn)
   {
      ship.acSwitch.gotoAndStop(1);
      acOn = false;
   }
   else
   {
      ship.acSwitch.gotoAndStop(2);
      acOn = true;
   }
};
ship.moraleButton.onPress = function()
{
   ship.bobble.play();
};
ship.rabbitFoot.onPress = function()
{
   ship.rabbitFoot.play();
};
ship.console.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
