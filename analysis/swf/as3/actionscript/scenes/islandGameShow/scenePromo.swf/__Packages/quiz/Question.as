class quiz.Question
{
   var _answers;
   var _category;
   var _id;
   var _text;
   var _value;
   var _used = false;
   var _final = false;
   function Question(text, category, value)
   {
      this._text = text;
      this._category = category;
      this._value = value;
      this._answers = new Array();
   }
   function addAnswer(answer)
   {
      this._answers.push(answer);
   }
   function checkAnswer(index)
   {
      return Boolean(quiz.Answer(this._answers[index]).correct);
   }
   function mix()
   {
      utils.ArrayUtils.shuffleArray(this._answers);
   }
   function get correct()
   {
      for(var _loc2_ in this._answers)
      {
         if(this._answers[_loc2_].correct)
         {
            return this._answers[_loc2_];
         }
      }
   }
   function get wrong()
   {
      for(var _loc2_ in this._answers)
      {
         if(!this._answers[_loc2_].correct)
         {
            return this._answers[_loc2_];
         }
      }
   }
   function get text()
   {
      return this._text;
   }
   function get category()
   {
      return this._category;
   }
   function get value()
   {
      return this._value;
   }
   function get answers()
   {
      return this._answers;
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
   function get used()
   {
      return this._used;
   }
   function set used(used)
   {
      this._used = used;
   }
   function set final(final)
   {
      this._final = final;
   }
   function get final()
   {
      return this._final;
   }
}
