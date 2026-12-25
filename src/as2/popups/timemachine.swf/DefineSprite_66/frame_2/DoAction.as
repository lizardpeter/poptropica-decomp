function turnHand()
{
   turn = (targetAngle - angle) / 4;
   if(turn > maxTurn)
   {
      turn = maxTurn;
   }
   else if(turn < -maxTurn)
   {
      turn = -maxTurn;
   }
   angle += turn;
   this._rotation = angle;
   if(Math.abs(targetAngle - angle) < 0.5)
   {
      angle = targetAngle;
      delete this.onEnterFrame;
   }
   else if(Math.abs(targetAngle - angle) < 5 && knob.isDown)
   {
      knob.gotoAndPlay("up");
      setDial();
   }
}
function setDial()
{
   dial.d1.gotoAndStop(1);
   dial.d2.gotoAndStop(1);
   dial.d3.gotoAndStop(1);
   dial.d4.gotoAndStop(1);
   dial.d5.gotoAndStop(1);
   dial.d6.gotoAndStop(1);
   dial.d1.fldDigit.text = digitArray[0];
   dial.d2.fldDigit.text = digitArray[1];
   dial.d3.fldDigit.text = digitArray[2];
   dial.d4.fldDigit.text = digitArray[3];
   dial.d5.fldDigit.text = digitArray[4];
   dial.d6.fldDigit.text = digitArray[5];
}
function startDial()
{
   dial.d1.gotoAndStop(2);
   dial.d2.gotoAndStop(2);
   dial.d3.gotoAndStop(2);
   dial.d4.gotoAndStop(2);
   dial.d5.gotoAndStop(2);
   dial.d6.gotoAndStop(2);
}
stop();
numComplete = 0;
if(_root.camera.scene.char.avatar.checkEvent("returnedSunstone"))
{
   Aztec.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedVase"))
{
   Greece.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedNotebook"))
{
   Renaissance.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedDeclaration"))
{
   Graff.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedPhonograph"))
{
   Edison.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedGoggles"))
{
   Everest.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedSalt"))
{
   Mali.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedMedal"))
{
   Lewis.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedBowl"))
{
   China.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedStatuette"))
{
   France.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkEvent("returnedAmulet"))
{
   Viking.nextFrame();
   numComplete++;
}
if(_root.camera.scene.char.avatar.checkItem(1003))
{
   Present.nextFrame();
}
else if(numComplete == 11)
{
   Present.wait = 0;
   Present.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 10)
      {
         this.wait = 0;
         this.play();
      }
   };
}
switch(_root.desc)
{
   case "Desolation":
      desc = "Future";
      break;
   case "Edison2":
      desc = "Edison";
      break;
   case "Everest2":
      desc = "Everest";
      break;
   case "Everest3":
      desc = "Everest";
      break;
   case "France2":
      desc = "France";
      break;
   case "Future2":
      desc = "Future";
      break;
   case "Graff2":
      desc = "Graff";
      break;
   case "Greece2":
      desc = "Greece";
      break;
   case "Mali2":
      desc = "Mali";
      break;
   case "Lab":
      desc = "Present";
      break;
   case "Party":
      desc = "Present";
      break;
   case "Renaissance2":
      desc = "Renaissance";
      break;
   case "Viking2":
      desc = "Viking";
      break;
   default:
      desc = _root.desc;
      break;
}
angle = this[desc]._rotation;
digits = this[desc].digits;
targetAngle = angle;
turn = 0;
maxTurn = 20;
var digitArray = digits.split(",");
setDial();
hand._rotation = angle;
