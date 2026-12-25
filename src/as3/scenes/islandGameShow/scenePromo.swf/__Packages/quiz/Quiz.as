class quiz.Quiz
{
   function Quiz()
   {
      this._questions = new GroupManager();
   }
   function addQuestion(question)
   {
      question.__set__id(this._questions.addElement(question));
   }
   function getQuestion(value, category)
   {
      var _loc3_ = this._questions.getGroupWithPropertyValue(0, "used", false);
      var _loc2_ = _loc3_;
      var _loc4_ = undefined;
      if(value != undefined)
      {
         _loc2_ = _loc3_.getGroupWithPropertyValue(0, "value", value);
      }
      if(category != undefined)
      {
         _loc2_ = _loc2_.getGroupWithPropertyValue(0, "category", category);
      }
      _loc4_ = _loc2_.getRandomElement(0);
      _loc4_.__set__used(true);
      return _loc4_;
   }
   function getFinalQuestion()
   {
      var _loc3_ = this._questions.getGroupWithPropertyValue(0, "used", false);
      var _loc4_ = _loc3_.getGroupWithPropertyValue(0, "final", true);
      var _loc2_ = _loc4_.getRandomElement(0);
      _loc2_.__get__answers()[0] = _loc2_.__get__answers()[_loc2_.__get__answers().length - 1];
      _loc2_.__set__used(true);
      return _loc2_;
   }
   function resetQuestions()
   {
      this._questions.setElementsPropertyValue(0, "used", false);
   }
}
