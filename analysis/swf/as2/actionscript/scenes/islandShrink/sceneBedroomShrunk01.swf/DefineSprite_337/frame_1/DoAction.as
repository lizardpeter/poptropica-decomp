function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car",getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   setLamp();
   setLaptop();
   if(char.avatar.checkEvent("shrink_enteredPassword"))
   {
      unlockLaptop();
   }
   setDial();
   if(char.avatar.checkEvent("shrink_pushedBookDown"))
   {
      setRamp();
   }
   else
   {
      setBook();
   }
   setMicroscope();
   setNecklace();
   setDiary();
   if(char.avatar.checkEvent("shrink_usedDiaryKey"))
   {
      openDiary();
   }
   if(char.avatar.checkEvent("shrink_usedDiaryPage"))
   {
      setDiaryPage();
   }
   else
   {
      diaryPage._alpha = 0;
   }
   if(char.avatar.checkEvent("shrink_usedBlankPaper") && !char.avatar.checkEvent("shrink_readBlankPaper"))
   {
      setBlankPaper();
   }
   else
   {
      blankPaper._visible = false;
   }
   if(char.avatar.FunBrain_so.data.ShrinkCarScene == _root.desc)
   {
      setRampJump();
   }
}
function init2()
{
}
function setLamp()
{
   platformPos = lamp.lamp1.lamp2.platformPos;
   platformPos.coordinates = new Object();
   lampIsOn = false;
   lamp.lamp1.lamp2.lampHeadOnVector._visible = false;
   lamp.lamp1.lamp2.switchHit.onRollOver = _root.useArrow;
   lamp.lamp1.lamp2.switchHit.onRelease = function()
   {
      char.clickClipTarget(lampPlatform);
   };
   lampPlatform.targetFunction = function()
   {
      if(lampIsOn)
      {
         lamp.lamp1.lamp2.lampHeadOnVector._visible = false;
         lamp.lamp1.lamp2.lampHeadOffVector._visible = true;
      }
      else
      {
         lamp.lamp1.lamp2.lampHeadOnVector._visible = true;
         lamp.lamp1.lamp2.lampHeadOffVector._visible = false;
      }
      lampIsOn = !lampIsOn;
   };
   lampPlatform.t = 0;
   lampPlatform.lastVY = 0;
   lampPlatform.vy = 0;
   lampPlatform.speed = 0;
   lampPlatform.onEnterFrame = function()
   {
      if(this._y > 1250)
      {
         lampIsDown = true;
         delete this.onEnterFrame;
         this.speed = 0;
         return undefined;
      }
      if(char.currentHit == this)
      {
         if(this.charOff)
         {
            this.charOff = false;
            this.vy = 5;
         }
         else
         {
            this.vy *= 0.9;
         }
      }
      else
      {
         this.charOff = true;
         this.vy = 0;
         this.speed = 0;
      }
      lamp.lamp1.lamp2._rotation += this.vy / 4.2;
      platformPos.coordinates.x = 0;
      platformPos.coordinates.y = 0;
      platformPos.localToGlobal(platformPos.coordinates);
      this._x = platformPos.coordinates.x - _root.camera._x - _root._x;
      this._y = platformPos.coordinates.y - _root.camera._y - _root._y;
      this._rotation = lamp._rotation + lamp.lamp1._rotation + lamp.lamp1.lamp2._rotation;
   };
}
function setBook()
{
   bookRamp._visible = false;
   bookRampPlatform.id = null;
   bookWall.onEnterFrame = function()
   {
      if(char.currentWallHit == this && char.pushLeft)
      {
         this._x = book._x = bookPlatform._x -= 1;
         if(this._x < 420)
         {
            this.id = null;
            char.currentWallHit = null;
            delete this.onEnterFrame;
            dropBook();
         }
      }
   };
}
function dropBook()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   book.vr = 0;
   book.vy = 0;
   book.onEnterFrame = function()
   {
      this.vr += -0.1;
      this._rotation += this.vr;
      if(this._rotation < -45)
      {
         this.vy += 1;
      }
      else if(this._rotation < -10)
      {
         this.vy += 0.1;
      }
      this._x += (- this.vy) / 10;
      this._y += this.vy;
      if(this._y > baseGround)
      {
         delete this.onEnterFrame;
         char.avatar.completeEvent("shrink_pushedBookDown");
         setRamp();
         _root.takeClick._visible = false;
      }
   };
}
function setRamp()
{
   book._visible = false;
   bookPlatform.id = null;
   bookWall.id = null;
   bookRamp._visible = true;
   bookRampPlatform.id = "hit";
}
function setLaptop()
{
   keyboardHint._visible = false;
   thumbDrive._visible = false;
   uploading._visible = false;
   fldLogin._visible = false;
   loginBox._visible = false;
   btnLogin._visible = false;
   btnLogin.onRollOver = _root.useArrow;
   btnLogin.onRelease = function()
   {
      pressEnter();
   };
   laptopHit.onRollOver = _root.useArrow;
   laptopHit.onRelease = function()
   {
      char.clickClipTarget(keyboardPlatform);
   };
   keyboardPlatform.targetFunction = startLogin;
   i = 1;
   while(i <= 8)
   {
      curKey = this["key" + i];
      curKey.onEnterFrame = keyCheck;
      i++;
   }
}
function unlockLaptop()
{
   unlockedLaptop = true;
   keyboardPlatform.targetFunction = function()
   {
      _root.popup("Shrink/email.swf",true,true);
      if(tryingThumbDrive)
      {
         tryingThumbDrive = false;
         _root.closePopupFunction = function()
         {
            delete _root.closePopupFunction;
            char.clickClipTarget(thumbDriveTarget);
         };
      }
   };
}
function keyCheck()
{
   if(char.vSpeed >= 0 && Math.abs(this._x - char._x) < 30 && Math.abs(this._y - 15 - char._y) < 20)
   {
      this.targetY = 12;
   }
   else
   {
      this.targetY = 0;
   }
   this.keyClip._y += (this.targetY - this.keyClip._y) / 4;
}
function startLogin()
{
   showHint();
   fldLogin._visible = true;
   loginBox._visible = true;
   btnLogin._visible = true;
   loginBox.gotoAndStop(1);
   fldLogin.text = "";
   Selection.setFocus("fldLogin");
   enterListener.onKeyDown = function()
   {
      if(Key.isDown(13))
      {
         pressEnter();
         delete this.onKeyDown;
      }
   };
   laptopHit.onEnterFrame = function()
   {
      if(char.mouseFollow)
      {
         delete this.onEnterFrame;
         fldLogin._visible = false;
         loginBox._visible = false;
         btnLogin._visible = false;
         Selection.setFocus(null);
         delete enterListener.onKeyDown;
         keyboardHint.wait = 120;
      }
   };
}
function showHint()
{
   keyboardHint._visible = true;
   keyboardHint._alpha = 100;
   keyboardHint._xscale = keyboardHint._yscale = 0;
   keyboardHint.wait = 0;
   keyboardHint.onEnterFrame = function()
   {
      this._x = - _root.camera._x + 10;
      this._y = - _root.camera._y + 10;
      this._xscale = this._yscale += (100 - this._xscale) / 3;
      this.wait++;
      if(this.wait > 120)
      {
         this._alpha -= 3;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      }
   };
}
function pressEnter()
{
   keyboardHint.wait = 120;
   passCheck = fldLogin.text;
   passCheck = formatPassword(passCheck);
   if(passCheck == "m4r13cur13")
   {
      char.avatar.completeEvent("shrink_enteredPassword");
      fldLogin.text = "";
      loginBox._visible = false;
      unlockLaptop();
      keyboardPlatform.targetFunction();
   }
   else if(passCheck == "mariecurie")
   {
      loginBox.play();
      fldLogin.text = "";
      _root.manualSay(char,"Hmm... I think I got the\nname right. Maybe there\'s\nanother clue I\'m missing.");
   }
   else
   {
      loginBox.play();
      fldLogin.text = "";
   }
   btnLogin._visible = false;
   Selection.setFocus(null);
   char.clickTarget(char._x,char._y);
}
function formatPassword(pass)
{
   formattedPassword = "";
   i = 0;
   while(i < pass.length)
   {
      curChar = pass.charAt(i);
      if(curChar != " ")
      {
         if(curChar == "M")
         {
            formattedPassword += "m";
         }
         else if(curChar == "A")
         {
            formattedPassword += "a";
         }
         else if(curChar == "R")
         {
            formattedPassword += "r";
         }
         else if(curChar == "I")
         {
            formattedPassword += "i";
         }
         else if(curChar == "E")
         {
            formattedPassword += "e";
         }
         else if(curChar == "C")
         {
            formattedPassword += "c";
         }
         else if(curChar == "U")
         {
            formattedPassword += "u";
         }
         else
         {
            formattedPassword += curChar;
         }
      }
      i++;
   }
   return formattedPassword;
}
function moveCursorToEnd()
{
   startLength = fldLogin.length;
   startText = fldLogin.text;
   Selection.setSelection(fldLogin.length,fldLogin.length);
}
function useThumbDrive()
{
   if(char.avatar.checkEvent("shrink_uploadedThumbDrive"))
   {
      _root.manualSay(char,"I already copied its\ncontents to the laptop.");
   }
   else if(Math.abs(char._x - thumbDrive._x) < 400 && Math.abs(char._y - thumbDrive._y) < 100)
   {
      thumbDriveTarget.targetFunction = function()
      {
         char._xscale = char.charScale;
         if(unlockedLaptop)
         {
            startUpload();
         }
         else
         {
            laptopHit.onRelease();
            tryingThumbDrive = true;
         }
      };
      char.clickClipTarget(thumbDriveTarget);
   }
   else
   {
      _root.manualSay(char,"There\'s no point in using\nthe thumb drive right here.");
   }
}
function startUpload()
{
   _root.takeClick._visible = true;
   thumbDrive._visible = true;
   uploading._visible = true;
   uploading.loadBar._xscale = 0;
   uploading.loadBar.onEnterFrame = function()
   {
      this._xscale += 0.4;
      if(this._xscale >= 100)
      {
         this._xscale = 100;
         delete this.onEnterFrame;
         uploading._visible = false;
         thumbDrive._visible = false;
         char.avatar.completeEvent("shrink_uploadedThumbDrive");
         _root.manualSay(char,"Looks like the contents have\nbeen copied to the laptop.");
         _root.takeClick._visible = false;
      }
   };
}
function setDial()
{
   if(char.avatar.FunBrain_so.data.ShrinkDialValue)
   {
      dial._rotation = char.avatar.FunBrain_so.data.ShrinkDialValue;
   }
   else
   {
      dial._rotation = -90;
   }
   if(dial._rotation > 0)
   {
      dialLight.gotoAndStop(2);
   }
   dial.onEnterFrame = function()
   {
      if(char.currentHit == dialPlatform)
      {
         this.onPlatform = true;
         char._x += (dialPlatform._x - char._x) / 8;
         char._x -= char.speed;
         dial._rotation += (- char.speed) / 2;
         if(dial._rotation > 0 && dialLight._currentframe == 1)
         {
            dialLight.gotoAndStop(2);
         }
         else if(dial._rotation < 0 && dialLight._currentframe == 2)
         {
            dialLight.gotoAndStop(1);
         }
      }
      else if(this.onPlatform)
      {
         this.onPlatform = false;
         char.avatar.FunBrain_so.data.ShrinkDialValue = Math.round(this._rotation);
      }
   };
   dialHit.onRollOver = _root.useArrow;
   dialHit.onRelease = function()
   {
      char.up();
      char.clickClipTarget(dialPlatform);
   };
}
function setMicroscope()
{
   microscopeMessage.onRollOver = _root.useArrow;
   microscopeMessage.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   microscopeMessage.targetFunction = function()
   {
      _root.popup("Shrink/microscopeMessage.swf",true,true);
   };
}
function setNecklace()
{
   necklace.vr = 0;
   necklace.onEnterFrame = function()
   {
      this.vr += (- this._rotation) / 20;
      this.vr *= 0.9;
      this._rotation += this.vr;
      if(this.hitTest(char.coordinates.x,char.coordinates.y - 75,true))
      {
         this.vr -= char.speed / 10;
      }
   };
}
function setDiary()
{
   diaryCover.back._visible = false;
   diaryLock.onRollOver = _root.useArrow;
   diaryLock.onRelease = function()
   {
      _root.manualSay(char,"Looks like the\ndiary is locked.");
   };
}
function openDiary()
{
   diaryLock._visible = false;
   diaryLeftPlatform.id = null;
   diaryCover.t = 0;
   diaryCover.onEnterFrame = moveDiary;
   diaryPage.onRollOver = _root.useArrow;
   diaryPage.onRelease = function()
   {
      _root.manualSay(char,"Part of the page has\nbeen torn out!");
   };
}
function moveDiary()
{
   this.t += 0.1;
   if(!this.back._visible && this.t > 1.5707963267948966)
   {
      this.back._visible = true;
   }
   if(this.t > 3.141592653589793)
   {
      this.t = 3.141592653589793;
      delete this.onEnterFrame;
   }
   this._xscale = 100 * Math.cos(this.t);
}
function setDiaryPage()
{
   diaryPage._alpha = 100;
   diaryPage.onRollOver = _root.useArrow;
   diaryPage.onRelease = function()
   {
      _root.popup("Shrink/diaryPage.swf",true);
   };
}
function useDiaryKey()
{
   if(char.avatar.checkEvent("shrink_usedDiaryKey"))
   {
      _root.manualSay(char,"I already opened the diary.");
   }
   else if(Math.abs(char._x - diaryCover._x) < 250 && Math.abs(char._y - diaryCover._y) < 200)
   {
      char.clickClipTarget(diaryTarget);
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to\nuse the key right here.");
   }
   diaryTarget.targetFunction = function()
   {
      char.avatar.completeEvent("shrink_usedDiaryKey");
      char._xscale = char.charScale;
      openDiary();
   };
}
function useDiaryPage()
{
   if(Math.abs(char._x - diaryCover._x) < 250 && Math.abs(char._y - diaryCover._y) < 200)
   {
      if(char.avatar.checkEvent("shrink_usedDiaryKey"))
      {
         char.clickClipTarget(diaryTarget);
         diaryTarget.targetFunction = function()
         {
            char.avatar.completeEvent("shrink_usedDiaryPage");
            char.avatar.deleteItem(diaryPageNum);
            char._xscale = char.charScale;
            setDiaryPage();
         };
      }
      else
      {
         _root.manualSay(char,"This might have come\nfrom the diary, but it looks\nlike it\'s locked.");
      }
   }
   else
   {
      _root.manualSay(char,"This scrap looks like\nit was torn from a book.");
   }
}
function setBlankPaper()
{
   blankPaper._visible = true;
   blankPaper.onEnterFrame = function()
   {
      if(lampIsOn && lampIsDown)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
         this.targetFunction = function()
         {
            char.avatar.FunBrain_so.data.ShrinkShowingSecretMessage = true;
            char.avatar.completeEvent("shrink_readBlankPaper");
            char.avatar.getItem(blankPaperNum);
            _root.popup("Shrink/blankPaper.swf",true);
            blankPaper._visible = false;
            _root.takeClick._visible = false;
            _root.closePopupFunction = function()
            {
               delete _root.closePopupFunction;
               _root.pickedItem = blankPaperNum;
               _root.popup("getcard.swf");
            };
         };
      }
   };
}
function useBlankPaper()
{
   if(char._x > 1168 && char._x < 2222 && char._y > 982 && char._y < 1500)
   {
      if(char.avatar.checkEvent("shrink_usedDiaryPage"))
      {
         char.clickClipTarget(blankPaper);
      }
      else
      {
         _root.manualSay(char,"I\'m not sure what I should\ndo with the paper.");
      }
   }
   else
   {
      _root.manualSay(char,"Why would I use the\npaper right here?");
   }
   blankPaper.targetFunction = function()
   {
      delete this.targetFunction;
      char.action("place");
      char.avatar.deleteItem(blankPaperNum);
      char.avatar.completeEvent("shrink_usedBlankPaper");
      setBlankPaper();
   };
}
function setRampJump()
{
   createEmptyMovieClip("carCheck",getNextHighestDepth());
   canJump = char.avatar.checkEvent("shrink_receivedMorseMessage2");
   rampJumpLimit = 650;
   carCheck.onEnterFrame = function()
   {
      if(car._x < rampJumpLimit && car.inCar)
      {
         if(canJump && bookRamp._visible)
         {
            delete this.onEnterFrame;
            createEmptyMovieClip("blueOverlay",getNextHighestDepth());
            blueOverlay.lineStyle(0,0,0);
            blueOverlay.beginFill(33778);
            blueOverlay.moveTo(0,0);
            blueOverlay.lineTo(rightLimit,0);
            blueOverlay.lineTo(rightLimit,downLimit);
            blueOverlay.lineTo(0,downLimit);
            blueOverlay.endFill();
            _root.popup("Shrink/rampJump.swf",true,false,true);
         }
         else
         {
            char._x = car._x = rampJumpLimit;
            char.speed = 0;
            char.mouseFollow = false;
            _root.takeClick._visible = true;
            if(bookRamp._visible)
            {
               _root.manualSay(char,"Jumping off this ramp would fly me\nstraight through the window!\nI\'d need a pretty good reason to\ndo something that crazy.");
            }
            else
            {
               _root.manualSay(char,"There\'s a stack of\nbooks blocking the way.");
            }
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
            };
         }
      }
   };
}
baseGround = 1790;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "CJs Bedroom Right";
roomNo = 473;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
loadCar();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
fldLogin.restrict = "A-Z a-z 0-9";
var enterListener = new Object();
Key.addListener(enterListener);
fldLogin.onChanged = function()
{
   char.airControl = false;
   useTargetControl = true;
   if(!char.jumping)
   {
      char.vSpeed = -10;
   }
   char.clickTarget(keyboardPlatform._x + Math.random() * 320 - 160,keyboardPlatform._y);
   if(char.targetX < char._x)
   {
      char._xscale = char.charScale;
   }
   else
   {
      char._xscale = - char.charScale;
   }
};
