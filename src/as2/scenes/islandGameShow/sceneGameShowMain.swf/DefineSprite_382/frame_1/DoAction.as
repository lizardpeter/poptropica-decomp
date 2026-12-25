function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char3, char4, char5, char7]);
   _root.loadSceneChars(numChars);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(300, 300, 0, 0, "specific", 1, null, 10392998, 10066329, "squint", 1, 1, "GSrSunglss", 1, "GSrSunglss", 1, 1, 1, 1, 1);
   char1._xscale = char1._yscale = char1.charScale = 90;
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16764057, 16707840, 3, 9, 1, 4, 43, "pmotionshirt", 2, 1, "GSumbrella", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(300, 300, 0, 0, "specific", 1, null, 11306630, 10066329, "squint", 1, 1, 1, 1, "GSrDist", 1, 1, 1, 1, 1);
   char3._xscale = char3._yscale = char3.charScale = 115;
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 1250344, 10066329, "squint", 1, 1, 1, 1, "GSrBounce", 1, 1, 1, 1, 1);
   char4._xscale = char4._yscale = char4.charScale = 250;
   char4.talkHeight = 200;
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 2960722, 10066329, "squint", 1, 1, 1, 1, "GSrCop", 1, 1, 1, 1, 1);
   char5._xscale = char5._yscale = char5.charScale = 160;
   char5.talkHeight = 120;
   sharedContent.setFloatingHands(char5);
   sharedContent.loadRobotHand(char5.avatar.hand1, 3);
   sharedContent.loadRobotHand(char5.avatar.hand2, 3);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5987163, "squint", "astroGuard1", "magician", "nateG", "MTeiffel", "SS", "SS", 1, 1, "labCoat", 1);
   char6.avatar.nextFrame();
   char6._xscale *= -1;
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 16777215, 0, "squint", 1, 1, "GSscaredContest2", 1, "GSscaredContest2", 1, 1, 1, 1, 1);
   char7.avatar.nextFrame();
   _root.blankNPC(char8);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char8);
   setBoutiqueNeon();
   setBulbs();
   setTVScreen();
   setRedLight();
   setAlarmButton();
   setStage1();
   if(char.avatar.checkItem(toolkitNum))
   {
      toolkit._visible = false;
      setBouncer();
   }
   else
   {
      setToolkit();
   }
   if(char.avatar.checkEvent("gameshow_chasedInventor"))
   {
      storageDoor.nextFrame();
      storageDoorExit.targetFunction = function()
      {
         _root.manualSay(char, "No need to go\nback in there.");
      };
   }
   else if(char.avatar.checkEvent("gameshow_foundInventor"))
   {
      storageDoor.nextFrame();
   }
   else
   {
      setStorageDoor();
   }
   manHoleExit._visible = false;
   if(checkIfWon())
   {
      if(char.avatar.checkItem(medalNum))
      {
         setFinal();
      }
      else
      {
         setManHole();
      }
   }
   else if(char.avatar.checkEvent("gameshow_chasedInventor") && !char.avatar.checkItem(jetRemoteNum))
   {
      talkingToInventor = true;
      char._x = 4676;
      char._y = 326;
   }
   else
   {
      char6._visible = false;
   }
}
function init2()
{
   if(showingNewsAlert)
   {
      startNewsAlert();
   }
   else if(talkingToInventor)
   {
      talkToInventor();
   }
}
function setFinal()
{
   char2._visible = char6._visible = false;
   char1.interaction = "phrase";
   char1.talkyText = "Who's going to\nhold my umbrella!?";
   char3.interaction = "phrase";
   char3.talkyText = "Looks like things will\nbe changing around here.";
   char4.interaction = "phrase";
   char4.talkyText = "No hard feelings,\nright pal?";
   char5.interaction = "none";
   char7.interaction = "phrase";
   char7.talkyText = "Maybe you humans have\nsome style after all.";
}
function checkIfWon()
{
   gamesWon = 0;
   if(char.avatar.checkEvent("gameshow_wonSpin"))
   {
      gamesWon++;
   }
   if(char.avatar.checkEvent("gameshow_passedYoshi"))
   {
      gamesWon++;
   }
   if(char.avatar.checkEvent("gameshow_wonScaredy"))
   {
      gamesWon++;
   }
   if(char.avatar.checkEvent("gameshow_wonBrainiacs"))
   {
      gamesWon++;
   }
   if(char.avatar.checkEvent("gameshow_wonKerplunk"))
   {
      gamesWon++;
   }
   if(gamesWon >= 5)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function setManHole()
{
   manHoleExit._visible = true;
   char6._x = char6.targetX = 1963;
   char6._y = char6.targetY = char6.ground = 1613;
   char6._visible = false;
   showingNewsAlert = true;
   char3.maxLeft -= 600;
   char3.maxRight -= 600;
   sharedContent.loadHolmes(newsScreen);
   newsScreen._xscale = newsScreen._yscale = 145;
   newsScreen._y = 1190;
   char._x = 724;
   char._y = -200;
}
function startNewsAlert()
{
   _root.takeClick._visible = true;
   createEmptyMovieClip("newsAlertCheck", getNextHighestDepth());
   newsAlertCheck.wait = 0;
   newsAlertCheck.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 60 && newsScreen.holmes.mouth)
      {
         panChar = btnTV;
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 40)
            {
               delete this.onEnterFrame;
               char5.clickClipTarget(copAlertTarget);
               char5.reachedTargetFunction = function()
               {
                  char5._xscale = char5.charScale;
               };
               newsScreen.init();
               newsScreen.mouthOffsetY = -40;
               _root.manualSay(newsScreen, "This is Holmes speaking.");
               newsScreen.sayFunction = function()
               {
                  newsScreen.mouthOffsetY = 70;
                  _root.manualSay(newsScreen, "I order all robots to\nfind and apprehend\n" + char.avatar.loadName());
                  newsScreen.sayFunction = function()
                  {
                     newsScreen.mouthOffsetY = 20;
                     _root.manualSay(newsScreen, "Whoever brings this human\nscum to me will get a\nlifetime supply of oil!");
                     newsScreen.sayFunction = function()
                     {
                        showInventorHint();
                     };
                  };
               };
            }
         };
      }
   };
}
function showInventorHint()
{
   newsAlertCheck.wait = 0;
   newsAlertCheck.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 40)
      {
         delete this.onEnterFrame;
         _root.manualSay(char6, "Psst! Down here!");
         char6.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char;
            _root.takeClick._visible = false;
            checkAlertPosition();
         };
      }
      else if(this.wait == 20)
      {
         panChar = char6;
      }
   };
}
function checkAlertPosition()
{
   newsAlertCheck.onEnterFrame = function()
   {
      if(char._y == baseGround && (char._x < 1475 || char._x > 2700))
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char.speed = 0;
         closestDistance = 10000;
         closestRobot = char1;
         for(i = 1; i <= numChars; i++)
         {
            checkedRobot = this._parent["char" + i];
            if(checkedRobot.foreigner)
            {
               distanceToRobot = Math.abs(checkedRobot._x - char._x);
               if(distanceToRobot < closestDistance)
               {
                  closestDistance = distanceToRobot;
                  closestRobot = checkedRobot;
               }
            }
         }
         panChar = closestRobot;
         _root.manualSay(closestRobot, "I found the human!");
         if(closestRobot._x > char._x)
         {
            closestRobot._xscale = closestRobot.charScale;
         }
         else
         {
            closestRobot._xscale = -closestRobot.charScale;
         }
         closestRobot.sayFunction = function()
         {
            delete this.sayFunction;
            _root.popup("GameShow/caughtScreen.swf", true, false, true);
         };
      }
   };
}
function setStage1()
{
   char1.interaction = "phrase";
   char1.talkyText = "How dare you approach me,\nyou impudent child!";
   char2.interaction = "phrase";
   char2.talkyText = "Following her around with an umbrella\nisn't much fun, but it sure beats\ngiving her sponge baths.";
   setAttendant();
   char3.interaction = "chat";
   char3.q3 = "Nice hat!";
   char3.a3 = "Yes, I know. I won it on the\nScaredy Pants game show.\nThose pathetic humans\nnever stood a chance.";
   char4.interaction = "phrase";
   char4.talkyText = "Take a hike, pal. The only one of\nyour kind I'm letting in is the\nmaintenance man who's supposed\nto fix the air conditioner.";
   if(!char.avatar.checkEvent("gameshow_enteredClub"))
   {
      clubExit.targetFunction = function()
      {
         char4.onPress();
      };
   }
   char5.interaction = "none";
   char7.interaction = "phrase";
   char7.talkyText = "You humans have no\nsense of style.";
}
function setBouncer()
{
   char4.interaction = "phrase";
   char4.talkyText = "It’s about time you showed up\nwith your tools. Now get in there\nand fix the air conditioner!";
   char4.targetFunction = function()
   {
      delete char4.targetFunction;
      char.avatar.completeEvent("gameshow_enteredClub");
      clubExit.targetFunction = function()
      {
         char.exitRoom(this);
      };
   };
}
function setAttendant()
{
   char2.followPlayer(char1);
   createEmptyMovieClip("attendantCheck", getNextHighestDepth());
   attendantCheck.onEnterFrame = function()
   {
      char2._xscale = (2 * (char2._x > char1._x) - 1) * 100;
      if(!char2.engaged && char2.speed == 0 && char2.charState != "action")
      {
         char2.action("read");
      }
   };
}
function setAlarmButton()
{
   alarmButton.onRollOver = _root.useArrow;
   alarmButton.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   alarmButton.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      char5.clickTarget(char._x - 150, char._y);
      _root.manualSay(char5, "Human citizen, have\nyou located the Inventor?");
      char5.sayFunction = function()
      {
         _root.manualSay(char, "No, I just pressed the button.");
         char.sayFunction = function()
         {
            _root.manualSay(char5, "Thought it would be funny to waste\nmy time, did you? I should haul\nyou to jail for that.");
            char5.sayFunction = function()
            {
               _root.manualSay(char, "I'm sorry.");
               char.sayFunction = function()
               {
                  _root.manualSay(char5, "Next time I won't let\nyou off so easy.");
                  delete this.sayFunction;
                  char5.sayFunction = function()
                  {
                     char5.clickTarget(-100, char5._y);
                     delete this.sayFunction;
                     _root.takeClick._visible = false;
                  };
               };
            };
         };
      };
   };
   wanted.onRollOver = function()
   {
      _root.pointer.gotoAndStop("magnify");
   };
   wanted.onRelease = function()
   {
      _root.popup("GameShow/wantedSign.swf", true, true);
   };
   if(char.avatar.checkEvent("gameshow_foundInventor"))
   {
      alarmButton.targetFunction = function()
      {
         _root.manualSay(char, "I don't want to turn\nhim over to the police!");
      };
   }
}
function setBoutiqueNeon()
{
   _root.convertToBitmap(boutiqueNeon, false);
   boutiqueNeon.t = 0;
   boutiqueNeon.onEnterFrame = function()
   {
      this.t += 0.1;
      this._alpha = Math.abs(100 * Math.sin(this.t));
   };
}
function setBulbs()
{
   for(i = 1; i <= 22; i++)
   {
      _root.convertToBitmap(this["bulb" + i], false);
      bulb = this["bulb" + i];
      bulb._alpha = 0;
      bulb.t = i / 3.6;
      bulb.t2 = 0;
      bulb.tMag = 300;
      bulb.by = bulb._y;
      bulb.onEnterFrame = function()
      {
         this.t2 += 0.01;
         this.tSpeed = 0.2 * Math.sin(this.t2);
         this.t -= this.tSpeed;
         this._alpha = this.tMag * Math.sin(this.t) - (this.tMag - 100);
         this._y = this.by + bg._y;
      };
   }
}
function setBass()
{
   _root.convertToBitmap(undergroundBox, false);
   createEmptyMovieClip("bassThumper", getNextHighestDepth());
   bassThumper.t = 0;
   bassThumper.maxMag = bassThumper.mag = 6;
   bassThumper.maxD = 700;
   bassThumper.onEnterFrame = function()
   {
      this.dx = char._x - bassTarget._x;
      this.dy = char._y - bassTarget._y;
      this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.d < this.maxD)
      {
         this.maxMag = 10 * (this.maxD - this.d) / this.maxD;
         this.t += 0.7853981633974483;
         bg._y = -Math.abs(this.mag * Math.sin(this.t));
         this.mag -= 0.4;
         if(this.mag <= 0)
         {
            this.mag = 0;
         }
         if(this.t > 25.132741228718345)
         {
            this.t = 0;
            this.mag = this.maxMag;
            _root.showSound("thump", thumpTarget1._x + Math.random() * 20 - 10, thumpTarget1._y + Math.random() * 20 - 10, 4);
            _root.showSound("thump", thumpTarget2._x + Math.random() * 20 - 10, thumpTarget2._y + Math.random() * 20 - 10, 4);
         }
      }
      else
      {
         this.maxMag = 0;
         bg._y = 0;
      }
   };
}
function setTVScreen()
{
   _root.convertToBitmap(tvScreenBorder, false);
   tvCamera.bx = tvCamera._x;
   tvScreen.sizeX = 330;
   tvScreen.sizeY = 260;
   tvBMD = new flash.display.BitmapData(tvScreen.sizeX, tvScreen.sizeY, false, 0);
   tvScreen.attachBitmap(tvBMD, 1);
   tvScreen.onEnterFrame = function()
   {
      if(this._visible)
      {
         tvMat = new flash.geom.Matrix();
         tvMat.translate(_parent._x, _parent._y + 40);
         tvMat.scale(0.5, 0.5);
         tvCamera._visible = false;
         tvBMD.draw(this._parent, tvMat);
         tvCamera._visible = true;
         tvCamera._x += (tvCamera.bx + (char._x - tvCamera.bx) / 3 - tvCamera._x) / 4;
         tvCamera._rotation = (char._x - tvCamera.bx) / 8;
      }
   };
   tvScreen._visible = false;
   btnTV.onRollOver = _root.useArrow;
   btnTV.onRelease = function()
   {
      newsScreen._visible = !newsScreen._visible;
      tvScreen._visible = !tvScreen._visible;
   };
}
function setRedLight()
{
   _root.convertToBitmap(redLight, false);
   _root.convertToBitmap(museumDoor, true);
   redLight.t = 0;
   redLight.onEnterFrame = function()
   {
      this.dx = char._x - this._x;
      this.dy = char._y - 1432;
      this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.d > 300)
      {
         this.d = 300;
      }
      this.tSpeed = 0.2 + (300 - this.d) / 300;
      this.t += this.tSpeed;
      this._alpha = 100 * Math.sin(this.t);
      if(this.d < 150)
      {
         museumDoor.targetScale = 0;
      }
      else
      {
         museumDoor.targetScale = 100;
      }
      museumDoor._xscale += (museumDoor.targetScale - museumDoor._xscale) / 4;
   };
}
function setStorageDoor()
{
   storageDoorExit._visible = false;
   storageDoor.onRollOver = _root.useArrow;
   storageDoor.onRelease = function()
   {
      if(char.currentHit == storageDoorPlatform)
      {
         char.clickClipTarget(storageDoorPlatform);
      }
      else
      {
         _root.manualSay(char, "It's out of reach.");
      }
   };
   storageDoorPlatform.targetFunction = function()
   {
      if(char.avatar.checkEvent("gameshow_sawInventor"))
      {
         if(usingToolkit)
         {
            char._xscale = -char.charScale;
            _root.popup("GameShow/barredWindow.swf", true, true);
         }
         else
         {
            _root.manualSay(char, "It's bolted shut.");
         }
      }
      else
      {
         _root.manualSay(char, "I'm not going to\nbreak in without a\nreally good reason.");
      }
   };
}
function openBarredWindow()
{
   storageDoor.nextFrame();
   delete storageDoor.onRollOver;
   delete storageDoor.onRelease;
   storageDoorExit._visible = true;
}
function setToolkit()
{
   toolkit.onRollOver = _root.useArrow;
   toolkit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   toolkit.id = "hit";
   toolkit.funcName = "itemHit";
   toolkit.item = toolkitNum;
   toolkit.getItemFunction = function()
   {
      setBouncer();
   };
}
function useToolkit()
{
   if(char.currentHit == storageDoorPlatform)
   {
      if(storageDoorExit._visible)
      {
         _root.manualSay(char, "I already opened the window.");
      }
      else
      {
         usingToolkit = true;
         storageDoor.onRelease();
      }
   }
   else
   {
      _root.manualSay(char, "I don't need to use\nthe toolkit right here.");
   }
}
function talkToInventor()
{
   _root.takeClick._visible = true;
   _root.manualSay(char6, "I never thought anyone would have the brains\nto figure out how to catch me. Are\nyou going to turn me over to Holmes?");
   char6.sayFunction = function()
   {
      _root.manualSay(char, "No, I’d like to help all those people\nwho seem so sad. But Holmes says you’re\na greedy thief. Is that true?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char6, "*sigh* It seems you’ve only\nheard one side of the story.\nHere, take a look at my uPad.");
         char6.sayFunction = function()
         {
            showUPadVideo();
         };
      };
   };
   char6.interaction = "phrase";
   char6.talkyText = "Win those game shows and\nreclaim our dignity!";
}
function showUPadVideo()
{
   _root.popup("GameShow/uPadVideo.swf", true, true);
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      _root.manualSay(char6, "As you can see, things didn’t\nwork out as I’d hoped.");
      char6.sayFunction = function()
      {
         _root.manualSay(char, "Is there anything I can do?");
         char.sayFunction = function()
         {
            _root.manualSay(char6, "Humans have lost their belief in a\nbrighter future. If you can become a\ngame show champion, you may be just\nthe inspiration they need.");
            char6.sayFunction = function()
            {
               _root.manualSay(char, "But how can I get\non those shows?");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char6, "I think I can arrange a ride\nfor you. Here, take this.");
                  char6.sayFunction = function()
                  {
                     delete char6.sayFunction;
                     _root.takeClick._visible = false;
                     char.avatar.getItem(jetRemoteNum);
                     _root.pickedItem = jetRemoteNum;
                     _root.popup("getcard.swf");
                  };
               };
            };
         };
      };
   };
}
baseGround = 1522;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 511;
numChars = 8;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
