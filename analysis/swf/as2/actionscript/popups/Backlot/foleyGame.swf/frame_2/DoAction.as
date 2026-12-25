function setupButtons()
{
   var _loc0_;
   switch(currentMovie)
   {
      case 1:
         var _temp_3 = balloonBtn;
         var _temp_2 = thunderBtn;
         var _temp_1 = splashBtn;
         rainBtn.onPress = _loc0_ = btnPress;
         _temp_1.onPress = _loc0_;
         _temp_2.onPress = _loc0_;
         _temp_3.onPress = _loc0_;
         setBrightness(balloonBtn,levelOn);
         setBrightness(thunderBtn,levelOn);
         setBrightness(thunderBack,levelOn);
         setBrightness(splashBtn,levelOn);
         setBrightness(rainBtn,levelOn);
         balloonBtn.isOn = true;
         thunderBtn.isOn = true;
         splashBtn.isOn = true;
         rainBtn.isOn = true;
         break;
      case 2:
         var _temp_6 = bearBtn;
         var _temp_5 = flareBtn;
         var _temp_4 = ghostBtn;
         platesBtn.onPress = _loc0_ = btnPress;
         _temp_4.onPress = _loc0_;
         _temp_5.onPress = _loc0_;
         _temp_6.onPress = _loc0_;
         setBrightness(bearBtn,levelOn);
         setBrightness(flareBtn,levelOn);
         setBrightness(ghostBtn,levelOn);
         setBrightness(platesBtn,levelOn);
         bearBtn.isOn = true;
         flareBtn.isOn = true;
         ghostBtn.isOn = true;
         platesBtn.isOn = true;
         break;
      case 3:
         var _temp_9 = buffaloBtn;
         var _temp_8 = trainBtn;
         var _temp_7 = clopBtn;
         kickBtn.onPress = _loc0_ = btnPress;
         _temp_7.onPress = _loc0_;
         _temp_8.onPress = _loc0_;
         _temp_9.onPress = _loc0_;
         setBrightness(buffaloBtn,levelOn);
         setBrightness(trainBtn,levelOn);
         setBrightness(clopBtn,levelOn);
         setBrightness(kickBtn,levelOn);
         buffaloBtn.isOn = true;
         trainBtn.isOn = true;
         clopBtn.isOn = true;
         kickBtn.isOn = true;
         break;
      case 4:
         var _temp_12 = gorillaBtn;
         var _temp_11 = windBtn;
         var _temp_10 = fanBtn;
         stompBtn.onPress = _loc0_ = btnPress;
         _temp_10.onPress = _loc0_;
         _temp_11.onPress = _loc0_;
         _temp_12.onPress = _loc0_;
         setBrightness(gorillaBtn,levelOn);
         setBrightness(windBtn,levelOn);
         setBrightness(fanBtn,levelOn);
         setBrightness(stompBtn,levelOn);
         gorillaBtn.isOn = true;
         windBtn.isOn = true;
         fanBtn.isOn = true;
         stompBtn.isOn = true;
      default:
         return;
   }
}
function setupNextMovie()
{
   correctSounds = 0;
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 120)
      {
         delete this.onEnterFrame;
         setupMovie();
      }
   };
}
function setupMovie()
{
   correctSounds = 0;
   soundIndicator._visible = false;
   smMovie._visible = false;
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete this.onEnterFrame;
         setupButtons();
         startMovie();
      }
   };
}
function startMovie()
{
   smMovie._visible = true;
   if(_root.camera.scene)
   {
      smMovie.loadMovie("popups/Backlot/foleyMovie" + currentMovie + ".swf");
   }
   else
   {
      smMovie.loadMovie("foleyMovie" + currentMovie + ".swf");
   }
   this.onEnterFrame = checkMovie;
}
function checkMovie()
{
   if(smMovie.activeTarget != undefined)
   {
      if(smMovie.activeTarget != "")
      {
         if(!answered)
         {
            soundIndicator._visible = true;
            soundIndicator.play();
         }
         else
         {
            soundIndicator._visible = false;
         }
      }
      else
      {
         answered = false;
         soundIndicator._visible = false;
      }
      if(smMovie._currentframe == smMovie._totalframes)
      {
         if(correctSounds != 4)
         {
            missedSounds();
         }
      }
   }
}
function playGood()
{
   good.gotoAndPlay(2);
}
function playNotGood()
{
   notGood.gotoAndPlay(2);
}
function correctAnswer()
{
   answered = true;
   playGood();
   if(correctSounds < 3)
   {
      correctSounds++;
   }
   else
   {
      delete this.onEnterFrame;
      if(currentMovie < 4)
      {
         currentMovie++;
         setupNextMovie();
      }
      else
      {
         soundIndicator._visible = false;
         winGame();
      }
   }
}
function incorrectAnswer()
{
   incorrectMessage = 1;
   correctSounds = 0;
   playNotGood();
   resetMovie();
}
function waitForIndicator()
{
   incorrectMessage = 2;
   correctSounds = 0;
   playNotGood();
   resetMovie();
}
function missedSounds()
{
   incorrectMessage = 3;
   correctSounds = 0;
   playNotGood();
   resetMovie();
}
function resetMovie()
{
   correctSounds = 0;
   smMovie.stop();
   checkButtons();
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete this.onEnterFrame;
         setupMovie();
      }
   };
}
function checkButtons()
{
   var wait = 0;
   bg.onEnterFrame = function()
   {
      wait++;
      var _loc1_;
      if(wait > 45)
      {
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            if(buttonArray[_loc1_]._currentframe != 1)
            {
               buttonArray[_loc1_].gotoAndStop(1);
            }
            _loc1_ = _loc1_ + 1;
         }
         delete bg.onEnterFrame;
      }
   };
}
function winGame()
{
   var wait = 0;
   _root.camera.scene.char.avatar.completeEvent("backlot_completedFoley");
   _root.popupClose.btnClose._visible = false;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete this.onEnterFrame;
         winScreen._visible = true;
         closePopup();
         smMovie.stop();
      }
   };
}
function closePopup()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 120)
      {
         _root.closePopup();
         delete this.onEnterFrame();
      }
   };
}
function btnPress()
{
   this.gotoAndPlay(2);
   this.isOn = false;
   delete this.onPress;
   switch(this)
   {
      case balloonBtn:
         if(smMovie.activeTarget == "balloon")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case splashBtn:
         if(smMovie.activeTarget == "splash")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case thunderBtn:
         if(smMovie.activeTarget == "thunder")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case rainBtn:
         if(smMovie.activeTarget == "rain")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case bearBtn:
         if(smMovie.activeTarget == "bear")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case ghostBtn:
         if(smMovie.activeTarget == "ghost")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case platesBtn:
         trace(smMovie.activeTarget);
         if(smMovie.activeTarget == "plates")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case flareBtn:
         if(smMovie.activeTarget == "flare")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case clopBtn:
         if(smMovie.activeTarget == "clop")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case kickBtn:
         if(smMovie.activeTarget == "kick")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case buffaloBtn:
         if(smMovie.activeTarget == "buffalo")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case trainBtn:
         if(smMovie.activeTarget == "train")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case gorillaBtn:
         if(smMovie.activeTarget == "gorilla")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case windBtn:
         if(smMovie.activeTarget == "wind")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case fanBtn:
         if(smMovie.activeTarget == "fan")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
         break;
      case stompBtn:
         if(smMovie.activeTarget == "stomp")
         {
            correctAnswer();
         }
         else if(smMovie.activeTarget == "")
         {
            waitForIndicator();
         }
         else
         {
            incorrectAnswer();
         }
      default:
         return;
   }
}
function buttonOnRollOver()
{
   if(this.isOn)
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   }
}
function setBrightness(btn, level)
{
   var _loc3_ = [1,0,0,0,level,0,1,0,0,level,0,0,1,0,level,0,0,0,1,0];
   var _loc2_ = new flash.filters.ColorMatrixFilter(_loc3_);
   btn.filters = [_loc2_];
}
var currentMovie = 1;
var correctSounds = 0;
var levelOff = -150;
var levelOn = 0;
var answered = false;
var incorrectMessage = 1;
var buttonArray = [balloonBtn,thunderBtn,splashBtn,rainBtn,bearBtn,flareBtn,ghostBtn,platesBtn,buffaloBtn,trainBtn,clopBtn,kickBtn,gorillaBtn,windBtn,fanBtn,stompBtn];
soundIndicator._visible = false;
winScreen._visible = false;
startInstructions.btnStart.onPress = function()
{
   delete startInstructions.btnStart.onPress;
   startInstructions._visible = false;
   setupMovie();
};
balloonBtn.onRollOver = thunderBtn.onRollOver = splashBtn.onRollOver = rainBtn.onRollOver = bearBtn.onRollOver = flareBtn.onRollOver = ghostBtn.onRollOver = platesBtn.onRollOver = buffaloBtn.onRollOver = trainBtn.onRollOver = clopBtn.onRollOver = kickBtn.onRollOver = gorillaBtn.onRollOver = windBtn.onRollOver = fanBtn.onRollOver = stompBtn.onRollOver = buttonOnRollOver;
startInstructions.btnStart.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
bg.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
