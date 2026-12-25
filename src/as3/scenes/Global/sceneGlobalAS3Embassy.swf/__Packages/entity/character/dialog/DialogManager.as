class entity.character.dialog.DialogManager
{
   function DialogManager(container)
   {
      this._container = container;
      this._frameTimer = new FrameTimer(container);
      this._dialogs = new GroupManager();
      this._conversations = new GroupManager();
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function say(x, y, text, flipped, id, scale) /*: 9 8 7 4 3 5 6 */
   {
      var _loc2_ = this.add(x, y, text, flipped, id, scale);
      _loc2_.load();
      return Number(_loc2_.__get__id());
   }
   function conversation(x, y, targetX, targetY, questions, answers, flipped, targetFlipped, id, targetID, scale) /*: 18 11 10 17 16 3 12 9 15 13 14 4 */
   {
      this.clearConversation();
      var _loc8_ = new entity.character.dialog.Conversation(this._container);
      for(var _loc2_ = 0; _loc2_ < questions.length; _loc2_++)
      {
         _loc5_ = new entity.character.dialog.Question(this._container, utils.Utils.addLineBreaks(questions[_loc2_]), x, y, flipped, scale);
         _loc7_ = this.add(x, y, questions[_loc2_], flipped, id, scale);
         _loc6_ = this.add(targetX, targetY, answers[_loc2_], targetFlipped, targetID, scale);
         _loc8_.add(_loc5_, _loc7_.__get__id(), _loc6_.__get__id());
      }
      _loc8_.__set__id(this._conversations.addElement(_loc8_));
      this._eventManager.add(_loc8_, "conversation" + _loc8_.__get__id(), "QuestionSelected", Delegate.create(this, this.questionSelected));
      _loc8_.load();
      return _loc8_;
   }
   function clearConversation()
   {
      var _loc2_ = this._conversations.getAllElements();
      for(var _loc3_ in _loc2_)
      {
         this._eventManager.removeAll(_loc2_[_loc3_], "conversation" + _loc2_[_loc3_].id);
         <entity.character.dialog.Conversation>(_loc2_[_loc3_]).destroy();
      }
      this._conversations.deleteAllElements();
   }
   function questionSelected(event)
   {
      var _loc2_ = this._dialogs.getElementByID(event.questionID);
      this._eventManager.add(_loc2_, "dialog" + _loc2_.__get__id(), "Hidden", Delegate.create(this, this.questionComplete, event.index, event.answerID, event.id));
      _loc2_.load();
   }
   function questionComplete(event, index, answerID, conversationID)
   {
      var _loc2_ = this._dialogs.getElementByID(answerID);
      trace("question complete : dialog response : " + _loc2_ + " : answerID : " + answerID + " dialog.id : " + _loc2_.__get__id());
      this._eventManager.add(_loc2_, "dialog" + _loc2_.__get__id(), "Hidden", Delegate.create(this, this.answerComplete, index, answerID, conversationID));
      _loc2_.load();
   }
   function answerComplete(event, index, answerID, conversationID) /*: 9 0 5 6 8 */
   {
      var _loc2_ = this._dialogs.getElementByID(answerID);
      this.dispatchEvent({type: "ConversationComplete", answerID: answerID, speakerID: _loc2_.__get__speakerID(), id: conversationID, index: index});
   }
   function add(x, y, text, flipped, speakerID, scale) /*: 9 8 7 6 5 3 4 */
   {
      var _loc2_ = new entity.character.dialog.Dialog(this._container, utils.Utils.addLineBreaks(text), x, y);
      _loc2_.__set__id(this._dialogs.addElement(_loc2_));
      _loc2_.__set__flipped(flipped);
      if(scale != undefined)
      {
         _loc2_.__set__scale(scale);
      }
      if(speakerID != undefined)
      {
         _loc2_.__set__speakerID(speakerID);
      }
      this._eventManager.add(_loc2_, "dialog" + _loc2_.__get__id(), "Loaded", Delegate.create(this, this.dialogReady));
      this._eventManager.add(_loc2_, "dialog" + _loc2_.__get__id(), "Hidden", Delegate.create(this, this.dialogHidden));
      return _loc2_;
   }
   function dialogReady(event) /*: 7 3 */
   {
      var _loc2_ = this._dialogs.getElementByID(event.id);
      this.dispatchEvent({type: "Start", speakerID: _loc2_.__get__speakerID(), id: event.id});
      this._frameTimer.setTimer((_loc2_.__get__text().length * 1.5 + 40) / 31, Delegate.create(this, this.dialogComplete, event.id));
   }
   function dialogComplete(id) /*: 6 4 */
   {
      var _loc2_ = this._dialogs.getElementByID(id);
      _loc2_.hide();
      this.dispatchEvent({type: "Complete", speakerID: _loc2_.__get__speakerID(), id: id});
   }
   function dialogHidden(event)
   {
      var _loc2_ = this._dialogs.getElementByID(event.id);
      this._eventManager.removeAll(_loc2_, "dialog" + _loc2_.__get__id());
      this._dialogs.removeElement(event.id);
   }
}
