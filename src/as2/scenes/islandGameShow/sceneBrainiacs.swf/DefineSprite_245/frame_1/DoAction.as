function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3]);
   _root.loadSceneChars(3);
}
function initChars()
{
   char.createBackPlayer();
   char.noHits = true;
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 0, 0, "squint", 1, 1, 1, 1, "GSbrainContest1", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale = -100;
   char1.Static = true;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 8750469, 0, "squint", 1, 1, 1, 1, "GSbrainContest2", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.Static = true;
   char2._xscale = char2._yscale = char2.charScale = 150;
   char3.createNPC(0, 0, 0, 0, "specific", 1, "norm", 13806194, 0, "squint", 1, 1, "GSbrainHost", 1, "GSbrainHost", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale = -100;
   char3.Static = true;
   char.podium = podium0;
   char1.podium = podium1;
   char2.podium = podium2;
   _root.nextFrame();
}
function init()
{
   char._xscale = char.charScale;
   _root.navBar._visible = false;
   mainMenu.init(this);
   questionClip.init(this);
   timeClip._visible = false;
   panControl = new PanControl(this);
   panControl.callObj = this;
   podium0.init(char);
   podium1.init(char1);
   podium2.init(char2);
   questionCount = 0;
   selector = char;
}
function init2()
{
   delete bg.onPress;
   delete bg.onRelease;
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   delete bg.onRollOut;
   delete this.onMouseDown;
   delete char1.onPress;
   delete char2.onPress;
   delete char3.onPress;
   delete char1.onRollOver;
   delete char2.onRollOver;
   delete char3.onRollOver;
   qData = new QuizData(this);
   qData.loadData();
}
function quizReady(catList, finalsList)
{
   finals = finalsList;
   categories = catList;
   mainMenu.initMenus(pickCategories(catList, 8));
   delete qData;
   dialog.showRules();
}
function beginGame()
{
   doQuestionSelect();
}
function doBuzz(whichChar, responseClip)
{
   if(whichChar.didAnswer == true)
   {
      return;
   }
   whichChar.didAnswer = true;
   pauseQuestion();
   if(finalCategory == null)
   {
      whichChar.podium.doBuzzer(responseClip);
   }
   else
   {
      finalResponse = responseClip;
      questionClip.fadeOut();
      doWait(panToHost, 40);
   }
}
function panToHost()
{
   panControl.waitPan(char3, this, startFinalResults);
}
function flashPodiumLight(lightClip, frameNum)
{
   lightClip.t = 0;
   lightClip.gotoAndStop(frameNum);
   lightClip.onEnterFrame = animatePodiumLight;
}
function animatePodiumLight()
{
   this.t += 0.5;
   this._alpha = 100 * Math.abs(Math.sin(this.t));
   if(this.t > 21.991148575128552)
   {
      delete this.onEnterFrame;
      this._alpha = 0;
   }
}
function doResponse(whichChar)
{
   whichChar.didAnswer = true;
   var _loc3_ = whichChar.podium.getResponseClip();
   var _loc2_ = _loc3_.response;
   if(_loc2_.isCorrect())
   {
      whichChar.podium.addScore(questionClip.getPoints());
      whichChar.action("celebrate");
      flashPodiumLight(whichChar.podium.lights, 1);
      doEndQuestion();
      selector = whichChar;
   }
   else
   {
      whichChar.podium.addScore(-1 * questionClip.getPoints());
      whichChar.action("grief");
      flashPodiumLight(whichChar.podium.lights, 2);
      if(char.didAnswer && char1.didAnswer && char2.didAnswer)
      {
         doEndQuestion();
      }
      else
      {
         resumeQuestion();
      }
   }
}
function doNpcWait()
{
   showTime();
   if(++npcTimer < MIN_NPC_WAIT)
   {
      if(char1.fastAnswer == false && char2.fastAnswer == false)
      {
         return;
      }
      else if(npcTimer < FAST_WAIT_TIME)
      {
         return;
      }
   }
   else if(npcTimer > MAX_WAIT_TIME)
   {
      doEndQuestion();
      return;
   }
   if(char1.didAnswer == false && (char1.fastAnswer || Math.random() < 0.005))
   {
      if(Math.random() < 0.6)
      {
         doBuzz(char1, questionClip.getCorrectClip());
      }
      else
      {
         doBuzz(char1, questionClip.getWrongClip());
      }
      return;
   }
   if(char2.didAnswer == false && (char2.fastAnswer || Math.random() < 0.004))
   {
      if(Math.random() < 0.7)
      {
         doBuzz(char2, questionClip.getCorrectClip());
      }
      else
      {
         doBuzz(char2, questionClip.getWrongClip());
      }
      return;
   }
}
function doWait(func, time) /*: 4 3 2 */
{
   continueFunc = func;
   npcTimer = time;
   this.onEnterFrame = wait;
}
function wait()
{
   if(npcTimer-- <= 0)
   {
      delete this.onEnterFrame;
      continueFunc.call(this);
   }
}
function startFinalRound()
{
   char.didAnswer = char1.didAnswer = char2.didAnswer = false;
   pickFinalCategory();
   panControl.waitPan(char3, this, this.sayFinalText);
}
function sayFinalText()
{
   podiumIndex = 0;
   char3.sayFunction = function()
   {
      _root.camera.scene.testNpcScore();
   };
   _root.manualSay(char3, "It's time for the final round.");
}
function testNpcScore()
{
   if(podiumIndex >= 3)
   {
      var me = this;
      char3.sayFunction = function()
      {
         me.dialog.showFinal(me.podium0.getScore());
      };
      _root.manualSay(char3, "The category is " + finalCategory.getTitle() + ".\nContestants make your wagers.");
      return;
   }
   var testPodium = _root.camera.scene["podium" + podiumIndex];
   podiumIndex++;
   if(testPodium.getScore() <= 0)
   {
      if(testPodium == podium0)
      {
         char3.sayFunction = function()
         {
            _root.camera.scene.dialog.doFinalLose();
         };
         _root.manualSay(char3, testPodium.getName() + ", you do not have\nenough money to play the final round.\nYou are not a brainiac.");
         return;
      }
      char3.sayFunction = function()
      {
         testPodium.char.action("cry");
         _root.camera.scene.testNpcScore();
      };
      _root.manualSay(char3, testPodium.getName() + ", you do not have enough\nmoney to play the final round.");
   }
   else
   {
      testNpcScore();
   }
}
function doWager(s)
{
   finalWager = s;
   var _loc2_ = finalCategory.getQuestion();
   questionClip.setFinalQuestion(_loc2_);
   npcTimer = 0;
   char3.sayFunction = function()
   {
      _root.camera.scene.showFinalQuestion();
   };
   _root.manualSay(char3, "Okay, the wagers are in. Here is\nthe final question. Good luck.");
}
function showFinalQuestion()
{
   questionClip.doEnable();
   questionClip._alpha = 100;
   questionClip._visible = true;
   _root.camera.scene.panChar = _root.camera.scene.char;
}
function startFinalResults()
{
   podiumIndex = 0;
   var _loc3_ = this;
   char3.sayFunction = function()
   {
      _root.camera.scene.askFinalAnswer();
   };
   _root.manualSay(char3, "Time's up! Let's see your answers.");
}
function askFinalAnswer()
{
   if(podiumIndex >= 3)
   {
      panControl.waitPan(char3, this, this.startGameEnd);
      return;
   }
   var _loc3_ = this["podium" + podiumIndex];
   if(_loc3_.getScore() <= 0)
   {
      podiumIndex++;
      askFinalAnswer();
      return;
   }
   char3.sayFunction = function()
   {
      _root.camera.scene.panAnswer();
   };
   _root.manualSay(char3, _loc3_.getName() + ", what was\nyour response?");
}
function panAnswer()
{
   panControl.waitPan(char, this, this.sayFinalAnswer);
}
function sayFinalAnswer()
{
   var _loc3_ = this["podium" + podiumIndex];
   var _loc2_ = undefined;
   if(_loc3_ == podium0)
   {
      _loc2_ = finalResponse;
   }
   else if(Math.random() < 0.8)
   {
      _loc2_ = questionClip.getCorrectClip();
   }
   else
   {
      _loc2_ = questionClip.getWrongClip();
   }
   _loc3_.sayFinalAnswer(_loc2_);
}
function saidFinalAnswer()
{
   panControl.waitPan(char3, this, endFinalAnswer);
}
function endFinalAnswer()
{
   var _loc4_ = this["podium" + podiumIndex].getResponseClip();
   var _loc3_ = _loc4_.response;
   var me = this;
   char3.sayFunction = function()
   {
      me.panControl.waitPan(char, me, me.sayFinalWager);
   };
   if(_loc3_.isCorrect())
   {
      _root.manualSay(char3, "That is correct! How\nmuch did you wager?");
   }
   else
   {
      _root.manualSay(char3, "That is incorrect. How\nmuch did you wager?");
   }
}
function sayFinalWager()
{
   var podium = this["podium" + podiumIndex];
   var _loc3_ = podium.char;
   var wager;
   if(_loc3_ == char)
   {
      wager = finalWager;
   }
   else
   {
      wager = Math.floor(Math.random() * podium.getScore());
   }
   var responseClip = _loc3_.podium.getResponseClip();
   podiumIndex++;
   var me = this;
   _loc3_.sayFunction = function()
   {
      if(responseClip.response.isCorrect())
      {
         podium.addScore(wager);
         this.action("celebrate");
      }
      else
      {
         podium.addScore(-1 * wager);
         this.action("cry");
      }
      me.panControl.waitPan(char3, me, me.askFinalAnswer);
   };
   _root.manualSay(_loc3_, "$" + wager);
}
function pickFinalCategory()
{
   var _loc1_ = Math.floor(Math.random() * finals.length);
   finalCategory = finals[_loc1_];
}
function pauseQuestion()
{
   delete this.onEnterFrame;
   questionClip.doDisable();
}
function resumeQuestion()
{
   this.onEnterFrame = doNpcWait;
   questionClip.doEnable();
}
function doQuestionSelect()
{
   if(Math.random() < 0.2)
   {
      char1.fastAnswer = true;
   }
   else
   {
      char1.fastAnswer = false;
      if(Math.random() < 0.2)
      {
         char2.fastAnswer = true;
      }
      else
      {
         char2.fastAnswer = false;
      }
   }
   if(selector == char)
   {
      this.panChar = mainMenu;
      mainMenu.doEnable();
      return;
   }
   this.panChar = selector;
   var _loc3_ = mainMenu.getRandSelection();
   var q = _loc3_.question;
   var _loc4_ = _loc3_.category;
   var _loc5_ = q.getDifficulty() * 100;
   selector.sayFunction = function()
   {
      _root.camera.scene.doQuestion(q);
   };
   _root.manualSay(selector, "I'll take " + _loc4_.getTitle() + "\n for $" + _loc5_ + ".");
}
function doEndQuestion()
{
   delete this.onEnterFrame;
   questionClip.doDisable();
   questionClip.fadeOut();
   timeClip._visible = false;
   if(questionCount < MAX_QUESTIONS)
   {
      doWait(doQuestionSelect, 50);
   }
   else
   {
      doWait(startFinalRound, 50);
   }
}
function startGameEnd()
{
   char3.sayFunction = function()
   {
      _root.camera.scene.sayEndText();
   };
   _root.manualSay(char3, "The final round is over\nand we have a winner...");
}
function sayEndText()
{
   var _loc5_ = podium0;
   var _loc4_ = podium0.getScore();
   var _loc6_ = false;
   var _loc3_ = podium1.getScore();
   if(_loc3_ > _loc4_)
   {
      _loc5_ = podium1;
      _loc4_ = _loc3_;
   }
   else if(_loc3_ == _loc4_)
   {
      _loc6_ = true;
      _loc5_ = podium1;
   }
   _loc3_ = podium2.getScore();
   if(_loc3_ > _loc4_)
   {
      _loc5_ = podium2;
      _loc4_ = _loc3_;
      _loc6_ = false;
   }
   else if(_loc3_ == _loc4_)
   {
      _loc6_ = true;
      _loc5_ = podium2;
   }
   this.winner = _loc5_;
   char3.sayFunction = function()
   {
      _root.camera.scene.gameOver();
   };
   if(_loc6_ == true)
   {
      _root.manualSay(char3, "The game is a tie. There will\nbe no winner this episode.");
   }
   else
   {
      _root.manualSay(char3, _loc5_.getName() + ", you're a Brainiac!");
   }
}
function gameOver()
{
   if(winner == podium0)
   {
      char.avatar.completeEvent("gameshow_wonBrainiacs");
      dialog.showWin(podium0.getScore());
   }
   else
   {
      dialog.showLose();
   }
}
function doQuestion(q)
{
   mainMenu.doDisable();
   questionCount++;
   questionClip.setQuestion(q);
   questionClip.doShow();
   this.panChar = char;
}
function startQuestion()
{
   npcTimer = 0;
   showTime();
   timeClip._visible = true;
   questionClip.doEnable();
   char.didAnswer = char1.didAnswer = char2.didAnswer = false;
   this.onEnterFrame = doNpcWait;
}
function showTime()
{
   var _loc1_ = Math.round((MAX_WAIT_TIME - npcTimer) / 31);
   if(_loc1_ < 10)
   {
      timeClip.fld.text = "0" + _loc1_;
   }
   else
   {
      timeClip.fld.text = _loc1_;
   }
}
function pickCategories(catList, n)
{
   var _loc4_ = [];
   var _loc2_ = undefined;
   for(var _loc1_ = 0; _loc1_ < n; _loc1_++)
   {
      _loc2_ = Math.floor(Math.random() * catList.length);
      _loc4_.push(catList[_loc2_]);
      catList.splice(_loc2_, 1);
   }
   return _loc4_;
}
baseGround = 916;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 524;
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
var MAX_QUESTIONS = 15;
var MIN_NPC_WAIT = 186;
var FAST_WAIT_TIME = 124;
var MAX_WAIT_TIME = 620;
var FINAL_WAIT_TIME = 620;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var qData;
var categories;
var finals;
var panControl;
var npcTimer;
var questionCount;
var selector;
var finalCategory;
var finalResponse;
var finalWager;
var podiumIndex;
var continueFunc;
