class com.poptropica.controllers.commands.dailyPop.challenges.GetQuizesCommand extends com.poptropica.controllers.commands.CommandDispatcher
{
   function GetQuizesCommand()
   {
      super();
      com.poptropica.util.Debug.trace("GetQuizesCommand::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._popModel = com.poptropica.models.PopModel.getInstance();
      this._popController = com.poptropica.controllers.PopController.getInstance(this._popModel);
   }
   function exec(pQuantity, pOffset, pType, pChallengeQuizId) /*: 8 6 5 2 7 */
   {
      com.poptropica.util.Debug.trace("GetQuizesCommand::exec()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc4_ = this._popModel.getChallengesVO().__get__quizesCollectionHolder().getQuizeCollectionByType(pType);
      var _loc3_ = !_loc4_.isThisNumberOfElementsInCollection(pOffset, pQuantity);
      if(_loc3_ == true)
      {
         this._quizCollectionType = pType;
         this.loadQuizes(pQuantity, pOffset, pType, pChallengeQuizId);
      }
      else
      {
         this._popModel.notifyQuizesWithResultsLoaded();
      }
   }
   function loadQuizes(pQuantity, pOffset, pType, pChallengeQuizId) /*: 7 5 3 4 6 */
   {
      var _loc2_ = new com.poptropica.models.proxy.dailyPop.challenges.GetQuizesProxy();
      _loc2_.loadData(com.poptropica.util.EventDelegate.create(this, this.onQuizesDataLoaded), pQuantity, pOffset, pType, pChallengeQuizId);
   }
   function getQuizesResult(qc)
   {
      var _loc4_ = new Array();
      for(var _loc2_ = 0; _loc2_ < qc.__get__arrayOfQuizes().length; _loc2_++)
      {
         _loc4_.push(<com.poptropica.models.vo.dailyPopVO.challenges.QuizeVO>(qc.__get__arrayOfQuizes()[_loc2_]).__get__id());
      }
      var _loc5_ = new com.poptropica.models.proxy.dailyPop.challenges.QuizResultProxy();
      _loc5_.loadData(com.poptropica.util.EventDelegate.create(this, this.onQuizResultsLoaded), _loc4_);
   }
   function onQuizResultsLoaded(pData)
   {
      var _loc2_ = this._popModel.getChallengesVO().__get__quizesCollectionHolder().getQuizeCollectionByType(this._quizCollectionType);
      _loc2_.setResultCollection(pData);
      this._popModel.notifyQuizesWithResultsLoaded();
   }
   function onQuizesDataLoaded(pData)
   {
      var _loc2_ = this._popModel.getChallengesVO().__get__quizesCollectionHolder().getQuizeCollectionByType(this._quizCollectionType);
      _loc2_.setCollection(pData);
      this.getQuizesResult(_loc2_);
   }
}
