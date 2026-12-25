class FinalCategory
{
   var questions;
   var title;
   function FinalCategory(catTitle, qArray)
   {
      this.title = catTitle;
      this.questions = qArray;
   }
   function getQuestion()
   {
      return this.questions[Math.floor(Math.random() * this.questions.length)];
   }
   function getTitle()
   {
      return this.title;
   }
}
