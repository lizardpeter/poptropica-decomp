class Category
{
   function Category(catTitle, questions)
   {
      this.title = catTitle;
      this.levels = [];
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      for(var _loc2_ = questions.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc4_ = questions[_loc2_];
         _loc3_ = Number(_loc4_.difficulty) - 1;
         if(this.levels[_loc3_] == null)
         {
            this.levels[_loc3_] = [];
         }
         this.levels[_loc3_].push(_loc4_);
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
