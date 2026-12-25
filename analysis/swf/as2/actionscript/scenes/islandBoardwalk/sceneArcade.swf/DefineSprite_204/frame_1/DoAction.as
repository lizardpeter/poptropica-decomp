function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandBoardwalk/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandBoardwalk/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("WimpyLoadCheck",getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",16639670,15162414,1,1,1,1,1,1,1,1,1,1,1);
   char1.avatar.nextFrame();
   loadWimpyChars([Greg,FrisbeeKid,ArcadeTeen,Rowley,MrJefferson,Lifeguard,HairyGuy,DivingGirl]);
}
function initWimpyChars()
{
   Greg.createNPC(100,100,0,0);
   Greg.avatar.nextFrame();
   FrisbeeKid.createNPC(0,0,0,0);
   FrisbeeKid.avatar.nextFrame();
   ArcadeTeen.createNPC(0,0,0,0);
   ArcadeTeen.avatar.nextFrame();
   ArcadeTeen._xscale *= -1;
   ArcadeTeen.isMasked = true;
   Rowley.createNPC(0,0,0,0);
   Rowley.avatar.nextFrame();
   MrJefferson.createNPC(0,0,0,0);
   MrJefferson.avatar.nextFrame();
   Lifeguard.createNPC(0,3000,0,0);
   Lifeguard.avatar.nextFrame();
   HairyGuy.createNPC(0,3000,0,0);
   HairyGuy.avatar.nextFrame();
   DivingGirl.createNPC(0,3000,0,0);
   DivingGirl.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   Rowley._visible = false;
   MrJefferson._visible = false;
   arcadeScreen._visible = false;
   if(char.avatar.checkEvent("boardwalk_completedDay2"))
   {
      setDay2Completed();
   }
   else if(char.avatar.checkEvent("boardwalk_wonThunderVolt"))
   {
      setDay2Completing();
   }
   else if(char.avatar.checkEvent("boardwalk_startedDay2"))
   {
      setDay2Started();
   }
   else if(char.avatar.checkItem(medallionNum))
   {
      setDay2();
   }
   else if(char.avatar.checkEvent("boardwalk_crabGotBill"))
   {
      crab.play();
   }
   else
   {
      crab._visible = false;
   }
   if(char.avatar.checkEvent("boardwalk_wentToBeach"))
   {
      if(!char.avatar.checkEvent("boardwalk_sawBill"))
      {
         setupBillFirstSight();
      }
      else if(!char.avatar.checkItem(medallionNum))
      {
         setVanishingDollar();
      }
   }
   else
   {
      dollar._visible = false;
   }
   if(ArcadeTeen._visible)
   {
      ArcadeTeen.action("play");
      joystick._visible = false;
      arcadeScreen._visible = true;
   }
   delete ArcadeTeen.onRollOver;
   delete ArcadeTeen.onPress;
   char1._visible = false;
   delete char1.onEnterFrame;
   initialStreetLampDepth = streetLamp.getDepth();
   initialArcadeRoofDepth = arcade.getDepth();
   streetLamp.onEnterFrame = streetLampEF;
   startArcade();
   setStart();
   setupFrisbee();
}
function init2()
{
   if(day2Completing)
   {
      _root.takeClick._visible = true;
      Greg.onPress();
   }
}
function setStart()
{
   Lifeguard.interaction = "phrase";
   Lifeguard.talkyText = "Having fun?";
   HairyGuy.interaction = "phrase";
   HairyGuy.talkyText = "Not you again.";
   DivingGirl.interaction = "phrase";
   DivingGirl.talkyText = "I love this place!";
   if(char.avatar.checkItem(medallionNum))
   {
      crab._visible = false;
      dollar._visible = false;
      delete dollar.onEnterFrame;
      Lifeguard._visible = false;
      delete Lifeguard.onEnterFrame;
      DivingGirl._visible = false;
      delete DivingGirl.onEnterFrame;
      HairyGuy._visible = false;
      delete HairyGuy.onEnterFrame;
   }
   else
   {
      Greg.interaction = "phrase";
      if(char.avatar.checkEvent("boardwalk_crabGotBill"))
      {
         Greg.talkyText = "The crab\'s got\nthe money!";
      }
      else if(!char.avatar.checkEvent("boardwalk_sawBill"))
      {
         Greg.talkyText = "Those guys just\ndisappeared! They’ve gotta be\naround here somewhere!";
         Greg.targetFunction = function()
         {
            if(gregTalk == 2)
            {
               Greg.talkyText = "That $20 was supposed\nto last me until the\nend of vacation!";
               gregTalk = 1;
            }
            else
            {
               Greg.talkyText = "Those guys just\ndisappeared! They’ve gotta be\naround here somewhere!";
               gregTalk = 2;
            }
         };
      }
      else
      {
         Greg.talkyText = gregTalks[gregTalksCounter];
         Greg.sayFunction = function()
         {
            if(gregTalksCounter < gregTalks.length - 1)
            {
               gregTalksCounter++;
            }
            else
            {
               gregTalksCounter = 0;
            }
            Greg.talkyText = gregTalks[gregTalksCounter];
         };
      }
   }
}
function setupFrisbee()
{
   if(char.avatar.checkEvent("boardwalk_returnedFrisbee"))
   {
      frisbee._visible = false;
      FrisbeeKid.interaction = "phrase";
      FrisbeeKid.talkyText = "You know, if you jiggle\nthe handle on the Claw Game,\nyou can get a free game.";
      changeWimpyAvatar(FrisbeeKid,"AvatarNormal");
   }
   else if(char.avatar.checkItem(frisbeeNum))
   {
      frisbee._visible = false;
      FrisbeeKid.interaction = "chat";
      FrisbeeKid.q3 = "What\'s wrong?";
      FrisbeeKid.a3 = "My flying disc landed\non the roof and\nI can\'t get it!";
   }
   else
   {
      frisbee.funcName = "itemHit";
      frisbee.item = frisbeeNum;
      frisbee.id = "hit";
      frisbee.onRollOver = _root.useArrow;
      frisbee.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      FrisbeeKid.interaction = "chat";
      FrisbeeKid.q3 = "What\'s wrong?";
      FrisbeeKid.a3 = "My flying disc landed\non the roof and\nI can\'t get it!";
   }
   frisbee.id = null;
}
function startArcade()
{
   var count = 0;
   arcade.onEnterFrame = function()
   {
      var _loc3_;
      var _loc2_;
      if(count % 15 == 0)
      {
         if(this.b1._currentframe == 1)
         {
            _loc3_ = 2;
         }
         else
         {
            _loc3_ = 1;
         }
         _loc2_ = 1;
         while(_loc2_ <= 72)
         {
            this["b" + _loc2_].gotoAndStop(_loc3_);
            _loc2_ = _loc2_ + 1;
         }
         if(count > 300 && _loc3_ == 1)
         {
            startArcade2();
         }
      }
      count++;
   };
}
function startArcade2()
{
   var count = 0;
   var bulbNum = 1;
   arcade.onEnterFrame = function()
   {
      var _loc2_;
      if(count % 2 == 0)
      {
         if(this.b72._currentframe == 1)
         {
            _loc2_ = 2;
         }
         else
         {
            _loc2_ = 1;
         }
         this["b" + bulbNum].gotoAndStop(_loc2_);
         if(bulbNum < 72)
         {
            bulbNum++;
         }
         else if(count > 500 && _loc2_ == 1)
         {
            startArcade();
         }
         else
         {
            bulbNum = 1;
         }
      }
      count++;
   };
}
function streetLampEF()
{
   if(char.currentHit == arcadeRoofPlat)
   {
      if(char.getDepth() > arcade.getDepth())
      {
         arcade.swapDepths(char.getDepth() + 1);
      }
   }
   else if(char.currentHit == null && char._y == baseGround)
   {
      if(arcade.getDepth() != initialArcadeRoofDepth)
      {
         arcade.swapDepths(initialArcadeRoofDepth);
      }
   }
   else if(char.currentHit == tshirtRoofPlat)
   {
      if(arcade.getDepth() != initialArcadeRoofDepth)
      {
         arcade.swapDepths(initialArcadeRoofDepth);
      }
   }
   if(!wearingFlipFlops)
   {
      if(char.currentHit == arcadeRoofPlat || char.currentHit == tshirtRoofPlat)
      {
         if(!showingOuch)
         {
            showingOuch = true;
            showHotDance();
         }
      }
   }
}
function showHotDance()
{
   _root.takeClick._visible = true;
   char.speed = char.vSpeed = 0;
   char.mouseFollow = false;
   hotRoofTarget.onEnterFrame = function()
   {
      if(char.charState == "stand")
      {
         delete this.onEnterFrame;
         if(char.currentHit == arcadeRoofPlat || char.currentHit == tshirtRoofPlat)
         {
            char.action("hotdance");
         }
         else
         {
            _root.takeClick._visible = false;
            showingOuch = false;
         }
      }
   };
}
function endHotDance()
{
   hotRoofTarget._x = char._x;
   char.clickClipTarget(hotRoofTarget);
   hotRoofTarget.targetFunction = function()
   {
      _root.takeClick._visible = false;
      _root.manualSay(char,"Ouch! It’s too\nhot to walk on with\nbare feet!");
      showingOuch = false;
   };
}
function equipFlipFlops()
{
   wearingFlipFlops = true;
   if(!char.avatar.checkEvent("boardwalk_heardSecret") && !char.avatar.checkItem(frisbeeNum))
   {
      frisbee.id = "hit";
   }
}
function setupBillFirstSight()
{
   var wait = 0;
   _root.takeClick._visible = true;
   dollar.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         char.airControl = false;
         char.mouseFollow = false;
         _root.manualSay(char,"There\'s the 20 bucks!");
         char.sayFunction = function()
         {
            Greg.clickClipTarget(gregDollarTarget);
            Greg.reachedTargetFunction = function()
            {
               dollar.play();
               _root.manualSay(Greg,"Hey! Those guys are\nunder the boardwalk!");
               Greg.sayFunction = function()
               {
                  Greg.talkyText = gregTalks[gregTalksCounter];
                  Greg.sayFunction = function()
                  {
                     if(gregTalksCounter < gregTalks.length - 1)
                     {
                        gregTalksCounter++;
                     }
                     else
                     {
                        gregTalksCounter = 0;
                     }
                     Greg.talkyText = gregTalks[gregTalksCounter];
                  };
                  char.avatar.completeEvent("boardwalk_sawBill");
                  delete Greg.targetFunction;
                  _root.takeClick._visible = false;
                  setVanishingDollar();
               };
            };
            delete char.sayFunction;
         };
         delete dollar.onEnterFrame;
      }
   };
}
function setVanishingDollar()
{
   dollar.hit.onRollOver = _root.useArrow;
   dollar.hit.onRelease = function()
   {
      char.clickClipTarget(day2Target);
   };
   day2Target.targetFunction = function()
   {
      char._xscale = - char.charScale;
      char.action("place");
      dollar.play();
   };
   dollar.onEnterFrame = function()
   {
      this.dx = char._x - this._x;
      if(Math.abs(this.dx) > 150)
      {
         if(this.billRemoved)
         {
            this.gotoAndPlay("replace");
         }
      }
   };
}
function dropCrab()
{
   char.avatar.completeEvent("boardwalk_crabGotBill");
   delete Greg.sayFunction;
   delete Greg.targetFunction;
   Greg.talkyText = "The crab\'s got\nthe money!";
   _root.manualSay(char1,"Hey! The money is stuck!");
   crab._visible = true;
   crab.play();
}
function billIsStuck()
{
   _root.takeClick._visible = true;
   delete dollar.onEnterFrame;
   char.mouseFollow = false;
   _root.manualSay(char1,"Hey, it\'s stuck! I\ncan\'t pull it down!");
   char1.sayFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char,"They\'re not getting away\nthis time. Come on, let\'s\ngo get your money back!");
      Greg.Static = true;
      Greg._xscale = - Greg.charScale;
      char.sayFunction = function()
      {
         char.clickClipTarget(goDownTarget);
         Greg.maxSpeed = Greg.runMaxSpeed;
         Greg.canRun = true;
         Greg.clickClipTarget(goDownTarget);
         goDownTarget.targetFunction = function()
         {
            char.loadScene("UnderBoardwalk",768,515,_root.island);
         };
      };
   };
}
function useFrisbee()
{
   if(Math.abs(FrisbeeKid._x - char._x) < 300)
   {
      _root.closePopup();
      _root.takeClick._visible = true;
      FrisbeeKid.onPress();
      FrisbeeKid.interaction = "none";
      FrisbeeKid.targetFunction = function()
      {
         _root.pickedItem = frisbeeNum;
         _root.giveTarget = FrisbeeKid;
         _root.popup("givecard.swf");
         FrisbeeKid.giveFunction = function()
         {
            char.avatar.completeEvent("boardwalk_returnedFrisbee");
            char.avatar.deleteItem(frisbeeNum);
            changeWimpyAvatar(FrisbeeKid,"AvatarNormal");
            _root.popupClose.btnClose.onRelease();
            _root.manualSay(FrisbeeKid,"Thank you so much!");
            FrisbeeKid.sayFunction = function()
            {
               _root.manualSay(FrisbeeKid,"You know, if you jiggle\nthe handle on the Claw Game,\nyou can get a free game.");
               FrisbeeKid.sayFunction = function()
               {
                  char.avatar.completeEvent("boardwalk_heardSecret");
                  FrisbeeKid.interaction = "phrase";
                  FrisbeeKid.talkyText = "You know, if you jiggle\nthe handle on the Claw Game,\nyou can get a free game.";
                  _root.takeClick._visible = false;
                  delete this.sayFunction;
               };
            };
         };
         delete this.targetFunction;
      };
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to use\nthe flying disc here.");
   }
}
function winClawGame()
{
   char.avatar.completeEvent("boardwalk_wonCraneGame");
   _root.closePopup();
   _root.takeClick._visible = false;
   char.avatar.getItem(fakeVomitNum);
   _root.pickedItem = fakeVomitNum;
   _root.popup("getcard.swf");
}
function setDay2()
{
   _root.takeClick._visible = true;
   _root.createEmptyMovieClip("laterThatDay",_root.getNextHighestDepth());
   _root.laterThatDay.loadMovie("scenes/islandBoardwalk/assets/laterThatDay.swf");
   char._x = rightLimit - 50;
   char._xscale = char.charScale;
   _root.camera._x = - rightLimit + 640;
   FrisbeeKid._visible = false;
   Greg._visible = false;
   Greg.Static = true;
   Greg._x = Greg.targetX = day2ArcadeTarget._x;
   Rowley._visible = true;
   MrJefferson._visible = true;
   MrJefferson._x += 700;
   Rowley.interaction = "phrase";
   Rowley.talkyText = "Can you help?\nWe\'ve got to go.";
   MrJefferson.interaction = "phrase";
   MrJefferson.talkyText = "Forget it! We\'re\nleaving him here.";
}
function endLaterThatDay()
{
   panChar = MrJefferson;
   _root.manualSay(MrJefferson,"Where is that kid now?\nWe\'ve got a long drive\nahead of us.");
   MrJefferson.sayFunction = function()
   {
      _root.manualSay(Rowley,"Maybe he went to\nthe bathroom.");
      Rowley.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(MrJefferson,MrJefferson.talkyText);
         MrJefferson.sayFunction = Rowley.sayFunction = presentDay2;
      };
   };
}
function presentDay2()
{
   _root.takeClick._visible = false;
   panChar = char;
   _root.popup("Boardwalk/bonusQuest.swf",true);
}
function startDay2()
{
   delete MrJefferson.sayFunction;
   delete Rowley.sayFunction;
   ArcadeTeen._visible = false;
   arcadeScreen._visible = false;
   joystick._visible = true;
   thunderVoltGame._visible = false;
   _root.takeClick._visible = true;
   Greg._visible = true;
   Greg.clickClipTarget(day2Target);
   Greg.canRun = true;
   Greg.maxSpeed = Greg.runMaxSpeed = 12;
   panChar = Greg;
   Greg.reachedTargetFunction = function()
   {
      Greg._xscale = - Greg.charScale;
      _root.manualSay(Greg,"Wait! We can\'t go yet!");
      char.clickClipTarget(day2ListenTarget);
      Greg.sayFunction = function()
      {
         _root.manualSay(MrJefferson,"What now?");
         MrJefferson.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(Greg,"It\'s an emergency! Come on!");
            Greg.sayFunction = function()
            {
               Greg.clickClipTarget(day2ArcadeTarget);
               Greg.reachedTargetFunction = function()
               {
                  delete Greg.reachedTargetFunction;
                  _root.takeClick._visible = false;
                  panChar = char;
                  char.avatar.completeEvent("boardwalk_startedDay2");
                  setDay2Started();
               };
            };
         };
      };
   };
}
function setDay2Started()
{
   ArcadeTeen._visible = false;
   FrisbeeKid._visible = false;
   Rowley._visible = true;
   MrJefferson._visible = true;
   Rowley.interaction = "phrase";
   Rowley.talkyText = "Can you help Greg?";
   MrJefferson.interaction = "phrase";
   MrJefferson.talkyText = "Make it quick!\nWe\'ve got to go!";
   thunderVoltGame.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   thunderVoltGame.targetFunction = function()
   {
      char._xscale = - char.charScale;
      if(sharedContent.cookie.userData.boardwalkData.tokens > 0)
      {
         char.loadScene("ThunderVolt",0,0,_root.island);
      }
      else
      {
         _root.manualSay(char,"I can\'t play without\ntokens. Maybe Greg knows\nwhere I can get more.");
      }
   };
   Greg._visible = true;
   Greg.Static = true;
   Greg._x = Greg.targetX = day2ArcadeTarget._x;
   Greg.speed = 0;
   Greg._xscale = - Greg.charScale;
   Greg.interaction = "chat";
   Greg.q1 = "So what\'s wrong?";
   Greg.a1 = "Look!";
   Greg.q2 = "What do we do?";
   Greg.a2 = "We need to beat that\nsecond place score!";
   Greg.q3 = "Can you give me\na few tokens?";
   Greg.a3 = "Try the bumper cars. If you\nbump someone hard enough\nthey\'ll drop their tokens!";
   Greg.chatFunction1 = function()
   {
      _root.popup("Boardwalk/highScores.swf",true,true);
      _root.closePopupFunction = function()
      {
         delete _root.closePopupFunction;
         _root.manualSay(Greg,"It\'s a tragedy! It\'s a travesty!\nIt\'s the greatest injustice in\nthe history of the world!");
      };
   };
   Greg.askFunction2 = function()
   {
      thunderVoltGame._visible = true;
   };
   if(thunderVoltGame._visible)
   {
      Greg.a1 = "Look at the high scores!";
      delete Greg.chatFunction1;
      delete Greg.askFunction2;
   }
}
function setDay2Completing()
{
   day2Completing = true;
   ArcadeTeen._visible = false;
   FrisbeeKid._visible = false;
   Rowley._visible = true;
   MrJefferson._visible = true;
   Greg._visible = true;
   Greg.Static = true;
   Greg._x = Greg.targetX = day2ArcadeTarget._x;
   Greg.speed = 0;
   Greg._xscale = - Greg.charScale;
   Greg.interaction = "phrase";
   Greg.talkyText = "Thanks so much! I\'ve\ngot a reputation to\nkeep up around here.";
   Greg.sayFunction = function()
   {
      Greg.canRun = true;
      Greg.maxSpeed = Greg.runMaxSpeed = 14;
      Greg.clickClipTarget(day2Target);
   };
   Greg.reachedTargetFunction = function()
   {
      showHiddenTeen();
   };
}
function showHiddenTeen()
{
   ArcadeTeen._visible = true;
   ArcadeTeen._x = -200;
   ArcadeTeen._y = ArcadeTeen.targetY = ArcadeTeen.ground = baseGround;
   panChar = ArcadeTeen;
   ArcadeTeen.clickClipTarget(day2TeenTarget);
   ArcadeTeen.reachedTargetFunction = function()
   {
      _root.manualSay(ArcadeTeen,"You\'ve won this round, Heffley.\nBut the war isn\'t over... idiot!");
   };
   ArcadeTeen.sayFunction = function()
   {
      ArcadeTeen.clickClipTarget(day2TeenTarget2);
      ArcadeTeen.reachedTargetFunction = function()
      {
         char.avatar.completeEvent("boardwalk_completedDay2");
         panChar = char;
         _root.takeClick._visible = false;
         setDay2Completed();
      };
   };
}
function setDay2Completed()
{
   ArcadeTeen._visible = false;
   FrisbeeKid._visible = false;
   Rowley._visible = false;
   MrJefferson._visible = false;
   Greg._visible = false;
   thunderVoltGame.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   thunderVoltGame.targetFunction = function()
   {
      char._xscale = - char.charScale;
      char.loadScene("ThunderVolt",0,0,_root.island);
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 552;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Boardwalk Arcade";
roomNo = 655;
sunblockNum = 450;
suntanLotionNum = 451;
keychainNum = 452;
popcornNum = 453;
keysNum = 454;
flipFlopsNum = 455;
frisbeeNum = 456;
fakeVomitNum = 457;
fishSticksNum = 458;
rabbitFootNum = 459;
prize1Num = 460;
prize2Num = 461;
prize3Num = 462;
prize4Num = 463;
prize5Num = 464;
jumboPrizeNum = 465;
helicopterNum = 466;
metalDetectorNum = 467;
medallionNum = 1028;
var initialStreetLampDepth;
var initialArcadeRoofDepth;
var gregTalk = 1;
var wearingFlipFlops = false;
var gregTalks = ["We need to trick\nthose teenagers and\nget my money back!","Those guys are under the\nboardwalk, but every time I go\ndown there they run away!","The crazy thing is,\nI used to pull that\nsame trick myself!","I can\'t figure\nout how to grab\nthat money!","Every time you get\nclose to the money,\nthey yank it away!"];
var gregTalksCounter = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
gumball.onRollOver = _root.useArrow;
gumball.onRelease = function()
{
   _root.manualSay(char,"Ugh... Black Licorice\ngumballs. Who would\nwant one of these?");
};
craneGame.onRollOver = _root.useArrow;
craneGame.onRelease = function()
{
   char.clickClipTarget(craneGame);
   craneGame.targetFunction = function()
   {
      if(char.avatar.checkEvent("boardwalk_heardSecret"))
      {
         if(!char.avatar.checkEvent("boardwalk_wonCraneGame"))
         {
            _root.popup("Boardwalk/Clawgame.swf",true,true);
         }
         else
         {
            _root.manualSay(char,"I already beat this.");
         }
      }
      else
      {
         _root.manualSay(char,"It\'s out of order.");
      }
   };
};
thunderVoltGame.onRollOver = _root.useArrow;
thunderVoltGame.onRelease = function()
{
   _root.manualSay(char,"Someone else is playing\nright now.");
};
duck.onRollOver = _root.useArrow;
duck.onRelease = function()
{
   duck.body.play();
};
var charMatrix = new flash.geom.Matrix();
var charBitmap = new flash.display.BitmapData(mirrorMask._width,mirrorMask._height,true,16777215);
charMatrix.translate(200,200);
mirrorMask.attachBitmap(charBitmap,1);
mirrorMask._alpha = 70;
mirrorMask.onEnterFrame = function()
{
   if(Math.abs(1064 - char._x) < 100)
   {
      if(char._xscale == 100)
      {
         this._x = char._x - 180;
      }
      else
      {
         this._x = char._x + 220;
      }
      this._xscale = char._xscale;
      this._y = char._y - 190;
      charBitmap.fillRect(charBitmap.rectangle,0);
      charBitmap.draw(this._parent.char,charMatrix);
   }
};
