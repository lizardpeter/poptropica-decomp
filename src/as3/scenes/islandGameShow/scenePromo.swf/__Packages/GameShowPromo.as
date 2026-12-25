class GameShowPromo extends ShellScene
{
   var _currentRound = 1;
   var _ladderLightIndex = null;
   var _ladderLightCycleActive = false;
   static var CAMPAIGN_NAME = "GameShowPromo";
   var TOTAL_QUESTIONS = 12;
   var QUESTIONS_PER_ROUND = 4;
   var SCENE_WIDTH = 1390;
   var SCENE_HEIGHT = 1250;
   var START_POPUP = "GameShow/promo/start.swf";
   var LOSE_POPUP = "GameShow/promo/lose.swf";
   var WIN_POPUP = "GameShow/promo/win.swf";
   function GameShowPromo(container, base) /*: 5 4 3 */
   {
      super(container, base);
      this._mainView = new flash.geom.Point(696, 1100);
      this._introCameraPoints = new Array();
      this._introCameraPoints.push(this._mainView);
      this._introCameraPoints.push(new flash.geom.Point(1070, 360));
      this._introCameraPoints.push(new flash.geom.Point(320, 720));
      this._introCameraPoints.push(new flash.geom.Point(1070, 720));
      this._introCameraPoints.push(new flash.geom.Point(320, 360));
      this._dialogs = new Object();
      this._conversations = new Object();
   }
   function destroy()
   {
      this._eventManager.destroy();
      this._eventManager = null;
      this._characterManager.destroy();
      this._characterManager = null;
      this._camera.destroy();
      super.destroy();
   }
   function create()
   {
      super.create();
      this.createSceneLayers();
      this._eventManager = new EventManager();
      super.__set__roomName("Game Show Promo");
      super.__set__roomNo(0);
   }
   function init2()
   {
      this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "Loaded");
      super.__get__base().btnPause._visible = false;
      super.init2();
      this._background.onRollOver = Delegate.create(this, this.sceneRollOver);
      this._camera = new fx.VirtualCamera(super.__get__sceneContainer(), com.poptropica.models.PopModelConst.__get__gameplayWidth(), com.poptropica.models.PopModelConst.__get__gameplayHeight(), 0, 0, this.SCENE_WIDTH, this.SCENE_HEIGHT);
      this._camera.setMoveRate(1, false);
      this._camera.setTargetPosition(this._mainView.x, 360);
      this._camera.addPlane(this._backdrop, 0.5);
      this._moneyContainer = this._uiContainer.createEmptyMovieClip("moneyContainer", this._uiContainer.getNextHighestDepth());
      this._quizGame = new quiz.Game(super.__get__base(), this._uiContainer);
      this._fallingMoney = new ParticleStorm(this._moneyContainer, "bill");
      this._eventManager.add(this._quizGame, "quizGame", "PickedAnswer", Delegate.create(this, this.pickedAnswer));
      this._eventManager.add(this._quizGame, "quizGame", "PickedLifeLine", Delegate.create(this, this.pickedLifeLine));
      this._eventManager.add(this._quizGame, "quizGame", "TimesUp", Delegate.create(this, this.timesUp));
      this._frameTimer = new FrameTimer(super.__get__sceneContainer());
      this.createCharacters();
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      super.__get__base().popup(this.START_POPUP);
   }
   function sceneRollOver()
   {
      super.__get__pointer().gotoAndStop("arrow");
   }
   function update()
   {
      this._camera.update();
      this._audience.update();
      this._quizGame.update();
   }
   function createSceneLayers()
   {
      this._backdropVector = super.__get__sceneContainer().attachMovie("bdVector", "bdVector", super.__get__sceneContainer().getNextHighestDepth());
      this._backgroundVector = super.__get__sceneContainer().attachMovie("bgVector", "bgVector", super.__get__sceneContainer().getNextHighestDepth());
      this._backdrop = super.__get__sceneContainer().createEmptyMovieClip("bd", super.__get__sceneContainer().getNextHighestDepth());
      this._background = super.__get__sceneContainer().createEmptyMovieClip("bg", super.__get__sceneContainer().getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(this._backgroundVector, this._background, 2052, 1250);
      utils.ImageUtils.convertToTiledBitmap(this._backdropVector, this._backdrop);
      this._audienceContainer = super.__get__sceneContainer().createEmptyMovieClip("audienceContainer", super.__get__sceneContainer().getNextHighestDepth());
      this._foregroundVector = super.__get__sceneContainer().attachMovie("fgVector", "fgVector", super.__get__sceneContainer().getNextHighestDepth());
      this._chairs = this._foregroundVector.chairs;
      this._uiContainer = super.__get__container().createEmptyMovieClip("uiContainer", super.__get__container().getNextHighestDepth());
   }
   function createCharacters()
   {
      var _loc4_ = super.__get__sceneContainer().createEmptyMovieClip("host", super.__get__sceneContainer().getNextHighestDepth());
      var _loc3_ = super.__get__sceneContainer().createEmptyMovieClip("contestant", super.__get__sceneContainer().getNextHighestDepth());
      this._characterManager = new entity.character.CharacterManager(super.__get__sceneContainer(), super.__get__base());
      this._eventManager.add(this._characterManager, "characterManager", "DialogStart", Delegate.create(this, this.dialogStarted));
      this._eventManager.add(this._characterManager, "characterManager", "DialogComplete", Delegate.create(this, this.dialogCompleted));
      this._eventManager.add(this._characterManager, "characterManager", "ConversationComplete", Delegate.create(this, this.conversationCompleted));
      this._host = new character.Host(_loc4_);
      this._host.__set__look(new entity.character.NpcLook(1, 14397787, 10066329, "squint", "subGuide", 1, "GSrHost", "GSrHost", 1, "GSrHost", 1, 1, "GSrHost", 1));
      this._host.__set__x(810);
      this._host.__set__y(1125);
      this._characterManager.add(this._host);
      this._contestant = new character.Contestant(_loc3_);
      this._contestant.__set__x(-100);
      this._contestant.__set__y(1240);
      this._characterManager.add(this._contestant);
      this._characterManager.addEventListener("Loaded", Delegate.create(this, this.charactersLoaded));
      this._characterManager.load();
      this._audience = new character.Audience(this._audienceContainer, super.__get__base());
   }
   function dialogStarted(event)
   {
   }
   function dialogCompleted(event)
   {
      trace("dialog complete : " + event.id);
      switch(event.id)
      {
         case this._dialogs.hostIntro:
            this._dialogs.hostIntro2 = this._characterManager.say(this._host, "Get ready for the most exciting quiz show on the planet!");
            break;
         case this._dialogs.hostIntro2:
            this._dialogs.hostIntro3 = this._characterManager.say(this._host, "The one and only...");
            break;
         case this._dialogs.hostIntro3:
            this._dialogs.hostIntro4 = this._characterManager.say(this._host, "Money Ladder!!!");
            break;
         case this._dialogs.hostIntro4:
            this._dialogs.hostIntro5 = this._characterManager.say(this._host, "Before we begin, here is a word from our sponsor...");
            break;
         case this._dialogs.hostIntro5:
            this.showAd();
            break;
         case this._dialogs.hostIntro6:
            this.contestantEnter();
            break;
         case this._dialogs.hostIntro7:
            this._dialogs.hostIntro8 = this._characterManager.say(this._host, "Are you excited to be here?");
            break;
         case this._dialogs.hostIntro8:
            this._conversations.hostIntro9 = this._characterManager.conversation(this._contestant, this._host, ["You bet!", "I guess so.", "Not particularly."], ["Good to hear!", "Come on, this is the chance of a lifetime! Show some enthusiasm!", "Well, let's see if we can change your mind!"]);
            break;
         case this._dialogs.hostIntro9:
            this._camera.zoom(200, 5);
            this._frameTimer.setTimer(1, Delegate.create(this._quizGame, this._quizGame.nextQuestion));
            break;
         case this._dialogs.hostRightAnswer2:
            this.showNextQuestion();
            break;
         case this._dialogs.hostEndOfRound3:
            this.showNextQuestion(false, true);
            break;
         case this._dialogs.hostCheckAnswer:
            this._conversations.playerVerify = this._characterManager.conversation(this._contestant, this._host, ["No.", "Yes."], ["Alright, which answer would you like?", "Ok then ... that answer is ..."]);
            break;
         case this._dialogs.hostWrongAnswer:
            this.showReaction(false);
            this._frameTimer.setTimer(4.4, Delegate.create(this, this.wrongAnswerResponse));
            break;
         case this._dialogs.hostWrongAnswer2:
            this._dialogs.hostWrongAnswer3 = this._characterManager.say(this._host, "Better luck next time!");
            break;
         case this._dialogs.hostOutOfTime:
         case this._dialogs.hostWrongAnswer3:
            this._host.__get__clip().avatar.meanEyes();
            super.__get__base().popup(this.LOSE_POPUP);
            break;
         case this._dialogs.hostRightAnswer:
            if(Math.random() > 0.25)
            {
               this.showReaction(true);
               this._frameTimer.setTimer(3.5, Delegate.create(this, this.rightAnswerResponse));
            }
            else
            {
               this.rightAnswerResponse();
            }
            break;
         case this._dialogs.hostEndOfRound:
            this._dialogs.hostEndOfRound2 = this._characterManager.say(this._host, "Just " + (this.TOTAL_QUESTIONS - (this._currentRound - 1) * this.QUESTIONS_PER_ROUND) + " questions left in the game!");
            break;
         case this._dialogs.hostEndOfRound2:
            this._fallingMoney.end();
            this._dialogs.hostEndOfRound3 = this._characterManager.say(this._host, "Let's keep climbing the money ladder!");
            break;
         case this._dialogs.hostPreFinalRound:
            this._dialogs.hostPreFinalRound2 = this._characterManager.say(this._host, "If you get this right, you win the game!  Good luck!");
            break;
         case this._dialogs.hostPreFinalRound2:
            this.showNextQuestion(true);
            break;
         case this._dialogs.hostWin:
            this._dialogs.hostWin2 = this._characterManager.say(this._host, "In addition to all those points and prestige, we're awarding you a special prize!");
            break;
         case this._dialogs.hostWin2:
            this._dialogs.hostWin3 = this._characterManager.say(this._host, "Hope you've had as much fun as I've had.");
            break;
         case this._dialogs.hostWin3:
            this._dialogs.hostWin4 = this._characterManager.say(this._host, "Look forward to seeing you again soon on....");
            break;
         case this._dialogs.hostWin4:
            this._dialogs.hostWin5 = this._characterManager.say(this._host, "Money Ladder!!!");
            break;
         case this._dialogs.hostWin5:
            this._dialogs.contestantWin = this._characterManager.say(this._contestant, "Umm...how do I get down from here?");
            break;
         case this._dialogs.contestantWin:
            super.__get__base().popup(this.WIN_POPUP);
            break;
         case this._dialogs.hostPickedLifeLine:
            this._dialogs.hostPickedLifeLine2 = this._characterManager.say(this._host, "Are you sure you want to use it?  You have " + this._quizGame.__get__lifelinesRemaining() + " left.");
            break;
         case this._dialogs.hostPickedLifeLine2:
            this._conversations.playerVerifyLifeLine = this._characterManager.conversation(this._contestant, this._host, ["No.", "Yes."], ["Ok then, back to the question.", "Alright, I hope they can help you!"]);
            break;
      }
   }
   function wrongAnswerResponse()
   {
      this.endReaction();
      this._dialogs.hostWrongAnswer2 = this._characterManager.say(this._host, "We were looking for the answer '" + this._currentCorrectAnswerText + "'.");
   }
   function rightAnswerResponse()
   {
      this.endReaction();
      if(this._quizGame.__get__questionNumber() + 1 == this.TOTAL_QUESTIONS)
      {
         this.preFinalQuestion();
      }
      else if(this._quizGame.__get__questionNumber() == this.TOTAL_QUESTIONS)
      {
         this.win();
      }
      else if(this._quizGame.__get__questionNumber() == this._currentRound * this.QUESTIONS_PER_ROUND)
      {
         this.completedRound();
      }
      else
      {
         this._dialogs.hostRightAnswer2 = this._characterManager.say(this._host, "On to the next question.");
      }
   }
   function showReaction(rightAnswer)
   {
      this.cameraCrowdView();
      if(rightAnswer)
      {
         this._audience.setEmotion("angry", true);
         this._audience.setEmotion("happy", false);
      }
      else
      {
         this._audience.setEmotion("angry", false);
         this._audience.setEmotion("happy", true);
      }
   }
   function endReaction()
   {
      this.moveToMainView();
      this._camera.zoom(100, 5);
      this._audience.setEmotion("normal", true);
      this._audience.setEmotion("normal", false);
   }
   function win()
   {
      this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "Win");
      this._fallingMoney.start();
      this._dialogs.hostWin = this._characterManager.say(this._host, "You did it!  You've won the game!");
   }
   function completedRound()
   {
      this._fallingMoney.start();
      this._dialogs.hostEndOfRound = this._characterManager.say(this._host, "Ok, you've completed Round " + this._currentRound + ".");
      this._currentRound++;
   }
   function preFinalQuestion()
   {
      this._dialogs.hostPreFinalRound = this._characterManager.say(this._host, "Wow, you've made it to the final question!  Congratulations!");
   }
   function conversationCompleted(event)
   {
      trace("dialog conversation complete : " + event.id);
      switch(event.id)
      {
         case this._conversations.hostIntro9:
            this._dialogs.hostIntro9 = this._characterManager.say(this._host, "Alright, let's get started!");
            break;
         case this._conversations.playerVerify:
            this.verifyAnswer(event.index);
            break;
         case this._conversations.playerVerifyLifeLine:
            this.verifyLifeLine(event.index);
            break;
      }
   }
   function showNextQuestion(final, newRound)
   {
      this.endReaction();
      this.raiseChair(newRound);
      this._camera.zoom(200, 5);
      this._frameTimer.setTimer(1, Delegate.create(this._quizGame, this._quizGame.transitionToNextQuestion, final));
   }
   function raiseChair(newRound) /*: 7 6 */
   {
      var _loc3_ = 1120;
      var _loc2_ = 50;
      if(newRound)
      {
         if(this._currentRound == 3)
         {
            _loc2_ = 150;
         }
         else
         {
            _loc2_ = 120;
         }
      }
      com.greensock.TweenLite.to(this._foregroundVector.leftSupport, 1, {_height: this._foregroundVector.leftSupport._height + _loc2_});
      com.greensock.TweenLite.to(this._foregroundVector.centerSupport, 1, {_height: this._foregroundVector.centerSupport._height + _loc2_});
      com.greensock.TweenLite.to(this._foregroundVector.rightSupport, 1, {_height: this._foregroundVector.rightSupport._height + _loc2_});
      com.greensock.TweenLite.to(this._chairs, 1, {_y: this._chairs._y - _loc2_});
      com.greensock.TweenLite.to(this._host.__get__clip(), 1, {_y: this._host.__get__clip()._y - _loc2_});
      com.greensock.TweenLite.to(this._contestant.__get__clip(), 1, {_y: this._contestant.__get__clip()._y - _loc2_});
   }
   function showExpert()
   {
      this._camera.zoom(200, 5);
      this._frameTimer.setTimer(1, Delegate.create(this._quizGame, this._quizGame.showLifeLine));
   }
   function continueQuestion()
   {
      this._camera.zoom(200, 5);
      this._frameTimer.setTimer(1, Delegate.create(this._quizGame, this._quizGame.show));
   }
   function hideQuiz()
   {
      this._quizGame.hide();
      this._frameTimer.setTimer(0.5, Delegate.create(this._camera, this._camera.zoom, 100, 5));
   }
   function verifyLifeLine(answer)
   {
      if(answer == 1)
      {
         this.showExpert();
      }
      else
      {
         this.continueQuestion();
      }
   }
   function verifyAnswer(answer)
   {
      if(answer == 1)
      {
         if(this._currentAnswerCorrect)
         {
            this._foregroundVector["screen" + (this._quizGame.__get__questionNumber() - 1)].gotoAndStop("on");
            this._dialogs.hostRightAnswer = this._characterManager.say(this._host, "Correct! '" + this._currentAnswerText + "' is the right answer!");
         }
         else
         {
            this.showLose(false);
         }
      }
      else
      {
         this.continueQuestion();
      }
   }
   function charactersLoaded()
   {
      this._frameTimer.setTimer(1, Delegate.create(this, this.delayedCharacterSetup));
   }
   function delayedCharacterSetup()
   {
      this._contestant.__get__clip().onEnterFrame = null;
      this._host.__get__clip().onEnterFrame = null;
      this._contestant.__get__clip()._xscale = -100;
      this._host.__get__clip().avatar.gotoAndPlay("sitstart");
      this._host.__get__clip().avatar.foot1._rotation = -10;
      this._host.__get__clip().avatar.foot2._rotation = -15;
   }
   function start()
   {
      this.cycleCameraView();
   }
   function cameraCrowdView()
   {
      this._camera.setMoveRate(0.1);
      var _loc3_ = Math.random();
      if(_loc3_ > 0.66 || this._quizGame.__get__questionNumber() == this.TOTAL_QUESTIONS)
      {
         this._camera.zoom(50, 5);
         return;
      }
      else if(_loc3_ > 0.33)
      {
         this._camera.zoom(200, 5);
      }
      var _loc2_ = this._camera.__get__position().y;
      if(this._quizGame.__get__questionNumber() > this.TOTAL_QUESTIONS * 0.7)
      {
         _loc2_ = 750;
      }
      var _loc4_ = [new flash.geom.Point(320, _loc2_), new flash.geom.Point(1070, _loc2_)];
      if(Math.random() > 0.5)
      {
         _loc4_ = [new flash.geom.Point(1070, _loc2_), new flash.geom.Point(320, _loc2_)];
      }
      this._camera.followPoints(_loc4_, false);
   }
   function showAd() /*: 6 */
   {
      var _loc2_ = this._uiContainer.attachMovie("sponsorAd", "ad", this._uiContainer.getNextHighestDepth());
      _loc2_._alpha = 0;
      com.greensock.TweenLite.to(_loc2_, 0.5, {_alpha: 100});
      com.greensock.TweenLite.to(_loc2_, 0.5, {delay: 13, _alpha: 0, onComplete: Delegate.create(this, this.adComplete)});
   }
   function adComplete()
   {
      this._uiContainer.ad.removeMovieClip();
      this._dialogs.hostIntro6 = this._characterManager.say(this._host, "Now put your appendages together for our first guest!");
   }
   function cycleCameraView(noIntro)
   {
      this._camera.setMoveRate(5, true);
      this._camera.followPoints(this._introCameraPoints, true);
      if(!noIntro)
      {
         this.showScreen("start");
         this._fallingMoney.start();
         this._ladderLightCycleActive = true;
         this.cycleLadderLights();
      }
   }
   function showScreen(screen) /*: 7 4 */
   {
      var _loc3_ = this._uiContainer.attachMovie(screen, "uiScreen", this._uiContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            utils.ImageUtils.convertToBitmap(_loc3_.logo, true);
            _loc3_.startButton._alpha = 0;
            com.greensock.TweenLite.to(_loc3_.startButton, 0.5, {delay: 2, _alpha: 100});
            _loc3_.startButton.onRelease = Delegate.create(this, this.hideStart);
            _loc3_.startButton.onRollOver = super.__get__base().useArrow;
            break;
      }
      _loc3_._alpha = 0;
      com.greensock.TweenLite.to(_loc3_, 0.5, {_alpha: 100});
   }
   function removeScreen()
   {
      this._uiContainer.uiScreen.removeMovieClip();
   }
   function hideStart() /*: 4 */
   {
      com.greensock.TweenLite.to(this._uiContainer.uiScreen, 0.5, {_alpha: 0, onComplete: Delegate.create(this, this.beginGame)});
   }
   function moveToMainView()
   {
      this._camera.endFollowPoints();
      this._camera.setMoveRate(0.1, false);
      this._camera.setTarget(this._chairs);
   }
   function beginGame()
   {
      this.removeScreen();
      this._fallingMoney.end();
      this._camera.endFollowPoints();
      this._camera.setMoveRate(0.1, false);
      this._camera.setTarget(this._host.__get__clip());
      this.stopLadderLightsCycle();
      this._frameTimer.setTimer(1, Delegate.create(this, this.hostIntro));
   }
   function contestantEnter() /*: 5 */
   {
      this._audience.setEmotion("happy", false);
      this._camera.zoom(200, 5);
      this._camera.setTarget(this._contestant.__get__clip());
      this._contestant.__get__clip().avatar.gotoAndPlay("walk");
      com.greensock.TweenLite.to(this._contestant.__get__clip(), 4, {ease: com.greensock.easing.Linear.easeNone, _x: 585, onComplete: Delegate.create(this, this.contestantJump)});
   }
   function contestantJump() /*: 4 */
   {
      this._contestant.__get__clip().avatar.gotoAndPlay("falling");
      com.greensock.TweenLite.to(this._contestant.__get__clip(), 0.5, {_y: 1125, onComplete: Delegate.create(this, this.contestantReady)});
   }
   function contestantReady()
   {
      this._contestant.__get__clip().avatar.gotoAndPlay("sitstart");
      this._contestant.__get__clip().avatar.foot1._rotation = -10;
      this._contestant.__get__clip().avatar.foot2._rotation = -15;
      this.moveToMainView();
      this._frameTimer.setTimer(0.75, Delegate.create(this, this.doIntroDialog));
      this._frameTimer.setTimer(0.4, Delegate.create(this, this.zoomOut));
   }
   function zoomOut()
   {
      this._camera.zoom(100, 5);
   }
   function hostIntro()
   {
      this._contestant.__get__clip()._x = 585;
      this._contestant.__get__clip()._y = 1125;
      this._characterManager.conversation(this._contestant, this._host, ["Fine, I guess.", "Great", "Not so hot"], ["Good to hear!", "Excellent!", "That's too bad"]);
   }
   function doIntroDialog()
   {
      this._audience.setEmotion("normal", true);
      this._audience.setEmotion("normal", false);
      this._dialogs.hostIntro7 = this._characterManager.say(this._host, "Great to have you on the show!");
   }
   function pickedAnswer(event)
   {
      this.hideQuiz();
      this._frameTimer.setTimer(1, Delegate.create(this, this.showPickedAnswer));
      this._currentAnswerCorrect = event.correct;
      this._currentAnswerText = event.text;
      this._currentCorrectAnswerText = event.correctAnswer;
   }
   function pickedLifeLine(event)
   {
      this.hideQuiz();
      this._frameTimer.setTimer(1, Delegate.create(this, this.showLifeLine, event.expert));
   }
   function showLifeLine(expert)
   {
      this._dialogs.hostPickedLifeLine = this._characterManager.say(this._host, "You selected the '" + expert + "' lifeline.");
   }
   function showPickedAnswer()
   {
      this._dialogs.hostCheckAnswer = this._characterManager.say(this._host, "Is '" + this._currentAnswerText + "' your final answer?");
   }
   function timesUp(event)
   {
      this.transitionToLose(true);
   }
   function transitionToLose(outOfTime)
   {
      this.hideQuiz();
      this._frameTimer.setTimer(1, Delegate.create(this, this.showLose, true));
   }
   function showLose(outOfTime)
   {
      if(outOfTime)
      {
         this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "Lose", "OutOfTime", this._quizGame.__get__questionNumber());
         this._dialogs.hostOutOfTime = this._characterManager.say(this._host, "Ooops, you ran out of time.  Too bad!");
      }
      else
      {
         this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "Lose", "WrongAnswer", this._quizGame.__get__questionNumber());
         this._dialogs.hostWrongAnswer = this._characterManager.say(this._host, "Incorrect!  Sorry!");
      }
   }
   function cycleLadderLights()
   {
      if(!this._ladderLightCycleActive)
      {
         return;
      }
      if(this._ladderLightIndex != null)
      {
         this._foregroundVector["screen" + this._ladderLightIndex].gotoAndStop("off");
         this._ladderLightIndex++;
         if(this._ladderLightIndex > this.TOTAL_QUESTIONS)
         {
            this._ladderLightIndex = 0;
         }
      }
      else
      {
         this._ladderLightIndex = 0;
      }
      this._foregroundVector["screen" + this._ladderLightIndex].gotoAndStop("on");
      this._ladderLightTimer = this._frameTimer.setTimer(0.05, Delegate.create(this, this.cycleLadderLights));
   }
   function stopLadderLightsCycle()
   {
      this._ladderLightCycleActive = false;
      this._frameTimer.clearTimer(this._ladderLightTimer);
      this._foregroundVector["screen" + this._ladderLightIndex].gotoAndStop("off");
   }
}
