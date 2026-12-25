class com.poptropica.models.proxy.dailyPop.challenges.QuizResultProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function QuizResultProxy()
   {
      super();
      this._errorMessage = "QuizResultProxy::(), ERROR LOADING QUIZES RESULT";
   }
   function loadData(pCallBackFunction, pArrayQuizIDs)
   {
      this._callBackFunction = pCallBackFunction;
      this._sender.username = this._model.__get__poptropica_user().login;
      this._sender.passhash = this._model.password_hash;
      this._sender.dbid = this._model.db_id;
      for(var _loc3_ = 0; _loc3_ < pArrayQuizIDs.length; _loc3_++)
      {
         this._sender["quizids[" + _loc3_ + "]"] = pArrayQuizIDs[_loc3_];
      }
      super.doConnect("quizzes/get_user_quiz_results.php");
   }
}
