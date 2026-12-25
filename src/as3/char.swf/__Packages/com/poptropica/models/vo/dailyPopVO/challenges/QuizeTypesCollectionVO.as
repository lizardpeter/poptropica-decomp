class com.poptropica.models.vo.dailyPopVO.challenges.QuizeTypesCollectionVO extends com.poptropica.models.vo.supportClasses.VOBase
{
   function QuizeTypesCollectionVO(pData)
   {
      super(pData);
   }
   function parseData()
   {
      this._arrayOfQuizTypes = new Array();
      for(var _loc3_ in this._jsonObject)
      {
         _loc2_ = new com.poptropica.models.vo.dailyPopVO.challenges.QuizeTypeVO(_loc3_, this._jsonObject[_loc3_].quiz_type_name, this._jsonObject[_loc3_].quiz_type_thumbnail_path, this._jsonObject[_loc3_].quiz_engine_path, this._jsonObject[_loc3_].quizzes_of_type);
         trace("type id " + _loc2_.__get__id() + "; total=" + _loc2_.__get__totalCount());
         this._arrayOfQuizTypes.push(_loc2_);
      }
   }
   function getQuizeTypeById(pId)
   {
      for(var _loc2_ = 0; _loc2_ < this._arrayOfQuizTypes.length; _loc2_++)
      {
         _loc3_ = <com.poptropica.models.vo.dailyPopVO.challenges.QuizeTypeVO>(this._arrayOfQuizTypes[_loc2_]);
         if(_loc3_.__get__id() == pId)
         {
            return _loc3_;
         }
      }
      return;
   }
   function get arrayOfQuizTypes()
   {
      return this._arrayOfQuizTypes;
   }
}
