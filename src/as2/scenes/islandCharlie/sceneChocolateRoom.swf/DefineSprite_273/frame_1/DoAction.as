function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.isMasked = true;
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 7489323, "open", "wkgloop01", "wkgloop01", 1, "wkgloop01", "wkgloop01", "wkgloop01", 1, 1, "wkgloop01", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 7489323, "open", "wkmsgloop", "freckles", 1, "wkmsgloop", "wkmsgloop", 1, 1, 1, "wkmsgloop", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 7829367, "open", "wkwonka", "wkwonka", 1, "wkwonka", "wkwonka", "wkwonka", 1, "wkwonka", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 16106581, "open", "wkolmale", 1, 1, "wkolmale", "wkolmale", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 16113531, "open", "steamSully", 1, 1, "wkolfemale", "wkolfemale", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, 1, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 16106581, "open", "wkolmale", 1, 1, "wkolmale", "wkolmale", 1, 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 7489323, "open", "wkgloop01", "wkgloop01", 1, "wkgloop01", "wkgloop01", "wkgloop01", 1, 1, "wkgloop01", 1);
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 14408667, "open", "wkgrmpa", "mtcleveland", 1, "wkgrmpa", "wkgrmpa", "astromanure", 1, 1, "wkgrmpa", 1);
   char9.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char5.charScale = char5._xscale = char5._yscale = 60;
   char4.charScale = char4._xscale = char4._yscale = 60;
   char7.charScale = char7._xscale = char7._yscale = 60;
   char2._xscale = char7._xscale = char8._xscale = char9._xscale = -100;
   charname = char.avatar.loadName();
   char4.Static = true;
   char4.targetHor = true;
   char4.checkHits = true;
   char5.Static = true;
   char5.targetHor = true;
   char5.checkHits = true;
   char7.Static = true;
   char7.targetHor = true;
   char7.checkHits = true;
   char2.Static = true;
   char2.targetHor = true;
   char2.checkHits = true;
   char8.Static = true;
   char8.targetHor = true;
   char8.checkHits = true;
   char3.targetHor = true;
   char3.checkHits = true;
   char6.targetHor = true;
   char6.checkHits = true;
   delete char1.onPress;
   delete char1.onRollOver;
   delete char8.onPress;
   delete char8.onRollOver;
   delete char5.onPress;
   delete char5.onRollOver;
   char6._visible = false;
   char7._visible = false;
   char9._visible = false;
   turnCnt = 0;
   char1._visible = false;
   char2.avatar.loopCry = true;
   char6.avatar.loopCry = true;
   if(char.avatar.checkEvent("charlie_turnedValve0") && char.avatar.checkEvent("charlie_turnedValve1") && char.avatar.checkEvent("charlie_turnedValve2") && !char.avatar.checkEvent("charlie_turnedValves"))
   {
      char.avatar.completeEvent("charlie_turnedValves");
   }
   if(char.avatar.checkEvent("charlie_turnedValves"))
   {
      char1._visible = false;
      char2._visible = false;
      char8._visible = false;
      for(i = 0; i < 12; i++)
      {
         this["bar" + i].speedNum = 30;
      }
      for(i = 0; i < 3; i++)
      {
         this["ch" + i].gotoAndStop("end");
      }
   }
   if(char.avatar.checkItem(medalNum))
   {
      char6._visible = true;
      char9._visible = false;
      char6._x = char6.targetX = 780;
      char6.targetY = char6._y = 1315;
      char3._x = char3.targetX = 980;
      char3.targetY = char3._y = 1315;
      char6.interaction = "phrase";
      char6.talkyText = "Thanks for saving me!";
      char9.interaction = "phrase";
      char9.talkyText = "Thanks for saving Charlie!";
   }
   if(char.avatar.checkEvent("charlie_wonJuicingGame") && char.avatar.checkEvent("charlie_rescuedMike") && char.avatar.checkEvent("charlie_rescuedVeruca") && char.avatar.checkEvent("charlie_rescuedAugustus"))
   {
      if(!char.avatar.checkEvent("charlie_savedCharlie"))
      {
         char3._x = char3.targetX = 1481;
         char3.targetY = char3._y = 1366;
         char9._visible = true;
         char9.interaction = "phrase";
         char9.talkyText = "You've got to help Charlie!";
         if(char.avatar.checkEvent("charlie_charlieFloated"))
         {
            doChat();
            ledge._x = 2640;
            hitmove._x = 2633;
         }
         else
         {
            char6._visible = true;
            _root.takeClick._visible = true;
            char.clickClipTarget(hit1);
            hit1.targetFunction = function()
            {
               panChar = char3;
               _root.manualSay(char3, "There you are! I must thank\nyou for your help. Now, the\ntour is almost over, and I\nhave a surprise for you both.");
               char3.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char3, "One of you will be given the\nkeys to the factory! But first – ");
                  char3.sayFunction = function()
                  {
                     delete this.sayFunction;
                     panChar = char6;
                     shakeRock();
                  };
               };
            };
         }
      }
      else if(!char.avatar.checkItem(medalNum))
      {
         _root.takeClick._visible = true;
         char6._visible = true;
         char9._visible = true;
         char6._x = char6.targetX = 340;
         char6.targetY = char6._y = 1455;
         char3._x = char3.targetX = 980;
         char3.targetY = char3._y = 1315;
         char6.interaction = "phrase";
         char6.talkyText = "Thanks for saving me!";
         char9.interaction = "phrase";
         char9.talkyText = "Thanks for saving Charlie!";
         char.clickClipTarget(hit3);
         char6.clickTarget(780);
         hit3.targetFunction = function()
         {
            _root.manualSay(char3, "Well done! You chose the harder\npath, and shall be justly\nrewarded. Charlie, I give\nyou the keys to the factory.");
            char3.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char3, charname + ", you have much else to\ndo in Poptropica. To you, I give a\nlifetime supply of chocolate, and\nan open invitation to visit my\nfactory whenever you’d like.");
               char3.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char3, "Oh, and this medallion, of course.");
                  char3.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.pickedItem = medalNum;
                     char.avatar.getItem(medalNum);
                     _root.popup("congratsBonus.swf", true);
                     getFunction = function()
                     {
                        delete getFunction;
                        char2.interaction = "phrase";
                        char2.talkyText = "Bring those recipes back to me!";
                        startBonusChat();
                     };
                  };
               };
               dobonuschat = true;
            };
         };
      }
      else if(char.avatar.checkItem(medalNum) && !char.avatar.checkEvent("charlie_day2Start"))
      {
         if(!char.avatar.checkEvent("charlie_bonusChat"))
         {
            startBonusChat();
            dobonuschat = true;
         }
         else
         {
            elevator._y = 947;
            startBonusQuest();
            dobonuschat = false;
         }
      }
      else if(char.avatar.checkItem(medalNum) && char.avatar.checkEvent("charlie_day2Start"))
      {
         dobonuschat = false;
         elevator._y = 947;
         if(char.avatar.checkEvent("charlie_day2Complete"))
         {
            char3.interaction = "phrase";
            char3.talkyText = "Use the Heli-gum carefully...";
         }
         else
         {
            continueBonusQuest();
         }
      }
   }
   else if(char.avatar.checkEvent("charlie_turnedValves"))
   {
      char3.interaction = "phrase";
      char3.talkyText = "Hmm...What do you suppose\nhappened to that greedy boy?";
   }
   else
   {
      if(!char.avatar.checkEvent("charlie_watchedAugustus"))
      {
         _root.takeClick._visible = true;
         panChar = char8;
         _root.manualSay(char8, "Chocolate! So much chocolate!");
         char8.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char2;
            char8.canRun = true;
            char8.maxSpeed = char8.runMaxSpeed * 0.5;
            char8.clickTarget(1800);
            checkPosition();
            _root.manualSay(char2, "Augustus, honey, wait!");
            char2.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char8;
               char2.avatar.gotoAndPlay("cry");
            };
         };
      }
      else
      {
         char2.avatar.gotoAndPlay("cry");
         char8._visible = false;
         char1._visible = true;
         char1._y = char1.targetY = 1420;
      }
      doorhitter.onRollOver = _root.useArrow;
      doorhitter.onRelease = function()
      {
         char.clickClipTarget(this);
         _root.manualSay(char, "It's locked.");
      };
      char3.interaction = "phrase";
      char3.talkyText = "We've got to get him out\nof these pipes before\nhe gets stuck for good!";
      delete char1.onEnterFrame;
      char1.avatar.gotoAndPlay("sit");
      char2.interaction = "phrase";
      char2.talkyText = "Oh, my dear, sweet boy.\nHe’ll be drowned if we\ndon’t get him out of there!";
      char2.sayFunction = function()
      {
         char2.avatar.gotoAndPlay("cry");
      };
      for(i = 7; i < 12; i++)
      {
         this["bar" + i]._visible = false;
      }
      for(i = 0; i < 3; i++)
      {
         if(!char.avatar.checkEvent("charlie_turnedValve" + i))
         {
            this["valve" + i].num = i;
            this["valve" + i].onRollOver = _root.useArrow;
            this["valve" + i].onRelease = function()
            {
               char.avatar.completeEvent("charlie_turnedValve" + this.num);
               _root.takeClick._visible = true;
               panChar = this._parent["ch" + this.num];
               for(j = 0; j < 12; j++)
               {
                  this._parent["bar" + j].speedNum += 10;
               }
               this.rotateTo(-145, 1, "easeOutSine");
               this._parent["ch" + this.num].gotoAndPlay(2);
               delete this.onRollOver;
               delete this.onRelease;
               turnCnt++;
            };
         }
         else
         {
            for(j = 0; j < 12; j++)
            {
               this["bar" + j].speedNum += 10;
            }
            this["valve" + i]._rotation = -145;
            this["ch" + i].gotoAndStop("end");
            turnCnt++;
            if(i == 0)
            {
               bar11._visible = true;
            }
            else if(i == 1)
            {
               bar7._visible = bar8._visible = true;
            }
            else if(i == 2)
            {
               bar9._visible = bar10._visible = true;
            }
         }
      }
      if(turnCnt == 1)
      {
         char1._y = char1.targetY = 900;
      }
      if(turnCnt == 2)
      {
         char1._y = char1.targetY = 658;
      }
   }
}
function init2()
{
}
function checkPosition()
{
   this.onEnterFrame = function()
   {
      if(char8._x >= 1800)
      {
         delete this.onEnterFrame;
         char8.clickTarget(1318);
         checkTube();
      }
   };
}
function checkTube()
{
   startY = 1477;
   this.onEnterFrame = function()
   {
      if(char8._x <= 1800)
      {
         if(char8._x <= 1318)
         {
            delete this.onEnterFrame;
            char1._visible = true;
            panChar = char1;
            char1.tween("_y", 1420, 1, "easeOutSine", 0, returnPlayer);
            char8._visible = false;
         }
         startY++;
         char8.targetY = char8._y = startY;
      }
   };
}
function returnPlayer()
{
   panChar = char;
   _root.takeClick._visible = false;
   char.avatar.completeEvent("charlie_watchedAugustus");
}
function doChat()
{
   char3.interaction = "chat";
   char3.q2 = "I will take the keys.";
   char3.a2 = "I could never entrust my factory to\nsomeone who would act so selfishly!\nTo the salt mines with you!";
   char3.q3 = "I will save Charlie.";
   char3.a3 = "Go! Save him!";
   char3.askFunction2 = function()
   {
      _root.takeClick._visible = true;
      char4.targetX = char4._x = 1820;
      char4.targetY = char4._y = 866;
      char5.targetX = char5._x = 1783;
      char5.targetY = char5._y = 866;
      _root.manualSay(char3, "I could never entrust my factory to\nsomeone who would act so selfishly!\nTo the salt mines with you!");
      char.maxSpeed = char.walkMaxSpeed;
      char5.maxSpeed = char5.walkMaxSpeed;
      char4.maxSpeed = char4.walkMaxSpeed;
      char5.clickTarget(1430);
      char4.clickTarget(1470);
      char3.sayFunction = function()
      {
         char5.clickTarget(0);
         char4.clickTarget(30);
         char.clickClipTarget(hit2);
         attachMovie("Overlay", "overlay", getNextHighestDepth());
         overlay._x = char._x;
         overlay._y = char._y;
         overlay._alpha = 0;
         overlay.onEnterFrame = function()
         {
            this._x = char._x;
            this._y = char._y;
            this._alpha += 2;
            if(this._alpha >= 100)
            {
               delete this.onEnterFrame;
               char.loadScene("ChocolateRoom", 396, 1350, "Charlie");
            }
         };
      };
   };
   char3.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      attachMovie("Overlay", "overlay", getNextHighestDepth());
      overlay._x = char._x;
      overlay._y = char._y;
      overlay._alpha = 0;
      cnt = 0;
      overlay.onEnterFrame = function()
      {
         if(cnt > 60)
         {
            this._x = char._x - 200;
            this._y = char._y - 50;
            this._alpha += 2;
            if(this._alpha >= 100)
            {
               delete this.onEnterFrame;
               char.loadScene("RiverChase", 99, 390, "Charlie");
            }
         }
         cnt++;
      };
   };
}
function doWaterCheck()
{
   this.onEnterFrame = function()
   {
      if(char.currentHit == swmHit && char.vSpeed == 0)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         char.gotoAndPlay("float");
         wallHit._y -= 500;
         char.clickClipTarget(hit5);
         attachMovie("Overlay", "overlay", getNextHighestDepth());
         overlay._x = char._x;
         overlay._y = char._y;
         overlay._alpha = 0;
         overlay.onEnterFrame = function()
         {
            this._x = char._x - 200;
            this._y = char._y - 50;
            this._alpha += 2;
            if(this._alpha >= 100)
            {
               delete this.onEnterFrame;
               char.loadScene("RiverChase", 99, 390, "Charlie");
            }
         };
      }
   };
}
function shakeRock()
{
   ledge.t = 0;
   ledge.cnt = 0;
   char6.action("grief");
   char6.avatar.mouthFrame = "cry";
   char3._xscale = -char3._xscale;
   ledge.onEnterFrame = function()
   {
      this.t += 1.5;
      _y = 2 * Math.sin(this.t);
      this.cnt++;
      if(this.cnt > 80)
      {
         delete this.onEnterFrame;
         driftCharlie();
      }
   };
}
function driftCharlie()
{
   char6.avatar.gotoAndPlay("cry");
   char6.avatar.head.mouth.gotoAndPlay("cry");
   ledge.tween("_x", 2640, 5, "easeInQuad");
   hitmove.tween("_x", 2633, 5, "easeInQuad");
   this.onEnterFrame = function()
   {
      char6.targetX = char6._x = hitmove._x;
   };
   pauseIt1 = setInterval(function()
   {
      clearInterval(pauseIt1);
      _root.manualSay(char6, "Help!");
      char6.sayFunction = function()
      {
         delete this.sayFunction;
         char6.avatar.gotoAndPlay("cry");
         pauseIt2 = setInterval(function()
         {
            clearInterval(pauseIt2);
            panChar = char3;
            char3._xscale = -char3._xscale;
            _root.manualSay(char3, "Well, I was going to ask the\nboth of you to convince me why\nyou should get the keys, but\nit looks like the decision\nhas been made for me!");
            char3.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char;
               _root.manualSay(char, "Shouldn’t we help him?");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
                  panChar = char3;
                  _root.manualSay(char3, "It’s up to you: rescue Charlie, or\ntake the keys to the factory. All\nthe same to me which you choose.");
                  char3.sayFunction = function()
                  {
                     delete this.sayFunction;
                     panChar = char;
                     _root.takeClick._visible = false;
                     delete this.onEnterFrame;
                     char.avatar.completeEvent("charlie_charlieFloated");
                     doChat();
                  };
               };
            };
         }, 1000);
      };
   }, 1000);
}
function checkDone()
{
   panChar = char1;
   if(turnCnt == 1)
   {
      char1.tween("_y", 900, 2, "easeOutSine", 0.5, checkFinish);
   }
   if(turnCnt == 2)
   {
      char1.tween("_y", 658, 1, "easeOutSine", 0.5, checkFinish);
   }
   if(turnCnt == 3)
   {
      char1.tween("_y", 473, 0.5, "easeOutSine", 0.5, done1);
      char1.tween("_x", 1000, 1, "easeOutSine", 1.5, done2);
      char1.tween("_y", -100, 1.5, "easeOutSine", 2.5, checkFinish);
   }
}
function done1()
{
   char1._rotation = -90;
   char1._y = 393;
}
function done2()
{
   char1._rotation = 7.5;
   char1._y = 428;
   char1._x = 915;
}
function checkFinish()
{
   if(char.avatar.checkEvent("charlie_turnedValve0") && char.avatar.checkEvent("charlie_turnedValve1") && char.avatar.checkEvent("charlie_turnedValve2"))
   {
      panChar = char2;
      _root.manualSay(char2, "Where did he go?");
      char4.clickTarget(768);
      char5.clickTarget(738);
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = char5;
         char.avatar.completeEvent("charlie_turnedValves");
         _root.manualSay(char5, "Augustus Gloop! Augustus Gloop!\nThe great big greedy nincompoop!");
         char5.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char4, "How long could we allow this beast\nTo gorge and guzzle, feed and feast\nOn everything he wanted to?");
            char4.sayFunction = function()
            {
               delete this.sayFunction;
               panChar = char7;
               char4._visible = false;
               char7._visible = true;
               char2.clickTarget(1470);
               char7.clickTarget(1470);
               char5.clickTarget(1470);
               this.onEnterFrame = function()
               {
                  if(char2._x >= 1465)
                  {
                     _root.takeClick._visible = false;
                     panChar = char;
                     pauseIt2 = setInterval(function()
                     {
                        clearInterval(pauseIt2);
                        char2._visible = false;
                        char7._visible = false;
                        char5._visible = false;
                     }, 50);
                     char3.interaction = "phrase";
                     char3.talkyText = "Hmm...What do you suppose\nhappened to that greedy boy?";
                     delete this.onEnterFrame;
                     delete doorhitter.onRollOver;
                     delete doorhitter.onRelease;
                  }
               };
            };
         };
      };
   }
   else
   {
      pauseIt = setInterval(function()
      {
         clearInterval(pauseIt);
         _root.takeClick._visible = false;
         panChar = char;
      }, 1000);
   }
}
function startBonusChat()
{
   _root.takeClick._visible = true;
   char5._x = char5.targetX = 420;
   panChar = char5;
   char5.clickTarget(920);
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      char3.avatar.gotoAndPlay("sitstart");
      pauseIt1 = setInterval(function()
      {
         clearInterval(pauseIt1);
         _root.manualSay(char3, "You can’t be serious!\nThey took everything?");
         char3.sayFunction = function()
         {
            delete this.sayFunction;
            char5.action("grief");
            pauseIt2 = setInterval(function()
            {
               clearInterval(pauseIt2);
               _root.manualSay(char3, "The hair toffee?");
               char3.sayFunction = function()
               {
                  delete this.sayFunction;
                  char5.action("grief");
                  pauseIt3 = setInterval(function()
                  {
                     clearInterval(pauseIt3);
                     _root.manualSay(char3, "The everlasting gobstoppers?");
                     char3.sayFunction = function()
                     {
                        delete this.sayFunction;
                        char5.action("grief");
                        pauseIt4 = setInterval(function()
                        {
                           clearInterval(pauseIt4);
                           _root.manualSay(char3, "The whipple-scrumptious\nfudgemallow delights?");
                           char3.sayFunction = function()
                           {
                              delete this.sayFunction;
                              char5.action("grief");
                              pauseIt5 = setInterval(function()
                              {
                                 clearInterval(pauseIt5);
                                 _root.manualSay(char3, "This won’t do.\nThis won’t do at all!");
                                 char3.sayFunction = function()
                                 {
                                    delete this.sayFunction;
                                    char3.action("stand");
                                    _root.manualSay(char3, "My three biggest rivals –\nFickelgruber, Prodnose, and\nSlugworth – have infiltrated the\nfactory and absconded with my most\nimportant and secret-est recipes!");
                                    char3.sayFunction = function()
                                    {
                                       delete this.sayFunction;
                                       panChar = char;
                                       _root.manualSay(char, "What do we do?");
                                       char.sayFunction = function()
                                       {
                                          delete this.sayFunction;
                                          panChar = char3;
                                          _root.manualSay(char3, "We? *We* won’t be doing anything,\nmy young friend. You, however –");
                                          char3.sayFunction = function()
                                          {
                                             delete this.sayFunction;
                                             panChar = elevator;
                                             elevator.tween("_y", 947, 4, "easeOutSine", 0, doEnd);
                                          };
                                       };
                                    };
                                 };
                              }, 1300);
                           };
                        }, 1300);
                     };
                  }, 1300);
               };
            }, 1300);
         };
      }, 1300);
   }, 3000);
}
function doEnd()
{
   dobonuschat = false;
   panChar = char3;
   _root.manualSay(char3, "You will go after them, and\nbring those recipes back to me!");
   char3.sayFunction = function()
   {
      panChar = char;
      delete this.sayFunction;
      char.avatar.completeEvent("charlie_bonusChat");
      delete this.sayFunction;
      _root.takeClick._visible = false;
      startBonusQuest();
   };
}
function startBonusQuest()
{
   if(dobonuschat == true)
   {
      dobonuschat = false;
      startBonusChat();
   }
   else
   {
      char3.interaction = "phrase";
      char3.talkyText = "Bring those recipes back to me!";
      elevator.hit.onRollOver = _root.useArrow;
      elevator.hit.onRelease = function()
      {
         if(!char.avatar.checkEvent("charlie_day2Start"))
         {
            _root.takeClick._visible = false;
            _root.popup("Charlie/bonusQuest.swf", true);
         }
         else
         {
            _root.takeClick._visible = true;
            elevator.tween("_y", -322, 4, "easeInSine", 1, loadNew);
            delete char.onEnterFrame;
            char._y = char.targetY = 945;
            char._x = char.targetX = 890;
            char.tween("_y", -323, 4, "easeInSine", 1);
         }
      };
   }
}
function loadNew()
{
   char.loadScene("BonusQuest", 0, 0, "Charlie");
}
function continueBonusQuest()
{
   if(!char.avatar.checkEvent("charlie_day2Start"))
   {
      char3.interaction = "phrase";
      char3.talkyText = "Bring those recipes back to me!";
      _root.takeClick._visible = true;
      elevator.tween("_y", -322, 4, "easeInSine", 1, loadNew);
      delete char.onEnterFrame;
      char._y = char.targetY = 945;
      char._x = char.targetX = 890;
      char.tween("_y", -323, 4, "easeInSine", 1);
      char.avatar.completeEvent("charlie_day2Start");
      delete char3.sayFunction;
   }
   if(char.avatar.checkEvent("charlie_recoveredRecipes"))
   {
      elevator._visible = false;
      char3.interaction = "phrase";
      char3.talkyText = "You’ve saved the day again! I want\nto share with you a super-secret\nconfection that I’ve been\nworking on. Use it carefully.";
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         if(!char.avatar.checkEvent("charlie_day2Complete"))
         {
            char.avatar.completeEvent("charlie_day2Complete");
            delete this.sayFunction;
            _root.popup("Charlie/bonusQuestFinish.swf", true);
            char3.interaction = "phrase";
            char3.talkyText = "Use the Heli-gum carefully...";
         }
      };
   }
   else
   {
      startBonusQuest();
   }
}
function closeFunction()
{
   if(char.avatar.checkEvent("charlie_day2Start"))
   {
      continueBonusQuest();
   }
}
function useWonkaCane()
{
   if(char._x > char3._x - 300 && char._x < char3._x + 300)
   {
      char3.onPress();
      _root.manualSay(char3, "You hang onto that.\nIt might come in handy.");
   }
   else
   {
      _root.manualSay(char, "No need to use the cane here.");
   }
}
baseGround = 1480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Chocolate Room";
roomNo = 722;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
_global.$createTweenController = function()
{
   var _loc3_ = _root.createEmptyMovieClip("__tweenController__", 123432);
   _loc3_.$_tweenPropList = new Array();
   _loc3_.$_tTime = getTimer();
   _loc3_.onEnterFrame = _global.$updateTweens;
};
ASSetPropFlags(_global, "$createTweenController", 1, 0);
_global.$removeTweenController = function()
{
   delete _root.__tweenController__.$_tweenPropList;
   delete _root.__tweenController__.$_tTime;
   delete _root.__tweenController__.onEnterFrame;
   _root.__tweenController__.removeMovieClip();
};
ASSetPropFlags(_global, "$removeTweenController", 1, 0);
_global.$addTween = function(mtarget, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2, extras) /*: 35 5 6 13 29 28 10 30 33 31 34 */
{
   if(timeSeconds == undefined)
   {
      timeSeconds = 0;
   }
   if(animType == undefined || animType == "")
   {
      animType = "easeOutExpo";
   }
   if(delay == undefined)
   {
      delay = 0;
   }
   if(typeof prop == "string")
   {
      _loc7_ = [prop];
      _loc11_ = [mtarget[prop]];
      _loc9_ = [propDest];
   }
   else
   {
      _loc7_ = [];
      _loc11_ = [];
      _loc9_ = [];
      for(var _loc32_ in prop)
      {
         _loc11_.push(mtarget[prop[_loc32_]]);
      }
      for(var _loc32_ in prop)
      {
         _loc7_.push(prop[_loc32_]);
      }
      for(var _loc32_ in propDest)
      {
         _loc9_.push(propDest[_loc32_]);
      }
   }
   var _loc12_ = false;
   if(_root.__tweenController__ == undefined)
   {
      _global.$createTweenController();
   }
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc8_ = _root.__tweenController__.$_tTime;
   for(var _loc32_ in _loc11_)
   {
      if(_loc9_[_loc32_] != undefined && !mtarget.$_isTweenLocked)
      {
         if(mtarget.$_tweenCount > 0)
         {
            for(_loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
            {
               if(_loc4_[_loc3_]._targ == mtarget && _loc4_[_loc3_]._prop == _loc7_[_loc32_])
               {
                  if(_loc8_ + delay * 1000 < _loc4_[_loc3_]._timeDest)
                  {
                     _loc4_.splice(_loc3_, 1);
                     _loc3_--;
                     mtarget.$_tweenCount--;
                  }
               }
            }
         }
         _loc4_.push({_prop: _loc7_[_loc32_], _targ: mtarget, _propStart: undefined, _propDest: _loc9_[_loc32_], _timeStart: _loc8_, _timeDest: _loc8_ + timeSeconds * 1000, _animType: animType, _extra1: extra1, _extra2: extra2, _extras: extras, _delay: delay, _isPaused: false, _timePaused: 0, _callback: _loc12_ ? undefined : callback});
         mtarget.$_tweenCount = mtarget.$_tweenCount > 0 ? mtarget.$_tweenCount + 1 : 1;
         _loc12_ = true;
      }
   }
   ASSetPropFlags(mtarget, "$_tweenCount", 1, 0);
};
ASSetPropFlags(_global, "$addTween", 1, 0);
_global.$updateTweens = function() /*: 20 */
{
   var _loc8_ = this.$_tTime = getTimer();
   for(var _loc6_ = 0; _loc6_ < this.$_tweenPropList.length; _loc6_++)
   {
      _loc3_ = this.$_tweenPropList[_loc6_];
      if(_loc3_._targ.toString() == undefined)
      {
         this.$_tweenPropList.splice(_loc6_, 1);
         _loc6_--;
      }
      else if(_loc3_._timeStart + _loc3_._delay * 1000 <= _loc8_ && !_loc3_._isPaused)
      {
         if(_loc3_._propStart == undefined)
         {
            if(_loc3_._prop.substr(0, 10) == "__special_")
            {
               if(_loc3_._prop == "__special_mc_frame__")
               {
                  _loc3_._propStart = _loc3_._targ._currentframe;
               }
               else if(_loc3_._prop == "__special_mc_ra__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ra;
               }
               else if(_loc3_._prop == "__special_mc_rb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().rb;
               }
               else if(_loc3_._prop == "__special_mc_ga__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ga;
               }
               else if(_loc3_._prop == "__special_mc_gb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().gb;
               }
               else if(_loc3_._prop == "__special_mc_ba__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ba;
               }
               else if(_loc3_._prop == "__special_mc_bb__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().bb;
               }
               else if(_loc3_._prop == "__special_mc_aa__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().aa;
               }
               else if(_loc3_._prop == "__special_mc_ab__")
               {
                  _loc3_._propStart = new Color(_loc3_._targ).getTransform().ab;
               }
               else if(_loc3_._prop == "__special_text_r__")
               {
                  _loc3_._propStart = _loc3_._targ.textColor >> 16;
               }
               else if(_loc3_._prop == "__special_text_g__")
               {
                  _loc3_._propStart = (_loc3_._targ.textColor & 65280) >> 8;
               }
               else if(_loc3_._prop == "__special_text_b__")
               {
                  _loc3_._propStart = _loc3_._targ.textColor & 255;
               }
               else if(_loc3_._prop == "__special_sound_volume__")
               {
                  _loc3_._propStart = _loc3_._targ.getVolume();
               }
               else if(_loc3_._prop == "__special_sound_pan__")
               {
                  _loc3_._propStart = _loc3_._targ.getPan();
               }
               else if(_loc3_._prop == "__special_bst_t__")
               {
                  _loc3_._propStart = 0;
                  _loc3_._extras.__special_bst_ix__ = _loc3_._targ._x;
                  _loc3_._extras.__special_bst_iy__ = _loc3_._targ._y;
               }
               else if(_loc3_._prop == "__special_blur_x__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BlurFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_blur_y__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BlurFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_color__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].color;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 16777215;
                  }
               }
               else if(_loc3_._prop == "__special_glow_alpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].alpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_glow_blurX__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_blurY__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_glow_strength__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.GlowFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].strength;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_distance__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].distance;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_angle__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].angle;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 45;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_highlightColor__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].highlightColor;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 16777215;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_highlightAlpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].highlightAlpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_shadowColor__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].shadowColor;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_shadowAlpha__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].shadowAlpha;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_blurX__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurX;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_blurY__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].blurY;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 0;
                  }
               }
               else if(_loc3_._prop == "__special_bevel_strength__")
               {
                  for(_loc5_ = 0; _loc5_ < _loc3_._targ.filters.length; _loc5_++)
                  {
                     if(_loc3_._targ.filters[_loc5_] instanceof flash.filters.BevelFilter)
                     {
                        _loc3_._propStart = _loc3_._targ.filters[_loc5_].strength;
                     }
                  }
                  if(_loc3_._propStart == undefined)
                  {
                     _loc3_._propStart = 1;
                  }
               }
               else
               {
                  _loc3_._propStart = _loc3_._targ[_loc3_._prop];
               }
            }
            else
            {
               _loc3_._propStart = _loc3_._targ[_loc3_._prop];
            }
         }
         _loc10_ = _loc3_._timeDest + _loc3_._delay * 1000;
         if(_loc10_ <= _loc8_)
         {
            _loc4_ = _loc3_._propDest;
         }
         else
         {
            _loc4_ = _global.findTweenValue(_loc3_._propStart, _loc3_._propDest, _loc3_._timeStart, _loc8_ - _loc3_._delay * 1000, _loc3_._timeDest, _loc3_._animType, _loc3_._extra1, _loc3_._extra2);
         }
         _loc3_._targ[_loc3_._prop] = _loc3_._extras.mustRound ? Math.round(_loc4_) : _loc4_;
         if(_loc3_._prop == "__special_mc_frame__")
         {
            _loc3_._targ.gotoAndStop(Math.round(_loc4_));
         }
         else if(_loc3_._prop == "__special_mc_ra__")
         {
            new Color(_loc3_._targ).setTransform({ra: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_rb__")
         {
            new Color(_loc3_._targ).setTransform({rb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ga__")
         {
            new Color(_loc3_._targ).setTransform({ga: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_gb__")
         {
            new Color(_loc3_._targ).setTransform({gb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ba__")
         {
            new Color(_loc3_._targ).setTransform({ba: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_bb__")
         {
            new Color(_loc3_._targ).setTransform({bb: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_aa__")
         {
            new Color(_loc3_._targ).setTransform({aa: _loc4_});
         }
         else if(_loc3_._prop == "__special_mc_ab__")
         {
            new Color(_loc3_._targ).setTransform({ab: _loc4_});
         }
         if(_loc3_._prop == "__special_bst_t__")
         {
            _loc7_ = _loc3_._extras;
            _loc9_ = _global.findPointOnCurve(_loc7_.__special_bst_ix__, _loc7_.__special_bst_iy__, _loc7_.__special_bst_cx__, _loc7_.__special_bst_cy__, _loc7_.__special_bst_dx__, _loc7_.__special_bst_dy__, _loc4_);
            if(_loc3_._extras.mustRound)
            {
               _loc3_._targ._x = Math.round(_loc9_.x);
               _loc3_._targ._y = Math.round(_loc9_.y);
            }
            else
            {
               _loc3_._targ._x = _loc9_.x;
               _loc3_._targ._y = _loc9_.y;
            }
         }
         if(typeof _loc3_._targ != "movieclip" && _loc3_._prop == "__special_text_b__")
         {
            _loc3_._targ.textColor = (_loc3_._targ.__special_text_r__ << 16) + (_loc3_._targ.__special_text_g__ << 8) + _loc3_._targ.__special_text_b__;
         }
         if(_loc3_._prop == "__special_sound_volume__")
         {
            _loc3_._targ.setVolume(_loc4_);
         }
         if(_loc3_._prop == "__special_sound_pan__")
         {
            _loc3_._targ.setPan(_loc4_);
         }
         if(_loc3_._prop == "__special_blur_x__")
         {
            _global.$setFilterProperty(_loc3_._targ, "blur_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_blur_y__")
         {
            _global.$setFilterProperty(_loc3_._targ, "blur_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_color__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_color", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_alpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_alpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_blurX__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_blurY__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_glow_strength__")
         {
            _global.$setFilterProperty(_loc3_._targ, "glow_strength", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_distance__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_distance", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_angle__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_angle", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_highlightColor__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_highlightColor", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_highlightAlpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_highlightAlpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_shadowColor__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_shadowColor", _global.findTweenColor(_loc3_, _loc8_), _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_shadowAlpha__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_shadowAlpha", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_blurX__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_blurX", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_blurY__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_blurY", _loc4_, _loc3_._extras);
         }
         if(_loc3_._prop == "__special_bevel_strength__")
         {
            _global.$setFilterProperty(_loc3_._targ, "bevel_strength", _loc4_, _loc3_._extras);
         }
         if(_loc3_._targ.onTweenUpdate != undefined)
         {
            _loc3_._targ.onTweenUpdate(_loc3_._prop);
         }
         if(_loc10_ <= _loc8_)
         {
            if(_loc3_._targ.onTweenComplete != undefined)
            {
               _loc3_._targ.onTweenComplete(_loc3_._prop);
            }
            _global.$stopTween(_loc3_._targ, [_loc3_._prop], false);
            _loc6_--;
            if(_loc3_._callback != undefined)
            {
               if(_global.backwardCallbackTweening)
               {
                  _loc11_ = _loc3_._targ.createEmptyMovieClip("__child__", 122344);
                  _loc3_._callback.apply(_loc11_, null);
                  _loc11_.removeMovieClip();
               }
               else
               {
                  _loc3_._callback.apply(_loc3_._targ, null);
               }
            }
         }
      }
   }
   if(this.$_tweenPropList.length == 0)
   {
      _global.$removeTweenController();
   }
};
ASSetPropFlags(_global, "$updateTween", 1, 0);
_global.$stopTween = function(mtarget, props, wipeFuture)
{
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc7_ = undefined;
   for(var _loc9_ in _loc4_)
   {
      _loc7_ = _loc4_[_loc9_]._prop;
      for(_loc5_ = 0; _loc5_ < props.length || _loc5_ < 1 && props == undefined; _loc5_++)
      {
         if(_loc4_[_loc9_]._targ == mtarget && (_loc7_ == props[_loc5_] || props == undefined) && (wipeFuture || _loc4_[_loc9_]._timeDest + _loc4_[_loc9_]._delay * 1000 <= getTimer()))
         {
            switch(_loc7_)
            {
               case "__special_mc_frame__":
               case "__special_mc_ra__":
               case "__special_mc_rb__":
               case "__special_mc_ga__":
               case "__special_mc_gb__":
               case "__special_mc_ba__":
               case "__special_mc_bb__":
               case "__special_mc_aa__":
               case "__special_mc_ab__":
               case "__special_sound_volume__":
               case "__special_bst_t__":
                  delete mtarget[_loc7_];
                  break;
               case "__special_text_b__":
                  delete mtarget.__special_text_r__;
                  delete mtarget.__special_text_g__;
                  delete mtarget.__special_text_b__;
                  break;
            }
            _loc4_.splice(_loc9_, 1);
         }
      }
   }
   if(props == undefined)
   {
      delete mtarget.$_tweenCount;
   }
   else
   {
      mtarget.$_tweenCount = 0;
      for(var _loc9_ in _loc4_)
      {
         if(_loc4_[_loc9_]._targ == mtarget)
         {
            mtarget.$_tweenCount++;
         }
      }
      if(mtarget.$_tweenCount == 0)
      {
         delete mtarget.$_tweenCount;
      }
   }
   if(_loc4_.length == 0)
   {
      _global.$removeTweenController();
   }
};
ASSetPropFlags(_global, "$stopTween", 1, 0);
_global.$setFilterProperty = function(mtarget, propName, propValue, extras)
{
   var _loc1_ = undefined;
   var _loc7_ = false;
   var _loc3_ = [];
   for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
   {
      _loc3_.push(mtarget.filters[_loc1_]);
   }
   if(propName.substr(0, 5) == "blur_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.BlurFilter)
         {
            _loc3_[_loc1_][propName.substr(5)] = propValue;
            if(extras.__special_blur_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_blur_quality__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc9_ = undefined;
         _loc8_ = extras.__special_blur_quality__ == undefined ? 2 : extras.__special_blur_quality__;
         if(propName == "blur_blurX")
         {
            _loc9_ = new flash.filters.BlurFilter(propValue, 0, _loc8_);
         }
         if(propName == "blur_blurY")
         {
            _loc9_ = new flash.filters.BlurFilter(0, propValue, _loc8_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else if(propName.substr(0, 5) == "glow_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.GlowFilter)
         {
            _loc3_[_loc1_][propName.substr(5)] = propValue;
            if(extras.__special_glow_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_glow_quality__;
            }
            if(extras.__special_glow_inner__ != undefined)
            {
               _loc3_[_loc1_].inner = extras.__special_glow_inner__;
            }
            if(extras.__special_glow_knockout__ != undefined)
            {
               _loc3_[_loc1_].knockout = extras.__special_glow_knockout__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc8_ = extras.__special_glow_quality__ == undefined ? 2 : extras.__special_glow_quality__;
         _loc12_ = extras.__special_glow_inner__ == undefined ? false : extras.__special_glow_inner__;
         _loc10_ = extras.__special_glow_knockout__ == undefined ? false : extras.__special_glow_knockout__;
         if(propName == "glow_color")
         {
            _loc9_ = new flash.filters.GlowFilter(propValue, 1, 0, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_alpha")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, propValue, 0, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_blurX")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, propValue, 0, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_blurY")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, 0, propValue, 1, _loc8_, _loc12_, _loc10_);
         }
         if(propName == "glow_strength")
         {
            _loc9_ = new flash.filters.GlowFilter(16777215, 1, 0, 0, propValue, _loc8_, _loc12_, _loc10_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else if(propName.substr(0, 6) == "bevel_")
   {
      for(_loc1_ = 0; _loc1_ < mtarget.filters.length; _loc1_++)
      {
         if(_loc3_[_loc1_] instanceof flash.filters.BevelFilter)
         {
            _loc3_[_loc1_][propName.substr(6)] = propValue;
            if(extras.__special_bevel_quality__ != undefined)
            {
               _loc3_[_loc1_].quality = extras.__special_bevel_quality__;
            }
            if(extras.__special_bevel_type__ != undefined)
            {
               _loc3_[_loc1_].inner = extras.__special_bevel_type__;
            }
            if(extras.__special_bevel_knockout__ != undefined)
            {
               _loc3_[_loc1_].knockout = extras.__special_bevel_knockout__;
            }
            _loc7_ = true;
            break;
         }
      }
      if(!_loc7_)
      {
         _loc8_ = extras.__special_bevel_quality__ == undefined ? 2 : extras.__special_bevel_quality__;
         _loc11_ = extras.__special_bevel_type__ == undefined ? "inner" : extras.__special_bevel_type__;
         _loc10_ = extras.__special_bevel_knockout__ == undefined ? false : extras.__special_bevel_knockout__;
         if(propName == "bevel_distance")
         {
            _loc9_ = new flash.filters.BevelFilter(propValue, 45, 16777215, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_angle")
         {
            _loc9_ = new flash.filters.BevelFilter(0, propValue, 16777215, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_highlightColor")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, propValue, 1, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_highlightAlpha")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, propValue, 0, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_shadowColor")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, propValue, 1, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_shadowAlpha")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, propValue, 0, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_blurX")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, propValue, 0, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_blurY")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, 0, propValue, 1, _loc8_, _loc11_, _loc10_);
         }
         if(propName == "bevel_strength")
         {
            _loc9_ = new flash.filters.BevelFilter(0, 45, 16777215, 1, 0, 1, 0, 0, propValue, _loc8_, _loc11_, _loc10_);
         }
         _loc3_.push(_loc9_);
      }
   }
   else
   {
      return;
   }
   mtarget.filters = _loc3_;
};
MovieClip.prototype.tween = TextField.prototype.tween = Sound.prototype.tween = function(prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 3 5 6 9 7 4 10 8 */
{
   _global.$addTween(this, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "tween", 1, 0);
ASSetPropFlags(TextField.prototype, "tween", 1, 0);
ASSetPropFlags(Sound.prototype, "tween", 1, 0);
MovieClip.prototype.roundedTween = TextField.prototype.roundedTween = Sound.prototype.roundedTween = function(prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 6 7 10 8 5 11 9 */
{
   _global.$addTween(this, prop, propDest, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedTween", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedTween", 1, 0);
ASSetPropFlags(Sound.prototype, "roundedTween", 1, 0);
MovieClip.prototype.stopTween = TextField.prototype.stopTween = Sound.prototype.stopTween = function(props)
{
   if(typeof props == "string")
   {
      props = [props];
   }
   if(props != undefined)
   {
      for(_loc4_ = 1; _loc4_ < arguments.length; _loc4_++)
      {
         props.push(arguments[_loc4_]);
      }
   }
   _global.$stopTween(this, props, true);
};
ASSetPropFlags(MovieClip.prototype, "stopTween", 1, 0);
ASSetPropFlags(TextField.prototype, "stopTween", 1, 0);
ASSetPropFlags(Sound.prototype, "stopTween", 1, 0);
MovieClip.prototype.pauseTween = TextField.prototype.pauseTween = Sound.prototype.pauseTween = function(props)
{
   if(props != undefined)
   {
      if(typeof props == "string")
      {
         props = [props];
      }
      for(_loc6_ = 1; _loc6_ < Arguments.length; _loc6_++)
      {
         props.push(Arguments[_loc6_]);
      }
   }
   var _loc4_ = _root.__tweenController__.$_tweenPropList;
   var _loc5_ = undefined;
   for(var _loc7_ in _loc4_)
   {
      if(_loc4_[_loc7_]._targ == this && !_loc4_[_loc7_]._isPaused)
      {
         if(props != undefined)
         {
            _loc5_ = false;
            for(var _loc6_ in props)
            {
               if(props[_loc6_] == _loc4_[_loc7_]._prop)
               {
                  _loc5_ = true;
                  break;
               }
            }
         }
         if(props == undefined || _loc5_)
         {
            _loc4_[_loc7_]._isPaused = true;
            _loc4_[_loc7_]._timePaused = _root.__tweenController__.$_tTime;
         }
      }
   }
};
ASSetPropFlags(MovieClip.prototype, "pauseTween", 1, 0);
ASSetPropFlags(TextField.prototype, "pauseTween", 1, 0);
ASSetPropFlags(Sound.prototype, "pauseTween", 1, 0);
MovieClip.prototype.resumeTween = TextField.prototype.resumeTween = Sound.prototype.resumeTween = function(props)
{
   if(props != undefined)
   {
      if(typeof props == "string")
      {
         props = [props];
      }
      for(_loc7_ = 1; _loc7_ < Arguments.length; _loc7_++)
      {
         props.push(Arguments[_loc7_]);
      }
   }
   var _loc3_ = _root.__tweenController__.$_tweenPropList;
   var _loc5_ = undefined;
   var _loc6_ = undefined;
   for(var _loc8_ in _loc3_)
   {
      if(_loc3_[_loc8_]._targ == this && _loc3_[_loc8_]._isPaused)
      {
         if(props != undefined)
         {
            _loc5_ = false;
            for(var _loc7_ in props)
            {
               if(props[_loc7_] == _loc3_[_loc8_]._prop)
               {
                  _loc5_ = true;
                  break;
               }
            }
         }
         if(props == undefined || _loc5_)
         {
            _loc3_[_loc8_]._isPaused = false;
            _loc6_ = _root.__tweenController__.$_tTime - _loc3_[_loc8_]._timePaused;
            _loc3_[_loc8_]._timeStart += _loc6_;
            _loc3_[_loc8_]._timeDest += _loc6_;
            _loc3_[_loc8_]._timePaused = 0;
         }
      }
   }
};
ASSetPropFlags(MovieClip.prototype, "resumeTween", 1, 0);
ASSetPropFlags(TextField.prototype, "resumeTween", 1, 0);
ASSetPropFlags(Sound.prototype, "resumeTween", 1, 0);
MovieClip.prototype.lockTween = TextField.prototype.lockTween = Sound.prototype.lockTween = function()
{
   this.$_isTweenLocked = true;
   ASSetPropFlags(this, "this.$_isTweenLocked", 1, 0);
};
ASSetPropFlags(MovieClip.prototype, "lockTween", 1, 0);
ASSetPropFlags(TextField.prototype, "lockTween", 1, 0);
ASSetPropFlags(Sound.prototype, "lockTween", 1, 0);
MovieClip.prototype.unlockTween = TextField.prototype.unlockTween = Sound.prototype.unlockTween = function()
{
   delete this.$_isTweenLocked;
};
ASSetPropFlags(MovieClip.prototype, "unlockTween", 1, 0);
ASSetPropFlags(TextField.prototype, "unlockTween", 1, 0);
ASSetPropFlags(Sound.prototype, "unlockTween", 1, 0);
MovieClip.prototype.getTweens = TextField.prototype.getTweens = Sound.prototype.getTweens = function()
{
   return this.$_tweenCount;
};
ASSetPropFlags(MovieClip.prototype, "getTweens", 1, 0);
ASSetPropFlags(TextField.prototype, "getTweens", 1, 0);
ASSetPropFlags(Sound.prototype, "getTweens", 1, 0);
MovieClip.prototype.isTweening = TextField.prototype.isTweening = Sound.prototype.isTweening = function()
{
   return this.$_tweenCount > 0 ? true : false;
};
ASSetPropFlags(MovieClip.prototype, "isTweening", 1, 0);
ASSetPropFlags(TextField.prototype, "isTweening", 1, 0);
ASSetPropFlags(Sound.prototype, "isTweening", 1, 0);
MovieClip.prototype.alphaTo = TextField.prototype.alphaTo = function(propDest_a, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 5 4 8 6 3 9 7 */
{
   _global.$addTween(this, "_alpha", propDest_a, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "alphaTo", 1, 0);
ASSetPropFlags(TextField.prototype, "alphaTo", 1, 0);
MovieClip.prototype.frameTo = function(propDest_frame, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 9 4 7 5 3 8 6 */
{
   _global.$addTween(this, "__special_mc_frame__", propDest_frame, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "frameTo", 1, 0);
MovieClip.prototype.resizeTo = TextField.prototype.resizeTo = function(propDest_width, propDest_height, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 8 6 4 9 5 3 10 7 */
{
   _global.$addTween(this, ["_width", "_height"], [propDest_width, propDest_height], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "resizeTo", 1, 0);
ASSetPropFlags(TextField.prototype, "resizeTo", 1, 0);
MovieClip.prototype.rotateTo = TextField.prototype.rotateTo = function(propDest_rotation, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_rotation", propDest_rotation, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "rotateTo", 1, 0);
ASSetPropFlags(TextField.prototype, "rotateTo", 1, 0);
MovieClip.prototype.scaleTo = TextField.prototype.scaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, ["_xscale", "_yscale"], [propDest_scale, propDest_scale], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "scaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "scaleTo", 1, 0);
MovieClip.prototype.xScaleTo = TextField.prototype.xScaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_xscale", propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "xScaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xScaleTo", 1, 0);
MovieClip.prototype.yScaleTo = TextField.prototype.yScaleTo = function(propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_yscale", propDest_scale, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "yScaleTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yScaleTo", 1, 0);
TextField.prototype.scrollTo = function(propDest_scroll, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 5 4 8 6 3 9 7 */
{
   _global.$addTween(this, "scroll", propDest_scroll, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(TextField.prototype, "scrollTo", 1, 0);
MovieClip.prototype.slideTo = TextField.prototype.slideTo = function(propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 5 3 6 9 7 4 10 8 */
{
   _global.$addTween(this, ["_x", "_y"], [propDest_x, propDest_y], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "slideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "slideTo", 1, 0);
MovieClip.prototype.roundedSlideTo = TextField.prototype.roundedSlideTo = function(propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 6 4 7 10 8 5 11 9 */
{
   _global.$addTween(this, ["_x", "_y"], [propDest_x, propDest_y], timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedSlideTo", 1, 0);
MovieClip.prototype.xSlideTo = TextField.prototype.xSlideTo = function(propDest_x, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "_x", propDest_x, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "xSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xSlideTo", 1, 0);
MovieClip.prototype.roundedXSlideTo = TextField.prototype.roundedXSlideTo = function(propDest_x, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 5 6 9 7 4 10 8 */
{
   _global.$addTween(this, "_x", propDest_x, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedXSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedXSlideTo", 1, 0);
MovieClip.prototype.ySlideTo = TextField.prototype.ySlideTo = function(propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 3 5 8 6 4 9 7 */
{
   _global.$addTween(this, "_y", propDest_y, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(MovieClip.prototype, "ySlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "ySlideTo", 1, 0);
MovieClip.prototype.roundedYSlideTo = TextField.prototype.roundedYSlideTo = function(propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 11 4 6 9 7 5 10 8 */
{
   _global.$addTween(this, "_y", propDest_y, timeSeconds, animType, delay, callback, extra1, extra2, {mustRound: true});
};
ASSetPropFlags(MovieClip.prototype, "roundedYSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedYSlideTo", 1, 0);
MovieClip.prototype.bezierSlideTo = TextField.prototype.bezierSlideTo = function(cpoint_x, cpoint_y, propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 14 9 8 6 4 7 12 10 5 13 11 */
{
   var _loc3_ = new Object();
   _loc3_.__special_bst_ix__ = undefined;
   _loc3_.__special_bst_iy__ = undefined;
   _loc3_.__special_bst_cx__ = cpoint_x;
   _loc3_.__special_bst_cy__ = cpoint_y;
   _loc3_.__special_bst_dx__ = propDest_x;
   _loc3_.__special_bst_dy__ = propDest_y;
   _global.$addTween(this, "__special_bst_t__", 1, timeSeconds, animType, delay, callback, extra1, extra2, _loc3_);
};
ASSetPropFlags(MovieClip.prototype, "bezierSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "bezierSlideTo", 1, 0);
MovieClip.prototype.roundedBezierSlideTo = TextField.prototype.roundedBezierSlideTo = function(cpoint_x, cpoint_y, propDest_x, propDest_y, timeSeconds, animType, delay, callback, extra1, extra2) /*: 14 9 8 6 4 7 12 10 5 13 11 */
{
   var _loc3_ = new Object();
   _loc3_.__special_bst_ix__ = undefined;
   _loc3_.__special_bst_iy__ = undefined;
   _loc3_.__special_bst_cx__ = cpoint_x;
   _loc3_.__special_bst_cy__ = cpoint_y;
   _loc3_.__special_bst_dx__ = propDest_x;
   _loc3_.__special_bst_dy__ = propDest_y;
   _loc3_.mustRound = true;
   _global.$addTween(this, "__special_bst_t__", 1, timeSeconds, animType, delay, callback, extra1, extra2, _loc3_);
};
ASSetPropFlags(MovieClip.prototype, "roundedBezierSlideTo", 1, 0);
ASSetPropFlags(TextField.prototype, "roundedBezierSlideTo", 1, 0);
Sound.prototype.volumeTo = function(propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "__special_sound_volume__", propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(Sound.prototype, "volumeTo", 1, 0);
Sound.prototype.panTo = function(propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2) /*: 10 4 5 8 6 3 9 7 */
{
   _global.$addTween(this, "__special_sound_pan__", propDest_volume, timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(Sound.prototype, "panTo", 1, 0);
MovieClip.prototype.colorTo = function(propDest_color, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 2 7 10 8 6 11 9 */
{
   if(propDest_color == null)
   {
      this.colorTransformTo(100, 0, 100, 0, 100, 0, undefined, undefined, timeSeconds, animType, delay, callback, extra1, extra2);
   }
   else
   {
      _loc3_ = propDest_color >> 16;
      _loc5_ = (propDest_color & 65280) >> 8;
      _loc4_ = propDest_color & 255;
      this.colorTransformTo(0, _loc3_, 0, _loc5_, 0, _loc4_, undefined, undefined, timeSeconds, animType, delay, callback, extra1, extra2);
   }
};
ASSetPropFlags(MovieClip.prototype, "colorTo", 1, 0);
TextField.prototype.colorTo = function(propDest_color, timeSeconds, animType, delay, callback, extra1, extra2) /*: 13 5 8 11 9 7 12 10 */
{
   var _loc3_ = propDest_color >> 16;
   var _loc6_ = (propDest_color & 65280) >> 8;
   var _loc4_ = propDest_color & 255;
   _global.$addTween(this, ["__special_text_r__", "__special_text_g__", "__special_text_b__"], [_loc3_, _loc6_, _loc4_], timeSeconds, animType, delay, callback, extra1, extra2);
};
ASSetPropFlags(TextField.prototype, "colorTo", 1, 0);
MovieClip.prototype.colorTransformTo = function()
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_mc_ra__", "__special_mc_rb__", "__special_mc_ga__", "__special_mc_gb__", "__special_mc_ba__", "__special_mc_bb__", "__special_mc_aa__", "__special_mc_ab__"], [arguments[0].ra, arguments[0].rb, arguments[0].ga, arguments[0].gb, arguments[0].ba, arguments[0].bb, arguments[0].aa, arguments[0].ab], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6]);
   }
   else
   {
      _global.$addTween(this, ["__special_mc_ra__", "__special_mc_rb__", "__special_mc_ga__", "__special_mc_gb__", "__special_mc_ba__", "__special_mc_bb__", "__special_mc_aa__", "__special_mc_ab__"], [arguments[0], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[7]], arguments[8], arguments[9], arguments[10], arguments[11], arguments[12], arguments[13]);
   }
};
ASSetPropFlags(MovieClip.prototype, "colorTransformTo", 1, 0);
MovieClip.prototype.blurTo = TextField.prototype.blurTo = function() /*: 5 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [arguments[0].blurX, arguments[0].blurY], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_blur_quality__: arguments[0].quality});
   }
   else
   {
      _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [arguments[0], arguments[0]], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[7], {__special_blur_quality__: arguments[1]});
   }
};
ASSetPropFlags(MovieClip.prototype, "blurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "blurTo", 1, 0);
MovieClip.prototype.xyBlurTo = TextField.prototype.xyBlurTo = function(propDest_blurX, propDest_blurY, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 13 8 7 4 6 11 9 5 12 10 */
{
   _global.$addTween(this, ["__special_blur_x__", "__special_blur_y__"], [propDest_blurX, propDest_blurY], timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "xyBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyBlurTo", 1, 0);
MovieClip.prototype.xBlurTo = TextField.prototype.xBlurTo = function(propDest_blur, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 5 7 10 8 6 11 9 */
{
   _global.$addTween(this, "__special_blur_x__", propDest_blur, timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "xBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xBlurTo", 1, 0);
MovieClip.prototype.yBlurTo = TextField.prototype.yBlurTo = function(propDest_blur, quality, timeSeconds, animType, delay, callback, extra1, extra2) /*: 12 4 5 7 10 8 6 11 9 */
{
   _global.$addTween(this, "__special_blur_y__", propDest_blur, timeSeconds, animType, delay, callback, extra1, extra2, {__special_blur_quality__: quality});
};
ASSetPropFlags(MovieClip.prototype, "yBlurTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yBlurTo", 1, 0);
MovieClip.prototype.glowTo = TextField.prototype.glowTo = function() /*: 7 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [arguments[0].color, arguments[0].alpha, arguments[0].blurX, arguments[0].blurY, arguments[0].strength], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_glow_quality__: arguments[0].quality, __special_glow_inner__: arguments[0].inner, __special_glow_knockout__: arguments[0].knockout});
   }
   else
   {
      _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [arguments[0], arguments[1], arguments[2], arguments[2], arguments[3]], arguments[7], arguments[8], arguments[9], arguments[10], arguments[11], arguments[12], {__special_glow_quality__: arguments[4], __special_glow_inner__: arguments[5], __special_glow_knockout__: arguments[6]});
   }
};
ASSetPropFlags(MovieClip.prototype, "glowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "glowTo", 1, 0);
MovieClip.prototype.xyGlowTo = TextField.prototype.xyGlowTo = function(propDest_color, propDest_alpha, propDest_blurX, propDest_blurY, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 20 18 19 12 11 8 6 9 14 10 16 13 7 17 15 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_blurY__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blurX, propDest_blurY, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xyGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyGlowTo", 1, 0);
MovieClip.prototype.xGlowTo = TextField.prototype.xGlowTo = function(propDest_color, propDest_alpha, propDest_blur, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 19 17 18 6 9 7 10 13 11 15 12 8 16 14 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurX__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xGlowTo", 1, 0);
MovieClip.prototype.yGlowTo = TextField.prototype.yGlowTo = function(propDest_color, propDest_alpha, propDest_blur, propDest_strength, quality, inner, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 19 17 18 6 9 7 10 13 11 15 12 8 16 14 */
{
   _global.$addTween(this, ["__special_glow_color__", "__special_glow_alpha__", "__special_glow_blurY__", "__special_glow_strength__"], [propDest_color, propDest_alpha, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_glow_quality__: quality, __special_glow_inner__: inner, __special_glow_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "yGlowTo", 1, 0);
ASSetPropFlags(TextField.prototype, "yGlowTo", 1, 0);
MovieClip.prototype.bevelTo = TextField.prototype.bevelTo = function() /*: 7 */
{
   if(typeof arguments[0] == "object" && arguments[0] != undefined)
   {
      _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_strength__"], [arguments[0].distance, arguments[0].angle, arguments[0].highlightColor, arguments[0].highlightAlpha * 100, arguments[0].shadowColor, arguments[0].shadowAlpha * 100, arguments[0].blurX, arguments[0].blurY, arguments[0].strength], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], {__special_bevel_quality__: arguments[0].quality, __special_bevel_type__: arguments[0].type, __special_bevel_knockout__: arguments[0].knockout});
   }
   else
   {
      _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_strength__"], [arguments[0], arguments[1], arguments[2], arguments[3], arguments[4], arguments[5], arguments[6], arguments[6], arguments[7]], arguments[11], arguments[12], arguments[13], arguments[14], arguments[15], arguments[16], {__special_bevel_quality__: arguments[8], __special_bevel_type__: arguments[9], __special_bevel_knockout__: arguments[10]});
   }
};
ASSetPropFlags(MovieClip.prototype, "bevelTo", 1, 0);
ASSetPropFlags(TextField.prototype, "bevelTo", 1, 0);
MovieClip.prototype.xyBevelTo = TextField.prototype.xyBevelTo = function(propDest_distance, propDest_angle, propDest_highlightColor, propDest_highlightAlpha, propDest_shadowColor, propDest_shadowAlpha, propDest_blurX, propDest_blurY, propDest_strength, quality, type, knockout, timeSeconds, animType, delay, callback, extra1, extra2) /*: 22 15 18 9 12 6 11 0 0 10 7 21 16 13 19 14 8 20 17 */
{
   _global.$addTween(this, ["__special_bevel_distance__", "__special_bevel_angle__", "__special_bevel_highlightColor__", "__special_bevel_highlightAlpha__", "__special_bevel_shadowColor__", "__special_bevel_shadowAlpha__", "__special_bevel_blurX__", "__special_bevel_blurY__", "__special_bevel_blurY__", "__special_bevel_strength__"], [propDest_distance, propDest_angle, propDest_highlightColor, propDest_highlightAlpha, propDest_shadowColor, propDest_shadowAlpha, propDest_blur, propDest_blur, propDest_strength], timeSeconds, animType, delay, callback, extra1, extra2, {__special_bevel_quality__: quality, __special_bevel_type__: type, __special_bevel_knockout__: knockout});
};
ASSetPropFlags(MovieClip.prototype, "xyBevelTo", 1, 0);
ASSetPropFlags(TextField.prototype, "xyBevelTo", 1, 0);
_global.findPointOnCurve = function(p1x, p1y, cx, cy, p2x, p2y, t) /*: 10 3 2 8 7 6 9 1 */
{
   return {x: p1x + t * (2 * (1 - t) * (cx - p1x) + t * (p2x - p1x)), y: p1y + t * (2 * (1 - t) * (cy - p1y) + t * (p2y - p1y))};
};
ASSetPropFlags(_global, "findPointOnCurve", 1, 0);
_global.findTweenColor = function(objProp, tTime)
{
   var _loc8_ = objProp._propStart >> 16;
   var _loc4_ = objProp._propDest >> 16;
   var _loc5_ = objProp._propStart >> 8 & 255;
   var _loc6_ = objProp._propDest >> 8 & 255;
   var _loc9_ = objProp._propStart & 255;
   var _loc7_ = objProp._propDest & 255;
   var _loc12_ = Math.round(_global.findTweenValue(_loc8_, _loc4_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   var _loc10_ = Math.round(_global.findTweenValue(_loc5_, _loc6_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   var _loc3_ = Math.round(_global.findTweenValue(_loc9_, _loc7_, objProp._timeStart, tTime - objProp._delay * 1000, objProp._timeDest, objProp._animType, objProp._extra1, objProp._extra2));
   return (_loc12_ << 16) + (_loc10_ << 8) + _loc3_;
};
_global.findTweenValue = function(_propStart, _propDest, _timeStart, _timeNow, _timeDest, _animType, _extra1, _extra2) /*: 16 8 14 10 13 12 9 11 15 */
{
   var _loc1_ = _timeNow - _timeStart;
   var _loc4_ = _propStart;
   var _loc2_ = _propDest - _propStart;
   var _loc3_ = _timeDest - _timeStart;
   var _loc6_ = _extra1;
   var _loc7_ = _extra2;
   var _loc5_ = _extra1;
   switch(_animType.toLowerCase())
   {
      case "linear":
         return _loc2_ * _loc1_ / _loc3_ + _loc4_;
      case "easeinquad":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ + _loc4_;
      case "easeoutquad":
         return -_loc2_ * (_loc1_ /= _loc3_) * (_loc1_ - 2) + _loc4_;
      case "easeinoutquad":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ + _loc4_;
         }
         return -_loc2_ / 2 * (--_loc1_ * (_loc1_ - 2) - 1) + _loc4_;
      case "easeoutinquad":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuad") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuad") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeincubic":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ + _loc4_;
      case "easeoutcubic":
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ + 1) + _loc4_;
      case "easeinoutcubic":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ + 2) + _loc4_;
      case "easeoutincubic":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutCubic") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInCubic") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinquart":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ * _loc1_ + _loc4_;
      case "easeoutquart":
         return -_loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ * _loc1_ - 1) + _loc4_;
      case "easeinoutquart":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return -_loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ * _loc1_ - 2) + _loc4_;
      case "easeoutinquart":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuart") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuart") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinquint":
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
      case "easeoutquint":
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + 1) + _loc4_;
      case "easeinoutquint":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * _loc1_ * _loc1_ * _loc1_ * _loc1_ * _loc1_ + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * _loc1_ * _loc1_ * _loc1_ + 2) + _loc4_;
      case "easeoutinquint":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutQuint") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInQuint") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinsine":
         return -_loc2_ * Math.cos(_loc1_ / _loc3_ * 1.5707963267948966) + _loc2_ + _loc4_;
      case "easeoutsine":
         return _loc2_ * Math.sin(_loc1_ / _loc3_ * 1.5707963267948966) + _loc4_;
      case "easeinoutsine":
         return -_loc2_ / 2 * (Math.cos(3.141592653589793 * _loc1_ / _loc3_) - 1) + _loc4_;
      case "easeoutinsine":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutSine") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInSine") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinexpo":
         return _loc1_ == 0 ? _loc4_ : _loc2_ * Math.pow(2, 10 * (_loc1_ / _loc3_ - 1)) + _loc4_;
      case "easeoutexpo":
         return _loc1_ == _loc3_ ? _loc4_ + _loc2_ : _loc2_ * (-Math.pow(2, -10 * _loc1_ / _loc3_) + 1) + _loc4_;
      case "easeinoutexpo":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if(_loc1_ == _loc3_)
         {
            return _loc4_ + _loc2_;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * Math.pow(2, 10 * (_loc1_ - 1)) + _loc4_;
         }
         return _loc2_ / 2 * (-Math.pow(2, -10 * --_loc1_) + 2) + _loc4_;
      case "easeoutinexpo":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if(_loc1_ == _loc3_)
         {
            return _loc4_ + _loc2_;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * (-Math.pow(2, -10 * _loc1_ / 1) + 1) + _loc4_;
         }
         return _loc2_ / 2 * (Math.pow(2, 10 * (_loc1_ - 2) / 1) + 1) + _loc4_;
      case "easeincirc":
         return -_loc2_ * (Math.sqrt(1 - (_loc1_ /= _loc3_) * _loc1_) - 1) + _loc4_;
      case "easeoutcirc":
         return _loc2_ * Math.sqrt(1 - (_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_) + _loc4_;
      case "easeinoutcirc":
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return -_loc2_ / 2 * (Math.sqrt(1 - _loc1_ * _loc1_) - 1) + _loc4_;
         }
         return _loc2_ / 2 * (Math.sqrt(1 - (_loc1_ -= 2) * _loc1_) + 1) + _loc4_;
      case "easeoutincirc":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutCirc") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInCirc") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_) == 1)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.3;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         return 0 - _loc6_ * Math.pow(2, 10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) + _loc4_;
      case "easeoutelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_) == 1)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.3;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         return _loc6_ * Math.pow(2, -10 * _loc1_) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) + _loc2_ + _loc4_;
      case "easeinoutelastic":
         if(_loc1_ == 0)
         {
            return _loc4_;
         }
         if((_loc1_ /= _loc3_ / 2) == 2)
         {
            return _loc4_ + _loc2_;
         }
         if(!_loc7_)
         {
            _loc7_ = _loc3_ * 0.44999999999999996;
         }
         if(!_loc6_ || _loc6_ < Math.abs(_loc2_))
         {
            _loc6_ = _loc2_;
            _loc5_ = _loc7_ / 4;
         }
         else
         {
            _loc5_ = _loc7_ / 6.283185307179586 * Math.asin(_loc2_ / _loc6_);
         }
         if(_loc1_ < 1)
         {
            return -0.5 * (_loc6_ * Math.pow(2, 10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_)) + _loc4_;
         }
         return _loc6_ * Math.pow(2, -10 * (_loc1_ -= 1)) * Math.sin((_loc1_ * _loc3_ - _loc5_) * 6.283185307179586 / _loc7_) * 0.5 + _loc2_ + _loc4_;
      case "easeoutinelastic":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutElastic") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInElastic") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         return _loc2_ * (_loc1_ /= _loc3_) * _loc1_ * ((_loc5_ + 1) * _loc1_ - _loc5_) + _loc4_;
      case "easeoutback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         return _loc2_ * ((_loc1_ = _loc1_ / _loc3_ - 1) * _loc1_ * ((_loc5_ + 1) * _loc1_ + _loc5_) + 1) + _loc4_;
      case "easeinoutback":
         if(_loc5_ == undefined)
         {
            _loc5_ = 1.70158;
         }
         if((_loc1_ /= _loc3_ / 2) < 1)
         {
            return _loc2_ / 2 * (_loc1_ * _loc1_ * (((_loc5_ *= 1.525) + 1) * _loc1_ - _loc5_)) + _loc4_;
         }
         return _loc2_ / 2 * ((_loc1_ -= 2) * _loc1_ * (((_loc5_ *= 1.525) + 1) * _loc1_ + _loc5_) + 2) + _loc4_;
      case "easeoutinback":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutBack") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInBack") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeinbounce":
         return _loc2_ - findTweenValue(0, _loc2_, 0, _loc3_ - _loc1_, _loc3_, "easeOutBounce") + _loc4_;
      case "easeoutbounce":
         if((_loc1_ /= _loc3_) < 0.36363636363636365)
         {
            return _loc2_ * (7.5625 * _loc1_ * _loc1_) + _loc4_;
         }
         else if(_loc1_ < 0.7272727272727273)
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.5454545454545454) * _loc1_ + 0.75) + _loc4_;
         }
         else if(_loc1_ < 0.9090909090909091)
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.8181818181818182) * _loc1_ + 0.9375) + _loc4_;
         }
         else
         {
            return _loc2_ * (7.5625 * (_loc1_ -= 0.9545454545454546) * _loc1_ + 0.984375) + _loc4_;
         }
      case "easeinoutbounce":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeInBounce") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeOutBounce") * 0.5 + _loc2_ * 0.5 + _loc4_;
      case "easeoutinbounce":
         if(_loc1_ < _loc3_ / 2)
         {
            return findTweenValue(0, _loc2_, 0, _loc1_ * 2, _loc3_, "easeOutBounce") * 0.5 + _loc4_;
         }
         return findTweenValue(0, _loc2_, 0, _loc1_ * 2 - _loc3_, _loc3_, "easeInBounce") * 0.5 + _loc2_ * 0.5 + _loc4_;
   }
   trace("MC TWEEN ### Error on transition: there's no \"" + _animType + "\" animation type.");
   return 0;
};
ASSetPropFlags(_global, "findTweenValue", 1, 0);
_root.loadSceneChars(9);
