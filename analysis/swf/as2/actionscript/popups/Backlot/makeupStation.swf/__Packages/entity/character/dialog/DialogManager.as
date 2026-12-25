class entity.character.dialog.DialogManager
{
   var _container;
   var _conversations;
   var _dialogs;
   var _eventManager;
   var _frameTimer;
   var dispatchEvent;
   function DialogManager(container)
   {
      this._container = container;
      this._frameTimer = new FrameTimer(container);
      this._dialogs = new GroupManager();
      this._conversations = new GroupManager();
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function say(x, y, text, flipped, id, scale)
   {
      var _loc2_ = this.add(x,y,text,flipped,id,scale);
      _loc2_.load();
      return Number(_loc2_.id);
   }
   function conversation(x, y, targetX, targetY, questions, answers, flipped, targetFlipped, id, targetID, scale)
   {
      this.clearConversation();
      var _loc8_ = new entity.character.dialog.Conversation(this._container);
      var _loc2_ = 0;
      var _loc5_;
      var _loc7_;
      var _loc6_;
      while(_loc2_ < questions.length)
      {
         _loc5_ = new entity.character.dialog.Question(this._container,utils.Utils.addLineBreaks(questions[_loc2_]),x,y,flipped,scale);
         _loc7_ = this.add(x,y,questions[_loc2_],flipped,id,scale);
         _loc6_ = this.add(targetX,targetY,answers[_loc2_],targetFlipped,targetID,scale);
         _loc8_.add(_loc5_,_loc7_.id,_loc6_.id);
         _loc2_ = _loc2_ + 1;
      }
      _loc8_.id = this._conversations.addElement(_loc8_);
      this._eventManager.add(_loc8_,"conversation" + _loc8_.id,"QuestionSelected",Delegate.create(this,this.questionSelected));
      _loc8_.load();
      return _loc8_;
   }
   function clearConversation()
   {
      var _loc2_ = this._conversations.getAllElements();
      for(var _loc3_ in _loc2_)
      {
         this._eventManager.removeAll(_loc2_[_loc3_],"conversation" + _loc2_[_loc3_].id);
         entity.character.dialog.Conversation(_loc2_[_loc3_]).destroy();
      }
      this._conversations.deleteAllElements();
   }
   function questionSelected(event)
   {
      var _loc2_ = this._dialogs.getElementByID(event.questionID);
      this._eventManager.add(_loc2_,"dialog" + _loc2_.id,"Hidden",Delegate.create(this,this.questionComplete,event.index,event.answerID,event.id));
      _loc2_.load();
   }
   function questionComplete(event, index, answerID, conversationID)
   {
      var _loc2_ = this._dialogs.getElementByID(answerID);
      trace("question complete : dialog response : " + _loc2_ + " : answerID : " + answerID + " dialog.id : " + _loc2_.id);
      this._eventManager.add(_loc2_,"dialog" + _loc2_.id,"Hidden",Delegate.create(this,this.answerComplete,index,answerID,conversationID));
      _loc2_.load();
   }
   function answerComplete(event, index, answerID, conversationID)
   {
      var _loc2_ = this._dialogs.getElementByID(answerID);
      this.dispatchEvent({type:"ConversationComplete",answerID:answerID,speakerID:_loc2_.speakerID,id:conversationID,index:index});
   }
   function add(x, y, text, flipped, speakerID, scale)
   {
      var _loc2_ = new entity.character.dialog.Dialog(this._container,utils.Utils.addLineBreaks(text),x,y);
      _loc2_.id = this._dialogs.addElement(_loc2_);
      _loc2_.flipped = flipped;
      if(scale != undefined)
      {
         _loc2_.scale = scale;
      }
      if(speakerID != undefined)
      {
         _loc2_.speakerID = speakerID;
      }
      this._eventManager.add(_loc2_,"dialog" + _loc2_.id,"Loaded",Delegate.create(this,this.dialogReady));
      this._eventManager.add(_loc2_,"dialog" + _loc2_.id,"Hidden",Delegate.create(this,this.dialogHidden));
      return _loc2_;
   }
   function dialogReady(event)
   {
      var _loc2_ = this._dialogs.getElementByID(event.id);
      this.dispatchEvent({type:"Start",speakerID:_loc2_.speakerID,id:event.id});
      this._frameTimer.setTimer((_loc2_.text.length * 1.5 + 40) / 31,Delegate.create(this,this.dialogComplete,event.id));
   }
   function dialogComplete(id)
   {
      var _loc2_ = this._dialogs.getElementByID(id);
      _loc2_.hide();
      this.dispatchEvent({type:"Complete",speakerID:_loc2_.speakerID,id:id});
   }
   function dialogHidden(event)
   {
      var _loc2_ = this._dialogs.getElementByID(event.id);
      this._eventManager.removeAll(_loc2_,"dialog" + _loc2_.id);
      this._dialogs.removeElement(event.id);
   }
}
