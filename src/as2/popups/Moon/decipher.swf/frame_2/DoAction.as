function SetLetter($mc, $letter) /*: 3 2 1 */
{
   for(instance in lettersMC)
   {
      if(lettersMC[instance] != $mc && lettersMC[instance].letter.text == $letter)
      {
         lettersMC[instance].letter.text = "";
      }
   }
   for(instance in code["code" + cipher])
   {
      if(instance != $mc._name)
      {
         for(letterMC in code["code" + cipher][instance])
         {
            trace(letterMC + " :: " + code["code" + cipher][instance][letterMC].letter.text + " vs " + $letter);
            if(code["code" + cipher][instance][letterMC].letter.text == $letter)
            {
               code["code" + cipher][instance][letterMC].letter.text = "";
            }
         }
      }
   }
   for(instance in code["code" + cipher][$mc._name])
   {
      code["code" + cipher][$mc._name][instance].letter.text = $letter;
   }
   CheckIfDeciphered();
}
function ResetLetters()
{
   for(letterInstance in code["code" + cipher])
   {
      for(instance in code["code" + cipher][letterInstance])
      {
         code["code" + cipher][letterInstance][instance].letter.text = "";
      }
   }
   for(instance in lettersMC)
   {
      lettersMC[instance].letter.text = "";
   }
}
function CheckIfDeciphered()
{
   var _loc2_ = true;
   for(instance in code["code" + cipher])
   {
      for(letterMC in code["code" + cipher][instance])
      {
         if(code["code" + cipher][instance][letterMC].letter.text != instance.toUpperCase())
         {
            _loc2_ = false;
         }
      }
   }
   if(_loc2_ == true)
   {
      trace("DECIPHERED!!");
      if(!_root.camera.scene["code" + cipher + "deciphered"])
      {
         _root.camera.scene["code" + cipher + "deciphered"] = true;
         _root.camera.scene.Deciphered(cipher);
         _root.closePopup();
      }
   }
}
function PausePrinter()
{
   paper.stop();
   if(!_root.camera.scene.code1deciphered && showedPlayer == false && !_root.camera.scene.char.avatar.checkEvent("moon_alienCodeDeciphered"))
   {
      freezeControls = true;
      _root.dContainer._visible = true;
      _root.camera.scene.radioSquak("Okay the code is printed out, let me show you how to decipher it.");
      rrNum = 0;
   }
}
function WriteNeedle() /*: 3 */
{
   if(!settle)
   {
      paper.stop();
      code.stop();
      com.greensock.TweenLite.to(printerHead, (random(20) + 15) / 100, {frame: random(99) + 1, onComplete: ContinuePrint});
   }
}
function ContinuePrint()
{
   if(c >= 3)
   {
      c = 0;
      paper.play();
      code.play();
      _global.setTimeout(Delegate.create(this, WriteNeedle), 700);
   }
   else
   {
      c++;
      WriteNeedle();
   }
}
function SettleNeedle()
{
   settle = true;
   paper.play();
   code.play();
   com.greensock.TweenLite.killTweensOf(printerHead);
}
function radioOver() /*: 5 */
{
   _root.trc("#radioOver called");
   _root.dContainer._visible = false;
   switch(rrNum)
   {
      case 0:
         _root.dContainer._visible = true;
         _root.camera.scene.radioSquak("The letters on the slide rule are in pattern based on the frequency the message came in on.");
         rrNum++;
         break;
      case 1:
         _root.dContainer._visible = true;
         _root.camera.scene.radioSquak("First you choose a letter on the slide rule, for instance '" + helpLetters[helpIndex] + "'.");
         rrNum++;
         break;
      case 2:
         slide.play();
         com.greensock.TweenLite.to(slide, 2, {_x: sliderMin + IndexOf(helpLetters[helpIndex]) * sliderSeg, onComplete: Reveal});
         rrNum++;
         break;
      case 3:
         segNum = Math.round((slide._x - sliderMin) / sliderSeg);
         lettersMC.helpArrow._visible = true;
         com.greensock.TweenLite.to(lettersMC.helpArrow, 2, {_x: lettersMC[letters[segNum]]._x + 20, _y: lettersMC[letters[segNum]]._y + 25, onComplete: FinishHelp});
         rrNum++;
         break;
      case 4:
         _root.dContainer._visible = true;
         _root.camera.scene.radioSquak("Okay, give it a try.  If you need help, click on the help button on the printer to get my attention.");
         freezeControls = false;
         rrNum++;
         break;
   }
}
function Reveal()
{
   segNum = Math.round((slide._x - sliderMin) / sliderSeg);
   showingPlayer = true;
   _root.dContainer._visible = true;
   _root.camera.scene.radioSquak("Then click on a space in the cipher pattern to reveal a possible place where '" + helpLetters[helpIndex] + "' is in the message.");
   showedPlayer = true;
}
function FinishHelp()
{
   helpIndex++;
   freezeControls = false;
   lettersMC[letters[segNum]].onRelease();
   lettersMC.helpArrow._visible = false;
   lettersMC.helpArrow._x = 350;
   lettersMC.helpArrow._y = 20;
   _root.dContainer._visible = true;
   _root.camera.scene.radioSquak("Arranging the letters on the cipher in an elementary pattern should reveal the message.");
}
function IndexOf($letter)
{
   for(var _loc1_ = 0; _loc1_ < letters.length; _loc1_++)
   {
      if(letters[_loc1_] == $letter)
      {
         return _loc1_;
      }
   }
   return 0;
}
com.greensock.plugins.TweenPlugin.activate([com.greensock.plugins.FramePlugin]);
var c = 0;
var settle = false;
var cipher = 1;
var letters = ["e", "t", "a", "i", "n", "o", "s", "r", "l", "d", "h", "c", "u", "m", "f", "p", "y", "g", "w", "v", "b", "k", "x", "j", "q", "z"];
var helpLetters = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"];
var sliderMin = 65;
var sliderMax = 450;
var sliderSeg = (sliderMax - sliderMin) / 26;
var showingPlayer = false;
var showedPlayer = false;
var rrNum = 0;
var freezeControls = false;
var segNum = Math.round((slide._x - sliderMin) / sliderSeg);
var letterTXT;
var helpIndex = 0;
lettersMC.helpArrow._visible = false;
_root.camera.scene._eventManager.removeAll(_root.camera.scene.radioPopup, "RadioDialog");
_root.camera.scene._eventManager.add(_root.camera.scene.radioPopup, "RadioDialog", "Complete", Delegate.create(this, radioOver));
if(!_root.camera.scene.code1deciphered)
{
   cipher = 1;
   _root.dContainer._visible = true;
   _root.camera.scene.radioSquak("Let's print out the first transmission.");
   rrNum = 99;
}
else if(!_root.camera.scene.code2deciphered)
{
   cipher = 2;
   _root.dContainer._visible = true;
   _root.camera.scene.radioSquak("Let's print out the second transmission.");
   rrNum = 99;
}
else if(!_root.camera.scene.code3deciphered)
{
   cipher = 3;
   _root.dContainer._visible = true;
   _root.camera.scene.radioSquak("Let's print out the third transmission.");
   rrNum = 99;
}
else if(!_root.camera.scene.code4deciphered)
{
   cipher = 4;
   _root.dContainer._visible = true;
   _root.camera.scene.radioSquak("Let's print out the fourth transmission.");
   rrNum = 99;
}
code.gotoAndPlay("cipher" + cipher);
slide.onPress = function()
{
   if(freezeControls == false)
   {
      this.startDrag(false, sliderMin, 428, sliderMax, 428);
   }
};
slide.onRelease = function()
{
   this.stopDrag();
   segNum = Math.round((slide._x - sliderMin) / sliderSeg);
};
slide.onReleaseOutside = function()
{
   this.stopDrag();
   segNum = Math.round((slide._x - sliderMin) / sliderSeg);
};
controls.button_help.onRelease = function()
{
   if(freezeControls == false)
   {
      freezeControls = true;
      _root.dContainer._visible = true;
      _root.camera.scene.radioSquak("Here let me show you how.");
      rrNum = 0;
   }
};
controls.button_clear.onRelease = function()
{
   ResetLetters();
};
for(instance in lettersMC)
{
   lettersMC[instance].letter.text = "";
   lettersMC[instance].onRelease = function()
   {
      if(freezeControls == false)
      {
         delete this.onRollOver;
         delete this.onRollOut;
         letterTXT = letters[segNum];
         this.letter.text = letterTXT.toUpperCase();
         SetLetter(this, letterTXT.toUpperCase());
      }
   };
}
ResetLetters();
