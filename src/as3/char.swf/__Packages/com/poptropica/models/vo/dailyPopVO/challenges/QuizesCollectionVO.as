class com.poptropica.models.vo.dailyPopVO.challenges.QuizesCollectionVO
{
   function QuizesCollectionVO(pType)
   {
      this._typeID = pType;
      this._arrayOfQuizes = new Array();
      this._arrayOfQuizesResult = new Array();
   }
   function getQuizVoById(pId)
   {
      for(var _loc2_ = 0; _loc2_ < this._arrayOfQuizes.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeVO>(this._arrayOfQuizes[_loc2_]);
         if(_loc3_.__get__id() == pId)
         {
            return _loc3_;
         }
      }
      return;
   }
   function getQuizResultVoById(pId)
   {
      for(var _loc2_ = 0; _loc2_ < this._arrayOfQuizesResult.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeResultVO>(this._arrayOfQuizesResult[_loc2_]);
         if(_loc3_.__get__id() == pId)
         {
            return _loc3_;
         }
      }
      return;
   }
   function reSaveQuizResult(res)
   {
      for(var _loc2_ = 0; _loc2_ < this._arrayOfQuizesResult.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeResultVO>(this._arrayOfQuizesResult[_loc2_]);
         if(_loc3_.__get__id() == res.__get__id())
         {
            this._arrayOfQuizesResult[_loc2_] = res;
            return;
         }
      }
   }
   function getQuizVoByIndex(pIndex)
   {
      return <com.poptropica.models.vo.dailyPopVO.challenges.QuizeVO>(this._arrayOfQuizes[pIndex]);
   }
   function getElements(pOffset, pQuantity)
   {
      var _loc3_ = new Array();
      var _loc4_ = pOffset + pQuantity;
      for(var _loc2_ = pOffset; _loc2_ < _loc4_; _loc2_++)
      {
         if(this._arrayOfQuizes[_loc2_])
         {
            _loc3_.push(this._arrayOfQuizes[_loc2_]);
         }
         else
         {
            return _loc3_;
         }
      }
      return _loc3_;
   }
   function isThisNumberOfElementsInCollection(pOffset, pQuantity)
   {
      com.poptropica.util.Debug.trace("QuizesCollectionVO :: isThisNumberOfElementsInCollection::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc5_ = com.poptropica.models.PopModel.getInstance().getChallengesVO().__get__quizeTypesCollection().getQuizeTypeById(this.__get__typeID());
      if(this.__get__arrayOfQuizes().length >= _loc5_.__get__totalCount() && _loc5_.__get__totalCount() && this.__get__arrayOfQuizes().length)
      {
         return true;
      }
      var _loc3_ = pOffset + pQuantity;
      for(var _loc2_ = pOffset; _loc2_ < _loc3_; _loc2_++)
      {
         if(!this._arrayOfQuizes[_loc2_])
         {
            return false;
         }
      }
      return true;
   }
   function setResultCollection(pData)
   {
      this._quizesResultParser = new com.poptropica.models.vo.dailyPopVO.challenges.QuizesResultCollectionVOParser(pData);
      for(var _loc2_ = 0; _loc2_ < this._quizesResultParser.__get__arrayOfQuizesResult().length; _loc2_++)
      {
         _loc3_ = this._quizesResultParser.__get__arrayOfQuizesResult()[_loc2_];
         this.reSaveQuizResult(_loc3_);
      }
      trace("QuizesCollectionVO::setResultCollection.length->" + this._arrayOfQuizesResult.length + "; type=" + this.__get__typeID());
   }
   function setCollection(pData)
   {
      this._quizesParser = new com.poptropica.models.vo.dailyPopVO.challenges.QuizeCollectionVOParser(pData);
      this.addEmptyResultsForNewQuizes(this._quizesParser.__get__arrayOfQuizes());
      this._arrayOfQuizes = this._arrayOfQuizes.concat(this._quizesParser.__get__arrayOfQuizes());
      trace("QuizesCollectionVO::setCollection.length->" + this._arrayOfQuizes.length + " ; type= " + this.__get__typeID());
   }
   function addEmptyResultsForNewQuizes(pArrayOfQuizes)
   {
      for(var _loc2_ = 0; _loc2_ < pArrayOfQuizes.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeVO>(pArrayOfQuizes[_loc2_]);
         _loc4_ = new com.poptropica.models.vo.dailyPopVO.challenges.QuizeResultVO(_loc3_.__get__id(), 0, 0, 0);
         this._arrayOfQuizesResult.push(_loc4_);
      }
   }
   function get arrayOfQuizes()
   {
      return this._arrayOfQuizes;
   }
   function get arrayOfQuizesResult()
   {
      return this._arrayOfQuizesResult;
   }
   function get typeID()
   {
      return this._typeID;
   }
}
