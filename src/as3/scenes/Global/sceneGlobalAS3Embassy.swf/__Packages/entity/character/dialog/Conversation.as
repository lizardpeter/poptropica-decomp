class entity.character.dialog.Conversation
{
   var _questionsLoading = 0;
   var _active = false;
   function Conversation(container)
   {
      this._container = container;
      this._conversation = new Array();
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this._conversation.length; _loc2_++)
      {
         _loc3_ = <entity.character.dialog.Exchange>(this._conversation[_loc2_]).question;
         this._eventManager.removeAll(_loc3_, "question" + _loc3_.index);
         _loc3_.destroy();
      }
      this._eventManager.destroy();
      this._conversation = null;
      this._container = null;
   }
   function add(question, questionID, answerID)
   {
      var _loc3_ = new entity.character.dialog.Exchange(question, questionID, answerID);
      question.index = this._questionsLoading;
      this._eventManager.add(question, "question" + question.index, "Loaded", Delegate.create(this, this.questionReady));
      this._eventManager.add(question, "question" + question.index, "Selected", Delegate.create(this, this.questionSelected));
      this._conversation.push(_loc3_);
      this._questionsLoading++;
   }
   function load()
   {
      this._questionsLoading = this._conversation.length;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this._conversation.length; _loc2_++)
      {
         _loc3_ = this._conversation[_loc2_];
         _loc3_.__get__question().load();
      }
   }
   function show()
   {
      var _loc2_ = undefined;
      var _loc4_ = 0;
      var _loc5_ = 0;
      for(var _loc3_ = 0; _loc3_ < this._conversation.length; _loc3_++)
      {
         _loc2_ = this._conversation[_loc3_];
         _loc2_.__get__question().index = _loc3_;
         if(_loc4_ == 0)
         {
            _loc4_ = _loc2_.__get__question().y;
         }
         else
         {
            _loc2_.__get__question().__set__y(_loc4_);
         }
         _loc2_.__get__question().setup();
         _loc4_ += _loc2_.__get__question().__get__clip()._height;
         _loc5_ += _loc2_.__get__question().__get__clip()._height;
      }
      for(_loc3_ = 0; _loc3_ < this._conversation.length; _loc3_++)
      {
         _loc2_ = this._conversation[_loc3_];
         _loc2_.__get__question().y -= _loc5_;
      }
   }
   function questionReady(event)
   {
      this._questionsLoading--;
      if(this._questionsLoading <= 0)
      {
         this.show();
         this._active = true;
      }
   }
   function questionSelected(event) /*: 9 5 */
   {
      if(this._active)
      {
         this._active = false;
         _loc2_ = this._conversation[event.index];
         this.dispatchEvent({type: "QuestionSelected", answerID: _loc2_.__get__answerID(), questionID: _loc2_.__get__questionID(), id: this.__get__id(), index: event.index});
         this.hideQuestions();
      }
   }
   function hideQuestions()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this._conversation.length; _loc2_++)
      {
         _loc3_ = this._conversation[_loc2_];
         _loc3_.__get__question().hide();
      }
   }
   function get id()
   {
      return this._id;
   }
   function set id(id)
   {
      this._id = id;
   }
}
