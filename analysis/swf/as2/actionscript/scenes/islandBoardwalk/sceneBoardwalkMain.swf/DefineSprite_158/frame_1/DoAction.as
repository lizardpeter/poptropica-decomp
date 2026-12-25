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
   _root.blankNPC(char1);
   wimpyCharsArray = [Greg,Rowley,VillainTeen1,VillainTeen2,MrJefferson,MrsJefferson,GameWorker1,GameWorker2,GameWorker3,GameWorker4,GameWorker5,Lifeguard,HairyGuy,DivingGirl];
   loadWimpyChars(wimpyCharsArray);
}
function initWimpyChars()
{
   Greg.createNPC(0,0,0,0);
   Greg.avatar.nextFrame();
   Rowley.createNPC(0,0,0,0);
   Rowley.avatar.nextFrame();
   Rowley._xscale *= -1;
   VillainTeen1.createNPC(0,0,0,0);
   VillainTeen1.avatar.nextFrame();
   VillainTeen2.createNPC(0,0,0,0);
   VillainTeen2.avatar.nextFrame();
   MrJefferson.createNPC(0,0,0,0);
   MrJefferson.avatar.nextFrame();
   MrsJefferson.createNPC(0,0,0,0);
   MrsJefferson.avatar.nextFrame();
   GameWorker1.createNPC(0,0,0,0);
   GameWorker1.avatar.nextFrame();
   GameWorker1.isMasked = true;
   GameWorker2.createNPC(0,0,0,0);
   GameWorker2.avatar.nextFrame();
   GameWorker2.isMasked = true;
   GameWorker3.createNPC(0,0,0,0);
   GameWorker3.avatar.nextFrame();
   GameWorker3._xscale *= -1;
   GameWorker3.isMasked = true;
   GameWorker4.createNPC(0,0,0,0);
   GameWorker4.avatar.nextFrame();
   GameWorker4._xscale *= -1;
   GameWorker4.isMasked = true;
   GameWorker5.createNPC(0,0,0,0);
   GameWorker5.avatar.nextFrame();
   GameWorker5.isMasked = true;
   Lifeguard.createNPC(0,0,0,0);
   Lifeguard.avatar.nextFrame();
   HairyGuy.createNPC(0,0,0,0);
   HairyGuy.avatar.nextFrame();
   DivingGirl.createNPC(0,0,0,0);
   DivingGirl.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   _root.checkNPCFriend(char1);
   Rowley._visible = false;
   Greg._visible = false;
   VillainTeen1._visible = false;
   VillainTeen2._visible = false;
   Rowley.savedEnterFrame = Rowley.onEnterFrame;
   Greg.savedEnterFrame = Greg.onEnterFrame;
   VillainTeen1.savedEnterFrame = VillainTeen1.onEnterFrame;
   VillainTeen2.savedEnterFrame = VillainTeen2.onEnterFrame;
   delete Rowley.onEnterFrame;
   delete Greg.onEnterFrame;
   delete VillainTeen1.onEnterFrame;
   delete VillainTeen2.onEnterFrame;
   setBooths();
   if((char.avatar.checkItem(fakeVomitNum) || char.avatar.checkEvent("boardwalk_usedVomit")) && !char.avatar.checkItem(prize1Num))
   {
      setNeedRabbitFoot();
   }
   else if(char.avatar.checkEvent("boardwalk_sawBill"))
   {
      setWalkers();
   }
   else if(char.avatar.checkEvent("boardwalk_startedQuest"))
   {
      setQuestStarted();
      setWalkers();
   }
   else
   {
      setStart();
   }
   if(char.avatar.checkItem(medallionNum))
   {
      MrJefferson._visible = false;
      MrsJefferson._visible = false;
      delete MrJefferson.onEnterFrame;
      delete MrsJefferson.onEnterFrame;
   }
}
function init2()
{
}
function setFlags()
{
   flag2.flag.gotoAndStop(2);
   flag3.flag.gotoAndStop(3);
   flag2.gotoAndPlay(5);
}
function setBooths()
{
   GameWorker1.fileName = "PingPong.swf";
   GameWorker2.fileName = "fastBall.swf";
   GameWorker3.fileName = "WaterGun.swf";
   GameWorker4.fileName = "Ringtoss.swf";
   GameWorker5.fileName = "Milkjugs.swf";
   GameWorker1.talkyText = "Try your luck for\nonly one token!";
   GameWorker2.talkyText = "One token to test\nyour skill!";
   GameWorker3.talkyText = "One token, please.";
   GameWorker4.talkyText = "Step right up!\nOne token!";
   GameWorker5.talkyText = "Let\'s see your token.";
   GameWorker1.loseText = "Looks like you\'re low on luck.";
   GameWorker2.loseText = "Sorry, you guessed wrong.";
   GameWorker3.loseText = "You lose.";
   GameWorker4.loseText = "Too bad. Want to try again?";
   GameWorker5.loseText = "Close, but no cigar.";
   GameWorker1.winText = "Wow, I can\'t believe you\nwon! Here\'s your prize.";
   GameWorker2.winText = "You\'re a winner!\nHere\'s your prize.";
   GameWorker3.winText = "You won. Now take\nyour prize and go.";
   GameWorker4.winText = "Nice job! Here\'s your prize.";
   GameWorker5.winText = "Congratulations. Here\'s\nwhat you get.";
   i = 1;
   while(i <= 5)
   {
      worker = this["GameWorker" + i];
      worker.prizeNum = this["prize" + i + "Num"];
      if(char.avatar.checkItem(worker.prizeNum))
      {
         worker.talkyText = "You already won the prize.\nWant to play again?";
      }
      booth = this["booth" + i];
      booth.worker = worker;
      booth._alpha = 0;
      booth.onRollOver = _root.useArrow;
      booth.onRelease = function()
      {
         this.worker.onPress();
      };
      worker.targetFunction = function()
      {
         this.interaction = "phrase";
         this.sayFunction = function()
         {
            delete this.sayFunction;
            if(sharedContent.cookie.userData.boardwalkData.tokens > 0)
            {
               this.interaction = "chat";
               _root.showChat(char);
               _root.loadChat(this);
            }
            else
            {
               _root.manualSay(char,"I don\'t have any tokens.");
            }
         };
      };
      worker.q2 = "Ok.";
      worker.a2 = "Let\'s play!";
      worker.q3 = "No, thanks.";
      worker.a3 = "Come back when you\'re ready.";
      worker.askFunction2 = function()
      {
         _root.takeClick._visible = true;
         sharedContent.removeToken();
      };
      worker.chatFunction2 = function()
      {
         this.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
            _root.popup("Boardwalk/" + this.fileName,true,true);
            curWorker = this;
         };
      };
      worker.setMask(this["mask" + i]);
      i++;
   }
}
function winGame()
{
   _root.closePopup();
   _root.takeClick._visible = true;
   _root.manualSay(curWorker,curWorker.winText);
   curWorker.sayFunction = function()
   {
      delete this.sayFunction;
      if(!char.avatar.checkItem(this.prizeNum))
      {
         char.avatar.getItem(this.prizeNum);
         curWorker.talkyText = "You already won the prize.\nWant to play again?";
      }
      _root.pickedItem = this.prizeNum;
      _root.popup("getcard.swf");
      getFunction = function()
      {
         delete getFunction;
         checkGamesWon();
      };
   };
}
function loseGame()
{
   _root.closePopup();
   _root.manualSay(curWorker,curWorker.loseText);
   if(curWorker == GameWorker1)
   {
      _root.takeClick._visible = true;
      curWorker.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char,"This game is rigged!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            char.action("angry");
            _root.takeClick._visible = false;
         };
      };
   }
}
function checkGamesWon()
{
   allGamesWon = true;
   i = 1;
   while(i <= 5)
   {
      checkWorker = this["GameWorker" + i];
      if(!char.avatar.checkItem(checkWorker.prizeNum))
      {
         allGamesWon = false;
      }
      i++;
   }
   if(allGamesWon && !char.avatar.checkItem(jumboPrizeNum) && !char.avatar.checkItem(helicopterNum))
   {
      _root.manualSay(curWorker,"It looks like you\'ve won\nevery game on the boardwalk,\nso you also get the jumbo prize!");
      curWorker.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         char.avatar.getItem(jumboPrizeNum);
         _root.pickedItem = jumboPrizeNum;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            if(curWorker == GameWorker1 && Greg._visible)
            {
               _root.manualSay(Greg,"You got the\njumbo prize!");
            }
         };
      };
   }
   else
   {
      _root.takeClick._visible = false;
      if(curWorker == GameWorker1 && Greg._visible)
      {
         _root.manualSay(Greg,"I don\'t believe it!");
      }
   }
}
function setWalkers()
{
   MrsJefferson.followPlayer(MrJefferson);
   MrsJefferson.maxSpeed = MrsJefferson.walkMaxSpeed = 3;
   MrsJefferson.interaction = "phrase";
   MrsJefferson.talkyText = "My husband doesn\'t think\nGreg is a good influence!";
   MrJefferson.Static = false;
   MrJefferson.maxLeft = leftTarget._x;
   MrJefferson.maxRight = rightTarget._x;
   MrJefferson.maxSpeed = MrJefferson.walkMaxSpeed = 3;
   MrJefferson.interaction = "phrase";
   MrJefferson.talkyText = "Rowley is off running around\nwith that Greg kid.";
   MrJefferson.onRollOver = function()
   {
      _root.useArrow();
      this.clickTarget(this._x,this._y);
   };
   Lifeguard.Static = false;
   Lifeguard.maxLeft = leftTarget._x;
   Lifeguard.maxRight = rightTarget._x;
   Lifeguard.interaction = "phrase";
   Lifeguard.talkyText = "Beautiful day, isn\'t it?";
   HairyGuy.Static = false;
   HairyGuy.maxLeft = leftTarget._x;
   HairyGuy.maxRight = rightTarget._x;
   HairyGuy.interaction = "phrase";
   HairyGuy.talkyText = "Can\'t you see I\'m busy?";
   DivingGirl.Static = false;
   DivingGirl.maxLeft = leftTarget._x;
   DivingGirl.maxRight = rightTarget._x;
   DivingGirl.interaction = "phrase";
   DivingGirl.talkyText = "I come here every day!";
}
function setStart()
{
   char._x = 360;
   char._y = 423;
   Rowley._visible = true;
   Greg._visible = true;
   VillainTeen1._visible = true;
   VillainTeen2._visible = true;
   Rowley.onEnterFrame = Rowley.savedEnterFrame;
   Greg.onEnterFrame = Greg.savedEnterFrame;
   VillainTeen1.onEnterFrame = VillainTeen1.savedEnterFrame;
   VillainTeen2.onEnterFrame = VillainTeen2.savedEnterFrame;
   booth1._visible = false;
   createEmptyMovieClip("forceTalk",getNextHighestDepth());
   forceTalk.onEnterFrame = function()
   {
      if(char._x < 50 || char._x > Greg._x - 50)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         Greg.onPress();
      }
   };
   Greg.avatar.hand.gotoAndStop(2);
   Greg.interaction = "phrase";
   Greg.talkyText = "This game is rigged!\nAnd I\'m already down to\nmy last twenty dollars.";
   Greg.targetFunction = function()
   {
      _root.takeClick._visible = true;
      delete forceTalk.onEnterFrame;
   };
   Greg.sayFunction = function()
   {
      delete this.sayFunction;
      showBill();
   };
   Rowley.interaction = "phrase";
   Rowley.talkyText = "Greg can\'t win that game,\nbut I think it\'s easy.";
}
function showBill()
{
   _root.takeClick._visible = true;
   Greg.droppingDollar = true;
   Greg.action("dollar");
}
function releaseDollar()
{
   wind._visible = true;
   wind.play();
}
function blowAwayDollar()
{
   Greg.avatar.hand.gotoAndStop(1);
   Greg._xscale = - Greg.charScale;
   panChar = bill;
   bill._x = Greg._x;
   bill._y = bill.by = Greg._y - 160;
   bill.totalDistance = VillainTeen1._x - Greg._x;
   bill.onEnterFrame = moveBill;
   char._xscale = - char.charScale;
}
function moveBill()
{
   this._x += 15;
   this._y = this.by - 200 * Math.sin(3.141592653589793 * (this._x - Greg._x) / this.totalDistance);
   this._rotation = -720 * (this._x - Greg._x) / this.totalDistance;
   if(this._x > VillainTeen1._x - 200 && !this.startedCatch)
   {
      this.startedCatch = true;
      VillainTeen1.action("catch");
   }
   if(this._x >= VillainTeen1._x - 70)
   {
      delete this.onEnterFrame;
      this._visible = false;
      panChar = VillainTeen1;
   }
}
function finishCatch()
{
   _root.manualSay(VillainTeen1,"Score!");
   VillainTeen1.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = Greg;
      bill.wait = 0;
      bill.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 20)
         {
            delete this.onEnterFrame;
            _root.manualSay(Greg,"Hey, that\'s my money!");
            Greg.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = VillainTeen1;
               bill.wait = 0;
               bill.onEnterFrame = function()
               {
                  this.wait++;
                  if(this.wait > 20)
                  {
                     delete this.onEnterFrame;
                     _root.manualSay(VillainTeen1,"Finders keepers, dude!");
                     VillainTeen1.sayFunction = function()
                     {
                        VillainTeen1.maxSpeed = 18;
                        VillainTeen2.maxSpeed = 18;
                        VillainTeen1.canRun = true;
                        VillainTeen2.canRun = true;
                        VillainTeen1.clickClipTarget(rightTarget);
                        VillainTeen2.clickClipTarget(rightTarget);
                        bill.wait = 0;
                        bill.onEnterFrame = function()
                        {
                           this.wait++;
                           if(this.wait > 360)
                           {
                              delete this.onEnterFrame;
                              finishStart();
                           }
                           else if(this.wait == 300)
                           {
                              panChar = char;
                           }
                           else if(this.wait == 110)
                           {
                              panChar = Greg;
                              Greg.clickClipTarget(rightTarget);
                              Greg.maxSpeed = Greg.runMaxSpeed;
                              Greg.canRun = true;
                           }
                        };
                     };
                  }
               };
            };
         }
      };
   };
}
function finishStart()
{
   setQuestStarted();
   Rowley.onPress();
   char.avatar.completeEvent("boardwalk_startedQuest");
   booth1._visible = true;
   Rowley.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char,"I\'ll see what I can do.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         setWalkers();
         _root.takeClick._visible = false;
         Greg._visible = false;
         VillainTeen1._visible = false;
         VillainTeen2._visible = false;
         delete Greg.onEnterFrame;
         delete VillainTeen1.onEnterFrame;
         delete VillainTeen2.onEnterFrame;
      };
   };
}
function setQuestStarted()
{
   Rowley._visible = true;
   Rowley.onEnterFrame = Rowley.savedEnterFrame;
   Rowley.interaction = "phrase";
   Rowley.talkyText = "I\'d help, but those\nbig kids looked pretty\nscary. Will you help?";
   Rowley.sayFunction = function()
   {
      _root.manualSay(char,"I\'ll see what I can do.");
   };
}
function setNeedRabbitFoot()
{
   Greg._visible = true;
   Greg.onEnterFrame = Greg.savedEnterFrame;
   Greg._x = Greg.targetX = 462;
   Greg._xscale = - Greg.charScale;
   Greg.interaction = "phrase";
   Greg.talkyText = "This game is impossible to win,\nunless you can get Rowley\'s\nlucky rabbit foot.";
}
baseGround = 1114;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 654;
isOutdoor = true;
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
setFlags();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
