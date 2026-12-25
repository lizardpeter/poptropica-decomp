class entity.character.dialog.Exchange
{
   function Exchange(question, questionID, answerID) /*: 5 3 2 4 */
   {
      this._question = question;
      this._questionID = questionID;
      this._answerID = answerID;
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
   function get questionID()
   {
      return this._questionID;
   }
   function get answerID()
   {
      return this._answerID;
   }
   function get question()
   {
      return this._question;
   }
}
