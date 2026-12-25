class Category
{
   var levels;
   var title;
   function Category(catTitle, questions)
   {
      this.title = catTitle;
      this.levels = [];
      var _loc4_;
      var _loc3_;
      var _loc2_ = questions.length - 1;
      while(_loc2_ >= 0)
      {
         _loc4_ = questions[_loc2_];
         _loc3_ = Number(_loc4_.difficulty) - 1;
         if(this.levels[_loc3_] == null)
         {
            this.levels[_loc3_] = [];
         }
         this.levels[_loc3_].push(_loc4_);
         _loc2_ = _loc2_ - 1;
      }
   }
   function getQuestion(lvl)
   {
      var _loc2_ = this.levels[lvl];
      return _loc2_[Math.floor(Math.random() * _loc2_.length)];
   }
   function getTitle()
   {
      return this.title;
   }
}
