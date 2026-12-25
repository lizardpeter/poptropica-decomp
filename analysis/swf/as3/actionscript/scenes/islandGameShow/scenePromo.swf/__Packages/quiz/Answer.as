class quiz.Answer
{
   var _correct;
   var _text;
   function Answer(text, correct)
   {
      this._text = text;
      this._correct = correct;
   }
   function get text()
   {
      return this._text;
   }
   function get correct()
   {
      return this._correct;
   }
}
