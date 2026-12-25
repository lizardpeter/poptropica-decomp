class com.poptropica.models.proxy.dailyPop.challenges.SubmitQuizProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function SubmitQuizProxy()
   {
      super();
      this._errorMessage = "SubmitQuiz::(), ERROR SUBMITING QUIZ RESULTS";
   }
   function sendData(pCallBackFunction, pQuizId, pScore, pWinLoss, pTime, pPersonalHighScore) /*: 9 7 8 5 6 4 3 */
   {
      this._callBackFunction = pCallBackFunction;
      this._sender.username = this._model.__get__poptropica_user().login;
      this._sender.passhash = this._model.__get__poptropica_user().password_hash;
      this._sender.dbid = this._model.db_id;
      this._sender.quizid = pQuizId;
      this._sender.quiz_score = pScore;
      this._sender.win = pWinLoss;
      if(pPersonalHighScore)
      {
         this._sender.personal_high_score = pPersonalHighScore;
      }
      if(pTime)
      {
         this._sender.quiz_time = pTime;
      }
      super.doConnect("quizzes/submit_quiz.php");
   }
}
