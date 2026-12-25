function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   for(i = 1; i <= 5; i++)
   {
      curChar = this["char" + i];
      curChar.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, 1, 1, 1, 1, 1, 1, "MTHdraonPuppeteer", 1, 1, 1, 1);
      curChar.avatar.nextFrame();
      curChar.fastSpin = curChar.slowSpin = 0;
      curChar.isMasked = true;
      curChar.runMaxSpeed = curChar.walkMaxSpeed;
   }
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "open", "MTHfishmonger", 1, "MTHfishmonger", 1, "MTHfisherman", "MTHfisherman", 1, 1, "MTHfishmonger", "1)");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHprisoner", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer", "MTHdraonPuppeteer", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer");
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHprisoner", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer", "MTHdraonPuppeteer", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer");
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHprisoner", 1, 1, "MTHdragonPuppeteer02", "MTHdragonPuppeteer", "MTHdraonPuppeteer", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer");
   char9.avatar.nextFrame();
   char10.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHprisoner", 1, "MTHdragPup01", "MTHdragonPuppeteer02", "MTHdragonPuppeteer", "MTHdraonPuppeteer", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer");
   char10.avatar.nextFrame();
   char11.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "MTHprisoner", 1, "MTHdragPup02", "MTHdragonPuppeteer02", "MTHdragonPuppeteer", "MTHdraonPuppeteer", 1, 1, "MTHdragonPuppeteer", "MTHdragonPuppeteer");
   char11.avatar.nextFrame();
   char12.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char12.avatar.nextFrame();
   char12._xscale *= -1;
   char13.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char13.avatar.nextFrame();
   char14.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char14.avatar.nextFrame();
   char15.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4664853, "open", "MTHjack", "", "MTHjack", "MTHjack", "MTHjack", "jefferson", "MTHjack", 1, "MTHjack", 1);
   char15.avatar.nextFrame();
   char16.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16105299, "open", "MTHjack", 1, 1, "MTHannie", "MTHannie", 2, 1, 1, "camera", 1);
   char16.avatar.nextFrame();
   char17.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
   char17.avatar.nextFrame();
   char18.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 2500134, "casual", "MTHshogunCasual", "pOutlaw_boys", "MTHshogunCasual", "MTHshogunCasual", "MTHshogunArmor", "MTHshogunArmor", 1, "katana2", 1, 1);
   char18.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   shogunPoster.onRelease = function()
   {
      zoomArea = this;
      zoomTarget = fgVector;
      _root.popup("Japan/zoomIn.swf", true);
   };
   smoke._visible = false;
   char6.interaction = "chat";
   char6.q1 = "Excuse me.";
   char6.a1 = "What’ll you have?\nMackerel? I’ve got the freshest\nmackerel in all of Edo!";
   char6.q2 = "I need information.\nWhere do the samurai take\ntheir prisoners?";
   char6.a2 = "They take them to a\nfortress on the cliff.";
   char6.q3 = "you think I could\nbreak in there?";
   char6.a3 = "Friend, you’ve got a\nbetter chance of catching a\nkappa with a rotten fish.";
   if(char.avatar.checkItem(rottenFishNum) || char.avatar.checkEvent("japan_caughtKappa"))
   {
      rottenFish._visible = false;
   }
   else
   {
      rottenFish.funcName = "itemHit";
      rottenFish.item = rottenFishNum;
      rottenFish.id = "hit";
      rottenFish.onRollOver = _root.useArrow;
      rottenFish.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkItem(medalNum))
   {
      setReturnToCity();
   }
   else if(char.avatar.checkEvent("japan_passedFinalDialog"))
   {
      setPassedFinalDialog();
   }
   else if(char.avatar.checkEvent("japan_WonDragonBattle"))
   {
      setCityDestroyed();
   }
   else if(char.avatar.checkEvent("japan_caughtThief"))
   {
      setThiefCaught();
   }
   else if(char.avatar.checkEvent("japan_talkedToBasho"))
   {
      setNoteRead();
   }
   else
   {
      setStart();
   }
   debug_txt._visible = false;
   outputText._visible = false;
   if(char.avatar.checkEvent("japan_talkedToBasho"))
   {
      bgVector.dragonCostume._visible = true;
   }
   else
   {
      bgVector.dragonCostume._visible = false;
   }
   _root.makeBackground();
}
function init2()
{
}
function setStart()
{
   for(var _loc2_ = 0; _loc2_ < 13; _loc2_++)
   {
      removeChar(this["char" + (_loc2_ + 7)]);
   }
   setDragon();
}
function setNoteRead()
{
   section1._visible = section2._visible = section3._visible = section4._visible = section5._visible = false;
   removeChar(char1);
   removeChar(char2);
   removeChar(char3);
   removeChar(char4);
   removeChar(char5);
   removeChar(char15);
   removeChar(char16);
   removeChar(char17);
   removeChar(char18);
   char7.interaction = char8.interaction = char9.interaction = char10.interaction = char11.interaction = "phrase";
   char7.talkyText = "Have mercy!";
   char8.talkyText = "How dare they accuse me\nof such a thing!";
   char9.talkyText = "I swear... I had\nnothing to do with it!";
   char10.talkyText = "I didn't see anything!";
   char11.talkyText = "Oh... my poor mother!";
   char12.interaction = "chat";
   char12.q1 = "What's going on?";
   char12.a1 = "One of these men stole\na fish from the market. But\nnone of them will admit to it!";
   char12.q2 = "Do you have any clues as\nto who might have done it?";
   char12.a2 = "All we know for sure\nis that the thief was in\nthe puppet’s tail.";
   char12.q3 = "Can I help?";
   char12.a3 = "You can try...";
   char12.askFunction3 = function()
   {
      startThievesGame();
   };
   char13.interaction = char14.interaction = "phrase";
   char13.talkyText = "Something sure smells\nfishy around here!";
   char14.talkyText = "I'd rather be\nwatching the match!";
   dest1 = createEmptyMovieClip("dest1", getNextHighestDepth());
   dest2 = createEmptyMovieClip("dest2", getNextHighestDepth());
   dest1._y = dest2._y = char7._y;
}
function setThiefCaught()
{
   removeChar(char1);
   removeChar(char2);
   removeChar(char3);
   removeChar(char4);
   removeChar(char5);
   for(var _loc2_ = 0; _loc2_ < 9; _loc2_++)
   {
      removeChar(this["char" + (_loc2_ + 11)]);
   }
   section1._visible = section2._visible = section3._visible = section4._visible = section5._visible = false;
   char7.interaction = char8.interaction = char9.interaction = char10.interaction = char11.interaction = "phrase";
   char7.talkyText = "Thank you for finding\nthe thief!";
   char8.talkyText = "Those samurai make\nme nervous.";
   char9.talkyText = "I can't believe they thought\nI might be the thief!";
   char10.talkyText = "Still... I will miss\nhim, nobody did the tail\nlike he did!";
}
function setCityDestroyed() /*: 6 */
{
   section1._visible = section2._visible = section3._visible = section4._visible = section5._visible = false;
   removeChar(char1);
   removeChar(char2);
   removeChar(char3);
   removeChar(char4);
   removeChar(char5);
   removeChar(char7);
   removeChar(char8);
   removeChar(char9);
   removeChar(char10);
   removeChar(char11);
   removeChar(char12);
   removeChar(char13);
   removeChar(char14);
   char17._visible = false;
   char15._xscale *= -1;
   char16._xscale *= -1;
   smoke._visible = true;
   char15.interaction = char16.interaction = char17.interaction = "phrase";
   char15.talkyText = "Use the magic amulet!\nLet’s get back to the Tree\nHouse – back home to\nFrog Creek!";
   char16.talkyText = "Use the magic amulet!\nLet’s get back to the Tree\nHouse – back home to\nFrog Creek!";
   char17.talkyText = "Thank you for\nyour help!";
   char18.talkyText = "I am so sorry, please\naccept my appologies!";
   var warpComplete = function() /*: 5 */
   {
      var _loc2_ = ["Treehouse", 288, 480];
      _root.camera.scene.char.exitRoom({desc: _loc2_, island: "Japan"});
   };
   char.warp = function()
   {
      char15.warp(false, warpComplete, char);
      char15.warp();
      char16.warp();
   };
   this.onEnterFrame = function()
   {
      if(Math.abs(char._x - char18._x) < 400)
      {
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char.airControl = false;
         char18.interaction = "none";
         panChar = char18;
         char18.onPress();
         char17.reachedTargetFunction = function()
         {
            char18._xscale *= -1;
            char17.sayFunction = function()
            {
               char.sayFunction = function()
               {
                  char17.sayFunction = function()
                  {
                     char18.sayFunction = function()
                     {
                        char17.sayFunction = function()
                        {
                           char18.sayFunction = function()
                           {
                              char17.sayFunction = function()
                              {
                                 char18.sayFunction = function()
                                 {
                                    char17.sayFunction = function()
                                    {
                                       char15.sayFunction = function()
                                       {
                                          char16.sayFunction = function()
                                          {
                                             char.avatar.completeEvent("japan_passedFinalDialog");
                                             delete char15.sayFunction;
                                             delete char16.sayFunction;
                                             delete char17.sayFunction;
                                             delete char18.sayFunction;
                                             char18.interaction = "phrase";
                                             _root.takeClick._visible = false;
                                          };
                                          _root.manualSay(char16, "Use the magic amulet!\nLet’s get back to the Tree\nHouse – back home to\nFrog Creek!");
                                       };
                                       panChar = char;
                                       _root.manualSay(char15, "We'd better get out\nof here before they start\nhugging us.");
                                    };
                                    _root.manualSay(char17, "Of course, my brother!");
                                 };
                                 _root.manualSay(char18, "Basho, my brother…\nwill you forgive me?");
                              };
                              _root.manualSay(char17, "Join me in rebuilding\nEdo. There is still time\nfor us to make this city\nbeautiful again.");
                           };
                           _root.manualSay(char18, "I... I...");
                        };
                        _root.manualSay(char17, "Look what your samurai\nideals have brought you, brother.\nAll this destruction.");
                     };
                     _root.manualSay(char18, "And you turned your\nback on us!");
                  };
                  _root.manualSay(char17, "Indeed. The shogun and I\ntrained together as samurai.");
               };
               _root.manualSay(char, "Your brother??");
            };
            _root.manualSay(char17, "Ah! My dear brother.\nI trust my student has brought\nyou back safely.");
         };
         char17._visible = true;
         char17.clickClipTarget(bashoTarget);
         delete this.onEnterFrame;
      }
   };
}
function setPassedFinalDialog()
{
   section1._visible = section2._visible = section3._visible = section4._visible = section5._visible = false;
   removeChar(char1);
   removeChar(char2);
   removeChar(char3);
   removeChar(char4);
   removeChar(char5);
   removeChar(char7);
   removeChar(char8);
   removeChar(char9);
   removeChar(char10);
   removeChar(char11);
   removeChar(char12);
   removeChar(char13);
   removeChar(char14);
   char6.interaction = char15.interaction = char16.interaction = char17.interaction = char18.interaction = "phrase";
   char6.talkyText = "Well, the city is\ndestroyed, but we still\nhave fish!";
   char15.talkyText = "Use the magic amulet!\nLet’s get back to the Tree\nHouse – back home to\nFrog Creek!";
   char16.talkyText = "Use the magic amulet!\nLet’s get back to the Tree\nHouse – back home to\nFrog Creek!";
   char17.talkyText = "Thank you for\nyour help!";
   char18.talkyText = "I am so sorry, please\naccept my appologies!";
   char17.clickClipTarget(bashoTarget);
}
function setReturnToCity()
{
   section1._visible = section2._visible = section3._visible = section4._visible = section5._visible = false;
   removeChar(char1);
   removeChar(char2);
   removeChar(char3);
   removeChar(char4);
   removeChar(char5);
   removeChar(char7);
   removeChar(char8);
   removeChar(char9);
   removeChar(char10);
   removeChar(char11);
   removeChar(char12);
   removeChar(char13);
   removeChar(char14);
   removeChar(char15);
   removeChar(char16);
   char6.interaction = char17.interaction = char18.interaction = "phrase";
   char6.talkyText = "Well, the city is\ndestroyed, but we still\nhave fish!";
   char17.talkyText = "Thank you for\nyour help!";
   char18.talkyText = "I am so sorry, please\naccept my appologies!";
   char17.clickClipTarget(bashoTarget);
}
function setDragon()
{
   dragonBaseX = char1.targetX = char1._x - 20;
   char1.targetHor = true;
   dragonBaseY = char1._y;
   dragonMaxShift = 400;
   for(i = 1; i <= 5; i++)
   {
      curChar = this["char" + i];
      curChar.avatar.head._visible = false;
      curChar.avatar.arm1._visible = curChar.avatar.hand1._visible = curChar.avatar.arm2._visible = curChar.avatar.hand2._visible = false;
      delete curChar.onRollOver;
      delete curChar.onPress;
      if(i > 1)
      {
         j = i - 1;
         curChar.followPlayer(this["char" + j]);
      }
      curSection = this["section" + i];
      curSection.cacheAsBitmap = true;
      if(i > 4)
      {
         curSection.gotoAndStop(3);
      }
      else if(i > 1)
      {
         curSection.gotoAndStop(2);
      }
   }
   dragonCloth.onEnterFrame = drawDragonCloth;
}
function drawDragonCloth()
{
   this.clear();
   lineWidth = 73;
   lineColor = 8655896;
   drawDragonClothLine(this);
   lineWidth = 70;
   lineColor = 14052195;
   drawDragonClothLine(this);
   lineWidth = 56;
   lineColor = 13387325;
   drawDragonClothLine(this);
   lineWidth = 10;
   lineColor = 16771047;
   drawDragonClothLine(this);
   if(char1.speed == 0 && Math.random() * 120 < 1)
   {
      dragonMaxShift *= -1;
      char1.clickTarget(dragonBaseX + dragonMaxShift, dragonBaseY);
   }
}
function drawDragonClothLine(clip)
{
   clip.lineStyle(lineWidth, lineColor, 100, false, "normal", "none");
   for(i = 1; i <= 5; i++)
   {
      curChar = this["char" + i];
      if(i == 1)
      {
         clip.moveTo(getHeadX(curChar), getHeadY(curChar) + 7);
      }
      else
      {
         clip.lineTo(getHeadX(curChar), getHeadY(curChar) + 7);
      }
      curSection = this["section" + i];
      curSection._x = getHeadX(curChar);
      curSection._y = getHeadY(curChar);
      curSection._xscale = curChar.dir * 100;
   }
}
function getHeadX(clip)
{
   return clip._x + clip.avatar._x + 1.5 * clip.dir * clip.avatar.head._x * clip.avatar._xscale / 100;
}
function getHeadY(clip)
{
   return clip._y + clip.avatar._y + 1.5 * clip.avatar.head._y * clip.avatar._yscale / 100 + 30;
}
function startThievesGame()
{
   char._xscale = -char.charScale;
   panChar = thiefTarget;
   outputText._visible = true;
   char12.q1 = "";
   char12.a1 = "";
   char12.q2 = "Am I getting any closer?";
   char12.a2 = "Search me...";
   char12.q3 = "I give up!";
   char12.a3 = "Thank you for trying...\nNow let us get back\nto our job!";
   char12.askFunction3 = function()
   {
      quitThievesGame();
   };
   char12.targetFunction = function()
   {
      _root.hideSay(char7);
      _root.hideSay(char8);
      _root.hideSay(char9);
      _root.hideSay(char10);
      _root.hideSay(char11);
   };
   char7.talkyText = "I was not next to\nanyone with a hat.";
   char7.hSpeed = -200;
   char8.talkyText = "I was not next\nto somebody with\nglasses or a mustache.";
   char9.talkyText = "I was next to somebody\nwith a mustache.";
   char10.talkyText = "I was next to the\nperson in the middle.";
   char11.talkyText = "I was behind someone\nwith a hat.";
   char7OnPress = char7.onPress;
   char8OnPress = char8.onPress;
   char9OnPress = char9.onPress;
   char10OnPress = char10.onPress;
   char11OnPress = char11.onPress;
   char7.onRollOver = function()
   {
      _root.manualSay(char7, "I was not next to\nanyone with a hat.");
      _root.hideSay(char8);
      _root.hideSay(char9);
      _root.hideSay(char10);
      _root.hideSay(char11);
      _root.useArrow();
   };
   char7.onPress = function()
   {
      charClicked(this);
   };
   char8.onRollOver = function()
   {
      _root.manualSay(char8, "I was not next\nto somebody with\nglasses or a mustache.");
      _root.hideSay(char7);
      _root.hideSay(char9);
      _root.hideSay(char10);
      _root.hideSay(char11);
      _root.useArrow();
   };
   char8.onPress = function()
   {
      charClicked(this);
   };
   char9.onRollOver = function()
   {
      _root.manualSay(char9, "I was next to somebody\nwith a mustache.");
      _root.hideSay(char7);
      _root.hideSay(char8);
      _root.hideSay(char10);
      _root.hideSay(char11);
      _root.useArrow();
   };
   char9.onPress = function()
   {
      charClicked(this);
   };
   char10.onRollOver = function()
   {
      _root.manualSay(char10, "I was next to the\nperson in the middle.");
      _root.hideSay(char7);
      _root.hideSay(char8);
      _root.hideSay(char9);
      _root.hideSay(char11);
      _root.useArrow();
   };
   char10.onPress = function()
   {
      charClicked(this);
   };
   char11.onRollOver = function()
   {
      _root.manualSay(char11, "I was behind someone\nwith a hat.");
      _root.hideSay(char7);
      _root.hideSay(char8);
      _root.hideSay(char9);
      _root.hideSay(char10);
      _root.useArrow();
   };
   char11.onPress = function()
   {
      charClicked(this);
   };
}
function quitThievesGame()
{
   panChar = char;
   outputText._visible = false;
   char7.onPress = char7OnPress;
   char8.onPress = char8OnPress;
   char9.onPress = char9OnPress;
   char10.onPress = char10OnPress;
   char11.onPress = char11OnPress;
   char7.onRollOver = function()
   {
      _root.useArrow();
   };
   char8.onRollOver = function()
   {
      _root.useArrow();
   };
   char9.onRollOver = function()
   {
      _root.useArrow();
   };
   char10.onRollOver = function()
   {
      _root.useArrow();
   };
   char11.onRollOver = function()
   {
      _root.useArrow();
   };
   char7.talkyText = "Have mercy!";
   char8.talkyText = "How dare they accuse me\nof such a thing!";
   char9.talkyText = "I swear... I had\nnothing to do with it!";
   char10.talkyText = "I didn't see anything!";
   char11.talkyText = "Oh... my poor mother!";
   char12.interaction = "chat";
   char12.q1 = "What's going on?";
   char12.a1 = "One of these men stole\na fish from the market. But\nnone of them will admit to it!";
   char12.q2 = "Do you have any clues as\nto who might have done it?";
   char12.a2 = "All we know for sure\nis that the thief was in\nthe puppet’s tail.";
   char12.q3 = "Can I help?";
   char12.a3 = "You can try...";
   char12.askFunction3 = function()
   {
      startThievesGame();
   };
   for(var _loc3_ = 7; _loc3_ < 12; _loc3_++)
   {
      delete this["char" + _loc3_].sayFunction;
      delete this["char" + _loc3_].targetFunction;
      this["char" + _loc3_].filters = [];
   }
   numSelectedChars = 0;
}
function gameWon() /*: 4 */
{
   delete char11.onPress;
   delete char11.onRollOver;
   delete char12.onPress;
   delete char12.onRollOver;
   delete char13.onPress;
   delete char13.onRollOver;
   delete char14.onPress;
   delete char14.onRollOver;
   _root.takeClick._visible = true;
   char.avatar.completeEvent("japan_caughtThief");
   char11.action("cry");
   _root.manualSay(char12, "Ah hah!");
   _root.hideSay(char7);
   _root.hideSay(char8);
   _root.hideSay(char9);
   _root.hideSay(char10);
   _root.hideSay(char11);
   this.onEnterFrame = function() /*: 4 */
   {
      if(char11.charState == "stand")
      {
         char12.sayFunction = function() /*: 4 */
         {
            char12.sayFunction = function() /*: 4 */
            {
               char.avatar.getItem(bettingSlipNum);
               _root.pickedItem = bettingSlipNum;
               _root.popup("getcard.swf");
               char12.sayFunction = function()
               {
                  for(var _loc2_ = 7; _loc2_ < 12; _loc2_++)
                  {
                     delete _root.camera.scene["char" + _loc2_].sayFunction;
                     delete _root.camera.scene["char" + _loc2_].targetFunction;
                  }
                  char11.clickClipTarget(samuriTarget);
                  char13.clickClipTarget(samuriTarget);
                  char14.clickClipTarget(samuriTarget);
                  delete char12.sayFunction;
               };
               samuriTarget.onEnterFrame = function()
               {
                  if(Math.abs(char12._x - char11._x) < 100)
                  {
                     char12.clickClipTarget(samuriTarget);
                     char12.reachedTargetFunction = function()
                     {
                        setThiefCaught();
                        _root.takeClick._visible = false;
                     };
                     panChar = char;
                     char7.onPress = char7OnPress;
                     char8.onPress = char8OnPress;
                     char9.onPress = char9OnPress;
                     char10.onPress = char10OnPress;
                     char11.onPress = char11OnPress;
                     char7.onRollOver = function()
                     {
                        _root.useArrow();
                     };
                     char8.onRollOver = function()
                     {
                        _root.useArrow();
                     };
                     char9.onRollOver = function()
                     {
                        _root.useArrow();
                     };
                     char10.onRollOver = function()
                     {
                        _root.useArrow();
                     };
                     char11.onRollOver = function()
                     {
                        _root.useArrow();
                     };
                     delete this.onEnterFrame;
                  }
               };
               _root.manualSay(char12, "Let's go!");
            };
            _root.manualSay(char12, "Do me a favor – take my\nbetting slip to the sumo\nmatch, will you? I’ll split\nthe winnings with you.");
         };
         _root.manualSay(char12, "Thanks for the help. Argh,\nI’ll be working on this\narrest report until midnight!");
         panChar = char12;
         delete this.onEnterFrame;
      }
   };
   outputText._visible = false;
}
function charClicked(char)
{
   _root.takeClick._visible = true;
   if(char !== selectedChar)
   {
      char.filters = [characterGlow];
      numSelectedChars++;
   }
   charSay(char);
}
function charSay(char)
{
   _root.takeClick._visible = false;
   if(char !== selectedChar)
   {
      if(numSelectedChars == 1)
      {
         selectedChar = char;
      }
      else
      {
         switchPositions(selectedChar, char);
         numSelectedChars = 0;
      }
   }
}
function switchPositions(firstChar, secondChar)
{
   outputText._visible = false;
   _root.takeClick._visible = true;
   firstChar.filters = [];
   secondChar.filters = [];
   var _loc3_ = getIndexOfItem(allCharacters, firstChar);
   var _loc2_ = getIndexOfItem(allCharacters, secondChar);
   allCharacters.splice(_loc3_, 1, secondChar);
   allCharacters.splice(_loc2_, 1, firstChar);
   dest1._x = firstChar._x;
   dest2._x = secondChar._x;
   firstChar.clickClipTarget(dest2);
   secondChar.clickClipTarget(dest1);
   firstChar.reachedTargetFunction = function()
   {
      firstChar._xscale = 100;
   };
   secondChar.reachedTargetFunction = function()
   {
      secondChar._xscale = 100;
      if(checkWin() == true)
      {
         gameWon();
         delete secondChar.reachedTargetFunction;
      }
      else
      {
         outputText._visible = true;
         selectedChar = null;
         _root.takeClick._visible = false;
      }
   };
}
function checkWin()
{
   var _loc2_ = true;
   var _loc3_ = "";
   for(var _loc1_ = 0; _loc1_ < allCharacters.length; _loc1_++)
   {
      if(allCharacters[_loc1_]._name != "char" + (_loc1_ + 7))
      {
         _loc2_ = false;
      }
      _loc3_ += allCharacters[_loc1_]._name + ",";
   }
   return _loc2_;
}
function getIndexOfItem(target, item)
{
   for(var _loc1_ = 0; _loc1_ < target.length; _loc1_++)
   {
      if(target[_loc1_] === item)
      {
         return _loc1_;
      }
   }
   return null;
}
function removeChar(ch)
{
   delete ch.onEnterFrame;
   delete ch.onPress;
   delete ch.onRollOver;
   ch.avatar.stop();
   ch._x = -300;
   ch._y = -300;
   ch._visible = false;
   ch.unloadMovie();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Edo East";
roomNo = 449;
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
var characterGlow = new flash.filters.GlowFilter(6684416, 0.5, 10, 10, 3, 3);
_root.makeBackdrop();
_root.makeForeground();
_root.loadSceneChars(18);
trace("EdoEast :: fixed...for real?");
var allCharacters = [char9, char8, char10, char11, char7];
var selectedChar;
var dest1;
var dest2;
var numSelectedChars = 0;
var char7OnPress;
var char8OnPress;
var char9OnPress;
var char10OnPress;
var char11OnPress;
