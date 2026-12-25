class com.poptropica.models.proxy.dailyPop.SubmitGameProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function SubmitGameProxy()
   {
      super();
      this._errorMessage = "SubmitGameProxy::(), ERROR SENDING GAME RESULTS";
   }
   function sendData(pCallBackFunction, pGameId, pScore, pLevel, pWin, pLoss, pGameTime, pPersonalHighScore, pCategory) /*: 12 11 3 10 7 9 6 4 5 8 */
   {
      this._callBackFunction = pCallBackFunction;
      if(this._model.__get__poptropica_user().__get__login())
      {
         this._sender.username = this._model.__get__poptropica_user().login;
      }
      if(this._model.__get__password_hash())
      {
         this._sender.passhash = this._model.password_hash;
      }
      if(this._model.__get__db_id())
      {
         this._sender.dbid = this._model.db_id;
      }
      if(pGameId)
      {
         this._sender.gameid = pGameId;
      }
      if(pLevel)
      {
         this._sender.level = pLevel;
      }
      if(pWin)
      {
         this._sender.win = pWin;
      }
      if(pLoss)
      {
         this._sender.loss = pLoss;
      }
      if(pGameTime)
      {
         this._sender.game_time = pGameTime;
      }
      if(pPersonalHighScore)
      {
         this._sender.personal_high_score = pPersonalHighScore;
      }
      if(pCategory)
      {
         this._sender.category = pCategory;
      }
      this._sender.score = pScore;
      super.doConnect("games/interface/submit_game.php");
   }
}
