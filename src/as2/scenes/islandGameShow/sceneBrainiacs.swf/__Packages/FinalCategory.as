class FinalCategory
{
   function FinalCategory(catTitle, qArray) /*: 4 3 2 */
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
