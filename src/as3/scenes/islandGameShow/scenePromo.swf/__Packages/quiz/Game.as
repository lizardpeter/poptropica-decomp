class quiz.Game
{
   var _score = 0;
   var _ui = null;
   var _questionNumber = 0;
   var _lifelinesRemaining = 3;
   var _answersReady = false;
   var _pauseTimer = false;
   var ASSET = "scenes/islandGameShow/assets/moneyLadderUI.swf";
   var DIALOG_ASSET = "scenes/islandGameShow/assets/promo_dialog.swf";
   var QUESTION_TIME = 310;
   var ANSWER_DELAY_TIME = 4;
   function Game(base, container) /*: 6 4 5 */
   {
      this._base = base;
      this._container = container;
      this._frameTimer = new FrameTimer(this._container);
      this._eventManager = new EventManager();
      this._quiz = new quiz.Quiz();
      this._questionValue = new Array();
      this._questionValue[0] = {value: 1000, difficulty: 1};
      this._questionValue[1] = {value: 2000, difficulty: 1};
      this._questionValue[2] = {value: 4000, difficulty: 2};
      this._questionValue[3] = {value: 8000, difficulty: 2};
      this._questionValue[4] = {value: 15000, difficulty: 3};
      this._questionValue[5] = {value: 30000, difficulty: 3};
      this._questionValue[6] = {value: 50000, difficulty: 3};
      this._questionValue[7] = {value: 75000, difficulty: 4};
      this._questionValue[8] = {value: 125000, difficulty: 4};
      this._questionValue[9] = {value: 250000, difficulty: 4};
      this._questionValue[10] = {value: 500000, difficulty: 5};
      this._questionValue[11] = {value: 1000000, difficulty: 6};
      quiz.Expert.init();
      this.build();
      mx.events.EventDispatcher.initialize(this);
   }
   function nextQuestion(final) /*: 7 6 */
   {
      if(this._ui == null)
      {
         this.loadUI();
         return;
      }
      else
      {
         this.show(true);
      }
      this._ui.score.text = "Current Score : " + this._score;
      this._currentQuestionInfo = this._questionValue[this._questionNumber];
      if(this._lifelinesRemaining == 0)
      {
         this._ui.lifeLine._visible = false;
         this._ui.lifeLine._xscale = 10;
      }
      if(final)
      {
         this._currentQuestion = this._quiz.getFinalQuestion();
      }
      else
      {
         this._currentQuestion = this._quiz.getQuestion(this._currentQuestionInfo.difficulty);
         this._currentQuestion.mix();
      }
      this._ui.question.htmlText = "<font color='#f9e706'>" + this._currentQuestion.__get__category() + " : </font>" + this._currentQuestion.__get__text();
      var _loc2_ = this._currentQuestion.__get__answers();
      this._ui.answerButton0.answer.text = _loc2_[0].text;
      this._ui.answerButton1.answer.text = _loc2_[1].text;
      this._ui.answerButton2.answer.text = _loc2_[2].text;
      this._ui.answerButton3.answer.text = _loc2_[3].text;
      this._ui.answerButton0._alpha = 0;
      this._ui.answerButton1._alpha = 0;
      this._ui.answerButton2._alpha = 0;
      this._ui.answerButton3._alpha = 0;
      this._ui.question._alpha = 0;
      this._ui.score._alpha = 0;
      this._timerBar.reset();
      this._answersReady = false;
      com.greensock.TweenLite.to(this._ui.answerButton0, 0.5, {delay: this.ANSWER_DELAY_TIME, _alpha: 100, onComplete: Delegate.create(this, this.startTimer)});
      com.greensock.TweenLite.to(this._ui.answerButton1, 0.5, {delay: this.ANSWER_DELAY_TIME, _alpha: 100});
      com.greensock.TweenLite.to(this._ui.answerButton2, 0.5, {delay: this.ANSWER_DELAY_TIME, _alpha: 100});
      com.greensock.TweenLite.to(this._ui.answerButton3, 0.5, {delay: this.ANSWER_DELAY_TIME, _alpha: 100});
      com.greensock.TweenLite.to(this._ui.score, 0.5, {_alpha: 100});
      com.greensock.TweenLite.to(this._ui.question, 0.5, {_alpha: 100});
      this._questionNumber++;
   }
   function show(init) /*: 6 5 */
   {
      if(this._ui._alpha != 100)
      {
         if(init)
         {
            com.greensock.TweenLite.to(this._ui, 0.5, {_alpha: 100});
         }
         else
         {
            com.greensock.TweenLite.to(this._ui, 0.5, {_alpha: 100, onComplete: Delegate.create(this, this.answersReady)});
         }
         this._ui.lifeLine.athleteButton.gotoAndStop("off");
         this._ui.lifeLine.starletButton.gotoAndStop("off");
         this._ui.lifeLine.professorButton.gotoAndStop("off");
         this._ui.lifeLine.icons.gotoAndStop("ready");
         _loc2_ = this._currentQuestion.__get__answers();
         this._ui.answerButton0.answer.text = _loc2_[0].text;
         this._ui.answerButton1.answer.text = _loc2_[1].text;
         this._ui.answerButton2.answer.text = _loc2_[2].text;
         this._ui.answerButton3.answer.text = _loc2_[3].text;
      }
   }
   function answersReady()
   {
      this._answersReady = true;
   }
   function hide() /*: 3 */
   {
      com.greensock.TweenLite.to(this._ui, 0.5, {_alpha: 0});
   }
   function transitionToNextQuestion(final)
   {
      this._timerBar.reset();
      this._ui.lifeLine.athleteButton.gotoAndStop("off");
      this._ui.lifeLine.starletButton.gotoAndStop("off");
      this._ui.lifeLine.professorButton.gotoAndStop("off");
      this._ui.lifeLine.icons.gotoAndStop("ready");
      this._ui.answerButton0._alpha = 0;
      this._ui.answerButton1._alpha = 0;
      this._ui.answerButton2._alpha = 0;
      this._ui.answerButton3._alpha = 0;
      this._ui.question._alpha = 0;
      this._ui.score._alpha = 0;
      this._ui.answerA.gotoAndPlay(1);
      this._ui.answerB.gotoAndPlay(1);
      this._ui.answerC.gotoAndPlay(1);
      this._ui.answerD.gotoAndPlay(1);
      this._ui.questionBack.gotoAndPlay(1);
      this._ui.leftArm.gotoAndPlay(1);
      this._ui.rightArm.gotoAndPlay(1);
      this._ui.gotoAndPlay(1);
      this._ui._alpha = 100;
      this._frameTimer.setTimer(2, Delegate.create(this, this.nextQuestion, final));
   }
   function update()
   {
      if(this._ui._alpha == 100 && !this._pauseTimer)
      {
         this._timerBar.update();
      }
   }
   function showLifeLine()
   {
      this.show();
      this._timerBar.reset();
      var _loc5_ = utils.ArrayUtils.searchArray(this._currentQuestion.__get__category(), quiz.Expert.knowledge[this._expert]);
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "UseLifeLine", this._questionNumber, this._expert);
      if(_loc5_)
      {
         _loc2_ = "Oh, I'm pretty sure I know this!";
         _loc4_ = 0.9;
      }
      else
      {
         _loc2_ = "Hmm, this really isn't my specialty, but I'll try my best.";
         _loc4_ = 0.5;
      }
      if(utils.Rnd.bool(_loc4_))
      {
         _loc2_ += "\nI'd choose '" + this._currentQuestion.__get__correct().__get__text() + ".'";
      }
      else
      {
         _loc2_ += "\nUmm...I think it might be... '" + this._currentQuestion.__get__wrong().__get__text() + "?'";
      }
      this._lifelinesRemaining--;
      var _loc3_ = undefined;
      if(this._expert == quiz.Expert.ATHLETE)
      {
         _loc3_ = new entity.character.Look([1, "undefined", 5409172, "0x0x999999", "squint", "subGuide", 1, "GSrAthlet02", 1, 1, "GSrAthlet02", 1, 1, "GSrAthlet02", 1], true);
      }
      else if(this._expert == quiz.Expert.PROFESSOR)
      {
         _loc3_ = new entity.character.Look([1, "undefined", 10534846, "0x0x999999", "squint", "subGuide", 1, "GSrProf", "MTtownie02", "MTferris", "GSrProf", 1, 1, "GSrProf", 1], true);
      }
      else if(this._expert == quiz.Expert.STARLET)
      {
         _loc3_ = new entity.character.Look([1, "undefined", 14908172, 10066329, "squint", "subGuide", 1, "GSrPopc", "GSrPopc", "MTferris", "GSrPopc", 1, 1, "GsrPopc", 1], true);
      }
      this._characterDialog.show(_loc3_, _loc2_);
      this._answersReady = true;
   }
   function build()
   {
      this._data = new quiz.QuizData();
      this._eventManager.add(this._data, "dataLoader", "Loaded", Delegate.create(this, this.dataLoaded));
      this._data.load();
   }
   function dataLoaded(event)
   {
      this._eventManager.remove(this._data, "dataLoader", "Loaded");
      var _loc2_ = this._data.__get__questions();
      for(var _loc3_ in _loc2_)
      {
         this._quiz.addQuestion(_loc2_[_loc3_]);
      }
   }
   function setupUI()
   {
      this._ui.answerButton0.onRelease = Delegate.create(this, this.chooseAnswer, 0);
      this._ui.answerButton1.onRelease = Delegate.create(this, this.chooseAnswer, 1);
      this._ui.answerButton2.onRelease = Delegate.create(this, this.chooseAnswer, 2);
      this._ui.answerButton3.onRelease = Delegate.create(this, this.chooseAnswer, 3);
      this._ui.answerButton0.onRollOver = Delegate.create(this, this.answerRollOver, 0);
      this._ui.answerButton1.onRollOver = Delegate.create(this, this.answerRollOver, 1);
      this._ui.answerButton2.onRollOver = Delegate.create(this, this.answerRollOver, 2);
      this._ui.answerButton3.onRollOver = Delegate.create(this, this.answerRollOver, 3);
      this._ui.answerButton0.onRollOut = Delegate.create(this, this.answerRollOut, 0);
      this._ui.answerButton1.onRollOut = Delegate.create(this, this.answerRollOut, 1);
      this._ui.answerButton2.onRollOut = Delegate.create(this, this.answerRollOut, 2);
      this._ui.answerButton3.onRollOut = Delegate.create(this, this.answerRollOut, 3);
      this._ui.lifeLine.athleteButton.onRelease = Delegate.create(this, this.chooseLifeLine, quiz.Expert.ATHLETE);
      this._ui.lifeLine.starletButton.onRelease = Delegate.create(this, this.chooseLifeLine, quiz.Expert.STARLET);
      this._ui.lifeLine.professorButton.onRelease = Delegate.create(this, this.chooseLifeLine, quiz.Expert.PROFESSOR);
      this._ui.lifeLine.athleteButton.onRollOver = Delegate.create(this, this.lifeLineRollOver, quiz.Expert.ATHLETE);
      this._ui.lifeLine.starletButton.onRollOver = Delegate.create(this, this.lifeLineRollOver, quiz.Expert.STARLET);
      this._ui.lifeLine.professorButton.onRollOver = Delegate.create(this, this.lifeLineRollOver, quiz.Expert.PROFESSOR);
      this._ui.lifeLine.athleteButton.onRollOut = this._ui.lifeLine.athleteButton.onDragOut = Delegate.create(this, this.lifeLineRollOut);
      this._ui.lifeLine.starletButton.onRollOut = this._ui.lifeLine.starletButton.onDragOut = Delegate.create(this, this.lifeLineRollOut);
      this._ui.lifeLine.professorButton.onRollOut = this._ui.lifeLine.professorButton.onDragOut = Delegate.create(this, this.lifeLineRollOut);
      this._frameTimer.setTimer(2, Delegate.create(this, this.nextQuestion));
      this._timerBar = new ActivationBar();
      this._timerBar.addEventListener("ActivationComplete", Delegate.create(this, this.timesUp));
      this._timerBar.__set__activationTime(this.QUESTION_TIME);
      this._timerBar.setClip(this._ui.timer, this._ui.timer.bar);
      this._timerBar.__set__empty(true);
      this._characterDialog = new quiz.CharacterDialog(this._container, this.DIALOG_ASSET);
      this._eventManager.add(this._characterDialog, "characterDialog", "Complete", Delegate.create(this, this.dialogComplete));
   }
   function answerRollOver(index)
   {
      var _loc2_ = this._currentQuestion.__get__answers();
      if(this._ui._alpha == 100 && this._ui["answerButton" + index]._alpha == 100 && _loc2_[index].text != undefined)
      {
         this._base.useArrow();
         this._ui["answerButton" + index].answer.htmlText = "<font color='#00cbff'>" + _loc2_[index].text + "</font>";
      }
   }
   function answerRollOut(index)
   {
      var _loc2_ = this._currentQuestion.__get__answers();
      if(this._ui._alpha == 100 && this._ui["answerButton" + index]._alpha == 100 && _loc2_[index].text != undefined)
      {
         this._ui["answerButton" + index].answer.htmlText = _loc2_[index].text;
      }
   }
   function buttonRollOver()
   {
      if(this._ui._alpha == 100)
      {
         this._base.useArrow();
      }
   }
   function loadUI()
   {
      var _loc3_ = new MovieClipLoader();
      var _loc2_ = new Object();
      _loc2_.onLoadInit = Delegate.create(this, this.setupUI);
      _loc2_.onLoadError = Delegate.create(this, this.loadError);
      _loc3_.addListener(_loc2_);
      this._ui = this._container.createEmptyMovieClip("quizUI", this._container.getNextHighestDepth());
      _loc3_.loadClip(this.ASSET, this._ui);
   }
   function chooseAnswer(index) /*: 7 2 */
   {
      if(this._ui._alpha == 100 && this._answersReady)
      {
         this._answersReady = false;
         this._characterDialog.hide();
         if(<quiz.Answer>(this._currentQuestion.__get__answers()[index]).__get__correct())
         {
            this._score = Number(this._currentQuestionInfo.value);
         }
         this.dispatchEvent({type: "PickedAnswer", correctAnswer: <quiz.Answer>(this._currentQuestion.__get__correct()).__get__text(), text: <quiz.Answer>(this._currentQuestion.__get__answers()[index]).__get__text(), correct: <quiz.Answer>(this._currentQuestion.__get__answers()[index]).__get__correct()});
      }
   }
   function loadError()
   {
      trace("load error : " + this._ui);
   }
   function startTimer()
   {
      this._answersReady = true;
      this._timerBar.begin();
   }
   function timesUp() /*: 3 */
   {
      this.dispatchEvent({type: "TimesUp"});
   }
   function dialogComplete(event)
   {
      this._timerBar.begin();
   }
   function chooseLifeLine(expert) /*: 4 2 */
   {
      if(this._ui._alpha == 100 && this._answersReady)
      {
         if(!this._base.isActiveMember())
         {
            this.showMembersOnly();
         }
         else if(this._lifelinesRemaining > 0)
         {
            this._ui.lifeLine[this._expert + "Button"].gotoAndStop("off");
            this._expert = expert;
            this.dispatchEvent({type: "PickedLifeLine", expert: this._expert});
            this._ui.lifeLine[expert + "Button"].gotoAndStop("on");
            this._answersReady = false;
         }
      }
   }
   function lifeLineRollOver(expert)
   {
      if(this._lifelinesRemaining > 0 && this._ui._alpha == 100)
      {
         trace("expert : " + expert);
         this._ui.lifeLine.icons.gotoAndStop(expert);
      }
   }
   function lifeLineRollOut()
   {
      if(this._ui._alpha == 100)
      {
         this._ui.lifeLine.icons.gotoAndStop("ready");
      }
   }
   function showMembersOnly()
   {
      this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "Non-member clicked lifeline");
      this._pauseTimer = true;
      var _loc2_ = this._ui.attachMovie("membersOnly", "membersOnly", this._ui.getNextHighestDepth());
      _loc2_.learnButton.onRelease = Delegate.create(this, this.learnMore);
      _loc2_.closeButton.onRelease = Delegate.create(this, this.closeMembersOnly);
   }
   function closeMembersOnly()
   {
      this._ui.membersOnly.removeMovieClip();
      this._pauseTimer = false;
   }
   function learnMore()
   {
      this._base.trackCampaign(GameShowPromo.CAMPAIGN_NAME, "Get MemberShip Clicked");
      var _loc2_ = this._ui.createEmptyMovieClip("send_mc", this._ui.getNextHighestDepth());
      trace("learn more!" + _loc2_);
      _loc2_.login = this._base.avatar.loadLogin();
      _loc2_.logged_in = this._base.avatar.isRegistred() ? 1 : 0;
      _loc2_.getURL("http://www.poptropica.com/about/membership-tour.html", "_blank", "POST");
   }
   function get questionNumber()
   {
      return this._questionNumber;
   }
   function get lifelinesRemaining()
   {
      return this._lifelinesRemaining;
   }
   function get expert()
   {
      return this._expert;
   }
}
