class com.poptropica.models.vo.dailyPopVO.challenges.QuizesCollectionHolder
{
   function QuizesCollectionHolder(pArrayOfTypes)
   {
      this._arrayOfQuizesCollections = new Array();
      for(var _loc2_ = 0; _loc2_ < pArrayOfTypes.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeTypeVO>(pArrayOfTypes[_loc2_]).__get__id();
         this._arrayOfQuizesCollections.push(new com.poptropica.models.vo.dailyPopVO.challenges.QuizesCollectionVO(_loc3_));
      }
   }
   function getQuizeCollectionByType(pType)
   {
      for(var _loc2_ = 0; _loc2_ < this._arrayOfQuizesCollections.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizesCollectionVO>(this._arrayOfQuizesCollections[_loc2_]);
         if(_loc3_.__get__typeID() == pType)
         {
            return _loc3_;
         }
      }
      return;
   }
}
