function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 0, "open", "astroServant1", 1, 1, "MTHtownie02", "MTHtownie02", "MTHtownie02", 1, 1, 1, "MTHtownie02");
   char1.interaction = "phrase";
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "eatSalad", 1, 1, "MTHreferee", "MTHtownie01", "MTHtownie01", 1, 1, 1, "MTHtownie01");
   char2.interaction = "phrase";
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", 22, 1, 1, "MTHreferee", "MTHreferee", "MTHreferee", 1, "sumoFan", 1, "MTHreferee");
   char3.interaction = "phrase";
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 0, "open", "MTHbookie", "MTHbonsaiWoman", "MTHbookie", "MTHbookie", "MTHbookie", "MTHbookie", 1, 1, 1, "MTHbookie");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "open", "distressedMom", 1, 1, "MTHyokoAsst", "MTHyokoAsst", "MTHyokoAsst", 1, 1, "MTHyokoAsst", "MTHyokoAsst");
   char5.interaction = "chat";
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 0, "open", "MTHyokozuna", "pMunster", 1, "MTHyokozuna", "MTHyokozuna", 1, 1, 1, 1, "MTHyokozuna");
   char6.avatar.nextFrame();
   char6.makeSumo();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 0, "open", "MTHscaredSumo", "MTHscaredSumo", 1, "MTHscaredSumo", "MTHyokozuna", "MTHscaredSumo", 1, 1, 1, "MTHscaredSumo");
   char7.avatar.nextFrame();
   char7.makeSumo();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char9.avatar.nextFrame();
   char10.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char10.avatar.nextFrame();
   char11.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
   char11.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   leftStop.id = "noHit";
   rightStop.id = "noHit";
   char7.action("sit");
   char11._visible = false;
   char6.interaction = "phrase";
   char6.talkyText = "I can't stand here signing autographs\nall day. Where is that cowardly\nopponent of mine?";
   char1.talkyText = "I've never seen the Yokozuna\nso enraged!";
   char2.talkyText = "I’d hate to be standing in the ring\nwith him today.";
   char3.talkyText = "Let’s start the match. Papa needs\na new pair of geta!";
   char4.interaction = "chat";
   char4.q3 = "I have a bet on the Yokozuna.";
   char4.a3 = "You can collect your winnings after\nhe crushes that poor fool.";
   if(!char.avatar.checkEvent("japan_copiedNotation"))
   {
      char5.q1 = "What are you doing?";
      char5.a1 = "I'm supposed to be signing autographs\nfor the yokozuna’s fans!";
      char5.q2 = "What’s the matter?";
      char5.a2 = "My hands are so cramped.\nI can’t write another word!";
      char5.q3 = "Can I help?";
      char5.a3 = "Please, copy this notation for me!\nThe yokozuna hates to let down his fans,\nespecially the young ones.";
      char5.askFunction3 = function()
      {
         char5.sayFunction = function()
         {
            _root.popup("Japan/calligraphy.swf", true, true);
            delete this.sayFunction;
         };
      };
      char7.interaction = "phrase";
      char7.talkyText = "As long as the Yokozuna’s\nstill signing autographs,\nI’m safe in here!";
      char7.sayFunction = function()
      {
         char7.action("sit");
      };
   }
   else if(!char.avatar.checkEvent("japan_wonSumo"))
   {
      setCopiedNotation();
   }
   else
   {
      setWonSumo();
   }
   if(char.avatar.checkEvent("japan_brokeLSumoArch"))
   {
      setArchBrokenLeft();
   }
   else if(char.avatar.checkEvent("japan_brokeRSumoArch"))
   {
      setArchBrokenRight();
   }
   else
   {
      _root.makeBitmap(archVector, null, arch, archVector._width, archVector._height, true, 0, 1);
   }
}
function init2()
{
}
function setWonSumo()
{
   char6._visible = false;
   char1.talkyText = "I can't believe you took\nout the Yokozuna!";
   char2.talkyText = "You were amazing!\nI've never seen such skill.";
   char3.talkyText = "Well, I guess no geta for me!";
   char4.interaction = "phrase";
   char4.talkyText = "You shouldn't bet on the Yokozuna\nif you're planning on beating him!";
   char5.interaction = "phrase";
   char5.talkyText = "Let me know if you\nneed a good assistant,\nyou could go far!";
   char7.interaction = "phrase";
   char7.talkyText = "You won! Oh, thank you,\nthank you!";
   char7.sayFunction = function()
   {
      char7.action("sit");
   };
}
function setCopiedNotation()
{
   delete char5.sayFunction;
   char5.interaction = "phrase";
   char5.talkyText = "Thank you so much for\nhelping me out!";
   char7.interaction = "chat";
   char7.q1 = "Shouldn’t you be out\nthere wrestling?";
   char7.a1 = "*cough* I’m... I’m sick,\nyou see. Too sick to wrestle.\n*cough*";
   char7.q2 = "You don’t look sick.\nYou look scared.";
   char7.a2 = "I’ve only wrestled training\ndummies before! I didn’t think I’d be\nfacing the Yokozuna in my first match!";
   char7.q3 = "Is there anything I can\ndo to help?";
   char7.a3 = "Please... take my place!";
   char7.askFunction3 = function()
   {
      _root.takeClick._visible = true;
      char7.sayFunction = function()
      {
         panChar = panTarget;
         char7.action("sit");
         char6.checkHits = true;
         char6.clickTarget(sumoTarget2._x, sumoTarget2._y);
         char5.clickTarget(1700, 1375);
         char.clickClipTarget(sumoTarget);
         sumoTarget.targetFunction = function()
         {
            leftLimit = -1600;
            rightLimit = 2700;
            id = "hit";
            id = "hit";
            _root.popup("Japan/sumoArenaInstructions.swf", true, false, true);
            delete this.targetFunction;
         };
         delete this.sayFunction;
      };
   };
}
function quitSumoContest()
{
   lostMatch = false;
   panChar = char;
   leftLimit = sizeGuide._x;
   rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
   leftStop.id = "noHit";
   rightStop.id = "noHit";
   delete yokozunaHit.onEnterFrame;
   yokozunaHit._x = -100;
   yokozunaHit._y = -100;
   delete char6.reachedTargetFunction;
   delete char6.sayFunction;
   delete char6.targetFunction;
   char6.talkyText = "You must have been\nmad to get in the ring\nwith me!";
   char6.onEnterFrame = char6onEnterFrame;
   char6.onRollOver = char6onRollOver;
   char6.onRelease = char6onRelease;
   char6.clickClipTarget(sumoTarget2);
   char6.reachedTargetFunction = function()
   {
      char6._xscale = -120;
      char6.interaction = "chat";
      char6.q3 = "I'm ready for a rematch!";
      char6.a3 = "I don't see anyone else\nstepping up, let's go!";
      char6.sayFunction = function()
      {
         _root.takeClick._visible = true;
         panChar = panTarget;
         char6.checkHits = true;
         char.clickClipTarget(sumoTarget);
         sumoTarget.targetFunction = function()
         {
            char._xscale = 100;
            leftLimit = -1600;
            rightLimit = 2700;
            id = "hit";
            id = "hit";
            _root.popup("Japan/sumoArenaInstructions.swf", true, false, true);
            delete this.targetFunction;
         };
         delete this.sayFunction;
      };
      delete this.reachedTargetFunction;
   };
   _root.takeClick._visible = false;
}
function winSumoContest()
{
   char.avatar.completeEvent("japan_wonSumo");
   _root.takeClick._visible = true;
   char.clickClipTarget(sumoTarget);
   sumoTarget.targetFunction = function()
   {
      if(char._xscale < 0)
      {
         char._xscale *= -1;
      }
      delete this.targetFunction;
   };
   char8.sayFunction = function()
   {
      char10.canRun = true;
      char10.clickClipTarget(samuriTarget3);
      char9.canRun = true;
      char9.clickClipTarget(samuriTarget2);
      char8.canRun = true;
      char8.clickClipTarget(samuriTarget1);
      char8.reachedTargetFunction = function()
      {
         char8.sayFunction = function()
         {
            char8.sayFunction = function()
            {
               char11._visible = true;
               char11.clickClipTarget(bashoTarget);
               char11.reachedTargetFunction = function()
               {
                  char11.sayFunction = function()
                  {
                     char8.sayFunction = function()
                     {
                        char.sayFunction = function()
                        {
                           char11.sayFunction = function()
                           {
                              char8.sayFunction = function()
                              {
                                 char11.sayFunction = function()
                                 {
                                    samuriTarget1._x = -200;
                                    char8.clickClipTarget(samuriTarget1);
                                    char9.clickClipTarget(samuriTarget1);
                                    char10.clickClipTarget(samuriTarget1);
                                    char11.sayFunction = function()
                                    {
                                       bashoTarget._x = 1260;
                                       char11.clickClipTarget(bashoTarget);
                                       char11.reachedTargetFunction = function()
                                       {
                                          char11._visible = false;
                                          _root.takeClick._visible = false;
                                          leftLimit = sizeGuide._x;
                                          rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
                                          leftStop.id = "noHit";
                                          rightStop.id = "noHit";
                                          setWonSumo();
                                          panChar = char;
                                       };
                                       delete this.sayFunction;
                                    };
                                    _root.manualSay(char11, "When you are ready,\nmeet me at my home.\nYou have much to learn.");
                                 };
                                 _root.manualSay(char11, "Go in peace.");
                              };
                              _root.manualSay(char8, "Well... all right, but don’t\nlet this happen again.");
                              delete this.sayFunction;
                           };
                           if(char.avatar.gender == 1)
                           {
                              _root.manualSay(char11, "I apologize that my student\nhas left his passport at my home.\nI will discipline him appropriately.");
                           }
                           else
                           {
                              _root.manualSay(char11, "I apologize that my student\nhas left her passport at my home.\nI will discipline her appropriately.");
                           }
                           delete this.sayFunction;
                        };
                        _root.manualSay(char, "Basho?!");
                        delete this.sayFunction;
                     };
                     _root.manualSay(char8, "Good afternoon, Basho.");
                     delete this.sayFunction;
                  };
                  _root.manualSay(char11, "Good afternoon!");
                  delete char11.reachedTargetFunction;
               };
               _root.manualSay(char, "Um... er... I know I have it\naround here somewhere...");
               delete this.sayFunction;
            };
            _root.manualSay(char8, "You there – you lost me this bet!\nYour life is about to get very difficult.\nLet's take a closer look at that passport.");
         };
         _root.manualSay(char8, "The Yokozuna... lost? But I bet my\nlife savings on this match!");
         delete char8.reachedTargetFunction;
      };
   };
   _root.manualSay(char8, "What’s all the ruckus?");
}
function quitCalligraphyGame()
{
   _root.popupClose.btnClose.onRelease();
}
function winCalligraphyGame()
{
   _root.popupClose.btnClose.onRelease();
   char.avatar.completeEvent("japan_copiedNotation");
   delete char5.sayFunction;
   char5.interaction = "phrase";
   char5.talkyText = "Thank you so much for\nhelping me out!";
   char5.onPress();
   setCopiedNotation();
}
function setArchBrokenRight()
{
   char.avatar.completeEvent("japan_brokeRSumoArch");
   archVector.gotoAndStop("breakRight");
   hit5._x = 2573.15;
   hit5._y = 1096.5;
   hit5._rotation = -9.3;
   hit6._x = 2584.4;
   hit6._y = 1157.05;
   hit6._rotation = 1.7;
   hit7._x = 2589.75;
   hit7._y = 1190.95;
   hit7._rotation = 6;
   hit8._x = 2597.3;
   hit8._y = 1242.2;
   hit8._rotation = -1.8;
   _root.makeBitmap(archVector, null, arch, archVector._width, archVector._height, true, 0, 1);
}
function setArchBrokenLeft()
{
   char.avatar.completeEvent("japan_brokeLSumoArch");
   archVector.gotoAndStop("breakLeft");
   hit1._x = 1754.15;
   hit1._y = 1099.15;
   hit1._rotation = 7.3;
   hit2._x = 1747.5;
   hit2._y = 1160.5;
   hit2._rotation = -3.2;
   hit3._x = 1741.9;
   hit3._y = 1194.35;
   hit3._rotation = -6.5;
   hit4._x = 1734.15;
   hit4._y = 1245.1;
   hit4._rotation = 1;
   _root.makeBitmap(archVector, null, arch, archVector._width, archVector._height, true, 0, 1);
}
function startSumoContest()
{
   yokoAttempts = 0;
   charHits = 0;
   char6.talkyText = opponentTalkyText[Math.floor(Math.random() * opponentTalkyText.length)];
   sumoManager.onEnterFrame = sumoManagerEF;
   yokozunaHit.onEnterFrame = function()
   {
      yokozunaHit._x = char6._x;
      yokozunaHit._y = char6._y - yokozunaHit._height * 0.5;
   };
   char6.sayFunction = function()
   {
      char6onEnterFrame = char6.onEnterFrame;
      char6onRollOver = char6.onRollOver;
      char6onRelease = char6.onRelease;
      delete char6.onRollOver;
      delete char6.onRelease;
      char.avatar.gotoAndPlay("standNinja");
      char6.avatar.gotoAndPlay("standNinja");
      char.avatar.meanEyes();
      char6.avatar.meanEyes();
      delete char6.onEnterFrame;
      yokoStomp();
   };
   char6.interaction = "phrase";
   _root.manualSay(char6, opponentTalkyText[Math.floor(Math.random() * opponentTalkyText.length)]);
}
function sumoManagerEF()
{
   panTarget._x = char._x - (char._x - char6._x) / 2;
   panTarget._y = char._y;
   if(char._y > 1330)
   {
      panTarget._x = 2157;
      panTarget._y = 1288;
      _root.takeClick._visible = true;
      _root.onMouseUp();
      _root.pointer.gotoAndStop("loading");
      yokoWin();
      lostMatch = true;
      delete this.onEnterFrame;
   }
}
function yokoWin()
{
   _root.takeClick._visible = true;
   char6.action("laugh");
   char6.charState = "laugh";
   char.charState = "stand";
   char.jumping = false;
   char.action("cry");
   char6.speed = 0;
   char6.onEnterFrame = function()
   {
      if(char6.charState == null)
      {
         char6.action("stand");
         char6.charState = "stand";
         _root.popup("Japan/sumoArenaInstructions.swf", true, false, true);
      }
   };
}
function fallDown()
{
   delete sumoManager.onEnterFrame;
   delete yokozunaHit.onEnterFrame;
   yokozunaHit._y = -100;
   panTarget._x = 2157;
   panTarget._y = 1288;
   this.vSpeed += gravity;
   this._x += this.speed;
   this._y += this.vSpeed;
   this.turn = 5;
   this.avatar._rotation += this.turn;
   if(this._y >= baseGround + 30)
   {
      this._y = baseGround + 30;
      this.avatar.gotoAndPlay("hurt");
      shakeMag = 8;
      endWait = 0;
      this.onEnterFrame = function()
      {
         endWait++;
         if(endWait > 10)
         {
            delete this.onEnterFrame;
            delete yokozunaHit.onEnterFrame;
            yokozunaHit._y = -100;
            panChar = panTarget;
            winSumoContest();
         }
      };
   }
}
function yokoLose()
{
   char6.action("angry");
   char6.charState = "angry";
   char6.onEnterFrame = function()
   {
      if(char6.charState == null)
      {
         char6.avatar.gotoAndPlay("standNinja");
         var wait = 0;
         char6.onEnterFrame = function()
         {
            if(char._x < char6._x)
            {
               char6._xscale = char6.charScale;
            }
            else
            {
               char6._xscale = -char6.charScale;
            }
            wait++;
            if(wait > 12)
            {
               char6.action("run");
               char6.charState = "run";
               char6.speed = 0;
               var beenHit = false;
               char6.onEnterFrame = function()
               {
                  if(char6._xscale < 0)
                  {
                     if(char6._x < rightStageLimit)
                     {
                        char6.speed = 20;
                     }
                     else if(beenHit)
                     {
                        char6.speed = 0;
                        char6._xscale *= 1;
                        yokoAttempts = 0;
                        charHits = 0;
                        yokoStand();
                     }
                     else
                     {
                        panChar = char6;
                        setArchBrokenRight();
                        shakeScene(20);
                        char6.onEnterFrame = fallDown;
                     }
                  }
                  else if(char6._x > leftStageLimit)
                  {
                     char6.speed = -20;
                  }
                  else if(beenHit)
                  {
                     char6.speed = 0;
                     char6._xscale *= 1;
                     yokoAttempts = 0;
                     charHits = 0;
                     yokoStand();
                  }
                  else
                  {
                     panChar = char6;
                     setArchBrokenLeft();
                     shakeScene(20);
                     char6.onEnterFrame = fallDown;
                  }
                  if(!beenHit)
                  {
                     if(char.hit.hitTest(char6))
                     {
                        _root.trc("HIT");
                        charHits++;
                        beenHit = true;
                        char.airControl = false;
                        char.mouseFollow = false;
                        _root.showSound("boom", char._x, char._y, 4);
                        char.hurting = true;
                        char.ground = baseGround;
                        char.jumping = true;
                        char.charState = "jump";
                        char.avatar.gotoAndPlay("hurt");
                        char.spin = -12;
                        char.vSpeed = -30;
                        if(char._x < char6._x)
                        {
                           char.speed = -70;
                        }
                        else
                        {
                           char.speed = 70;
                        }
                     }
                  }
                  char6._x += char6.speed;
               };
            }
         };
      }
   };
}
function yokoWalkToStart()
{
   lostMatch = false;
   panChar = panTarget;
   char.clickClipTarget(sumoTarget);
   if(char6._xscale < 0)
   {
      char6._xscale *= -1;
   }
   char6.action("run");
   char6.charState = "run";
   if(char6._x > sumoTarget2._x)
   {
      char6.speed = -15;
      if(char6._xscale < 0)
      {
         char6._xscale *= -1;
      }
   }
   else
   {
      char6.speed = 15;
      if(char6._xscale > 0)
      {
         char6._xscale *= -1;
      }
   }
   char6.onEnterFrame = function()
   {
      char6._x += char6.speed;
      if(Math.abs(char6._x - sumoTarget2._x) < 20)
      {
         char6.speed = 0;
         if(char6._xscale > 0)
         {
            char6._xscale *= -1;
         }
         char6.action("stand");
         char6.charState = "stand";
         yokoInPlace = true;
         delete char6.onEnterFrame;
      }
   };
   sumoTarget.targetFunction = function()
   {
      if(char._xscale < 0)
      {
         char._xscale *= -1;
      }
      this.onEnterFrame = function()
      {
         if(yokoInPlace)
         {
            startSumoContest();
            yokoInPlace = false;
            delete this.onEnterFrame;
         }
      };
      delete this.targetFunction;
   };
}
function yokoWalkPush()
{
   char6.action("walk");
   char6.charState = "walk";
   char6.speed = 0;
   var destOffset = randRange(1, 300);
   char6.onEnterFrame = function()
   {
      if(char6._xscale < 0)
      {
         if(char6._x < rightStageLimit)
         {
            char6.speed = 8;
            if(char6.charState == "walk")
            {
               if(char6._x > rightStageLimit - destOffset)
               {
                  char6.speed = 0;
                  yokoStand();
               }
            }
         }
         else
         {
            char6.speed = 0;
            yokoStand();
         }
      }
      else if(char6._x > leftStageLimit)
      {
         char6.speed = -8;
         if(char6.charState == "walk")
         {
            if(char6._x < leftStageLimit + destOffset)
            {
               char6.speed = 0;
               yokoStand();
            }
         }
      }
      else
      {
         char6.speed = 0;
         yokoStand();
      }
      if(Math.abs(char._x - char6._x) < 60 && char.jumping != true)
      {
         if(char6.charState == "walk")
         {
            char6.action("push");
            char6.charState = "push";
            char.action("push");
            if(char6._xscale < 0)
            {
               char6.speed = randRange(1, 6);
            }
            else
            {
               char6.speed = randRange(-1, -6);
            }
         }
         if(char6._xscale < 0)
         {
            char._xscale = 100;
            char.speed = -1;
         }
         else
         {
            char.speed = 1;
            char._xscale = -100;
         }
      }
      else if(char6.charState == "push")
      {
         char6.action("walk");
         char6.charState = "walk";
      }
      char6._x += char6.speed;
   };
}
function yokoCharge()
{
   char6.avatar.gotoAndPlay("standNinja");
   var wait = 0;
   char6.onEnterFrame = function()
   {
      wait++;
      if(wait > 12)
      {
         char6.action("run");
         char6.charState = "run";
         yokoAttempts++;
         char6.speed = 0;
         var beenHit = false;
         var destOffset = randRange(1, 200);
         char6.onEnterFrame = function()
         {
            if(char6._xscale < 0)
            {
               if(char6._x < rightStageLimit - destOffset)
               {
                  char6.speed = 15;
               }
               else
               {
                  char6.speed = 0;
                  yokoStand();
               }
            }
            else if(char6._x > leftStageLimit + destOffset)
            {
               char6.speed = -15;
            }
            else
            {
               char6.speed = 0;
               yokoStand();
            }
            if(!beenHit)
            {
               if(char.hit.hitTest(char6))
               {
                  charHits++;
                  beenHit = true;
                  char.airControl = false;
                  char.mouseFollow = false;
                  _root.showSound("boom", char._x, char._y, 4);
                  char.hurting = true;
                  char.ground = baseGround;
                  char.jumping = true;
                  char.charState = "jump";
                  char.avatar.gotoAndPlay("hurt");
                  char.spin = -12;
                  char.vSpeed = -10;
                  if(char._x < char6._x)
                  {
                     char.speed = -20;
                  }
                  else
                  {
                     char.speed = 20;
                  }
               }
            }
            char6._x += char6.speed;
         };
      }
   };
}
function yokoStand() /*: 2 */
{
   char.hurting = false;
   if(yokoAttempts - charHits > 5)
   {
      delete char6.onEnterFrame;
      yokoLose();
   }
   else
   {
      char6.action("stand");
      char6.charState = "stand";
      char6.onEnterFrame = function()
      {
         if(char._x < char6._x)
         {
            char6._xscale = char6.charScale;
         }
         else
         {
            char6._xscale = -char6.charScale;
         }
         if(char.charState == "push")
         {
            if(char6.charState == "stand")
            {
               char6.action("push");
               char6.charState = "push";
               if(char6._xscale < 0)
               {
                  char6.speed = randRange(1, 8);
               }
               else
               {
                  char6.speed = randRange(-1, -8);
               }
            }
         }
         else if(char.charState == "stand")
         {
            char6.speed = 0;
            _loc1_ = Math.random();
            if(_loc1_ < 0.4)
            {
               yokoStomp();
            }
            else if(_loc1_ >= 0.4 && _loc1_ < 0.7)
            {
               yokoCharge();
            }
            else
            {
               yokoWalkPush();
            }
         }
         else if(char6.charState == "push")
         {
            char6.action("stand");
            char6.charState = "stand";
            char6.speed = 0;
         }
         char6._x += char6.speed;
      };
   }
}
function yokoStomp()
{
   _root.takeClick._visible = false;
   wait = 0;
   char6.onEnterFrame = function()
   {
      if(char6.charState == null)
      {
         yokoStand();
      }
   };
   shaker.onEnterFrame = function()
   {
      wait++;
      if(wait > 5 && wait < 7)
      {
         char6.action("stomp");
         yokoAttempts++;
         _root.showSound("gr", char6._x, char6._y - 120);
      }
      if(wait > 20)
      {
         _root.showSound("boom", char6._x, char6._y + 30, 4);
         if(!char.jumping)
         {
            charHits++;
            _root.showSound("boom", char._x, char._y, 4);
            char.hurting = true;
            char.ground = baseGround;
            char.jumping = true;
            char.charState = "jump";
            char.avatar.gotoAndPlay("hurt");
            char.spin = -12;
            char.vSpeed = -10;
            if(char._x < char6._x)
            {
               char.speed = -10;
            }
            else
            {
               char.speed = 10;
            }
         }
         shakeScene(10);
      }
   };
}
function shakeScene(s)
{
   shake = s;
   doShake = true;
   delete shaker.onEnterFrame;
   shaker.onEnterFrame = function()
   {
      if(shake <= 0)
      {
         delete shaker.onEnterFrame;
         return;
      }
      if(doShake)
      {
         _root.camera.scene._y = shake;
         doShake = false;
         shake--;
      }
      else
      {
         _root.camera.scene._y = 0;
         doShake = true;
      }
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 1375;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Sumo Arena";
roomNo = 450;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
opponentTalkyText = ["My opponents tremble when\nthey see me coming.", "Physical strength is\nnothing compared to\nthe will to win!", "I apologize for the beating\nI'm about to inflict.", "You can still walk away.\nThere's no shame in forfeiting.", "Don't make me angry.\nYou wouldn't like me\nwhen I'm angry.", "I respect all my opponents\nequally. I don't respect\nthem at all!", "We can be friends outside\nof the ring, but we are\nenemies within it.", "Ah, my next victim!", "I will be known far and wide.\nYou will be squashed flat.", "When push comes to shove,\nonly I will be left standing.", "My fighting technique\nis unstoppable!", "Not in the face,\nnot in the face!", "Just stepping into\nthe ring doesn't make\nyou a real sumo.", "Getting in the ring with\nme is the closest you'll\never come to greatness!", "When I'm through with you,\nyou'll wish you'd never heard\nof sumo wrestling!", "Don't worry, I'll be gentle.", "I've been wrestling since\nyou were in diapers.", "I've defeated bigger\nand meaner than you,\nlittle one.", "I'll give you an autograph,\nright after I've crushed you.", "You'll tell your grandchildren\nabout the day you lost to a\nwrestler as great as me.", "You're too late – the children's\ndivision already fought!", "You aren't a contender,\nyou're just a pretender.", "You're a bothersome fly.\nPrepare for the swatter!", "Winning isn't everything.\nIt's the only thing.", "I won't even break a\nsweat fighting you."];
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(11);
createEmptyMovieClip("shaker", getNextHighestDepth());
createEmptyMovieClip("sumoManager", getNextHighestDepth());
var yokoInPlace = false;
var leftStageLimit = 1800;
var rightStageLimit = 2525;
var lostMatch = false;
var yokoAttempts = 0;
var charHits = 0;
var char6onEnterFrame;
var char6onRollOver;
var char6onRelease;
