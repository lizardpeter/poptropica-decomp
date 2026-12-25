class Response
{
   var isAnswer;
   var str;
   function Response(text, answer)
   {
      this.str = text;
      if(answer == null)
      {
         this.isAnswer = false;
      }
      else
      {
         this.isAnswer = answer;
      }
   }
   function isCorrect()
   {
      return this.isAnswer;
   }
   function getString()
   {
      return this.str;
   }
}
