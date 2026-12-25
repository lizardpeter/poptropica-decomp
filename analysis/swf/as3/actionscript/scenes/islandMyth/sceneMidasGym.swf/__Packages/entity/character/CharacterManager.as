class entity.character.CharacterManager extends entity.EntityManager
{
   var _dialogManager;
   var _player;
   var dispatchEvent;
   var remove;
   var _charactersLoaded = 0;
   var _maxDepth = 0;
   function CharacterManager(container, base)
   {
      super(container,base);
      this._dialogManager = new entity.character.dialog.DialogManager(container);
      super.eventManager.add(this._dialogManager,"dialogManager","Start",Delegate.create(this,this.dialogStart));
      super.eventManager.add(this._dialogManager,"dialogManager","Complete",Delegate.create(this,this.dialogComplete));
      super.eventManager.add(this._dialogManager,"dialogManager","ConversationComplete",Delegate.create(this,this.conversationComplete));
      trace("CharacterManager :: started.");
   }
   function destroy()
   {
      this._player = null;
      super.destroy();
   }
   function say(character, text, altX, altY)
   {
      var _loc2_ = false;
      var _loc5_ = altX;
      var _loc4_ = altY;
      if(character.clip._xscale < 0)
      {
         _loc2_ = true;
      }
      if(altX == undefined)
      {
         _loc5_ = Number(character.x);
      }
      if(altY == undefined)
      {
         _loc4_ = character.y - 110;
      }
      return this._dialogManager.say(_loc5_,_loc4_,text,_loc2_,character.id);
   }
   function clearDialogs()
   {
      this._dialogManager.clearConversation();
   }
   function conversation(character, target, questions, answers, altX, altY, altTargetX, altTargetY)
   {
      var _loc2_ = false;
      var _loc5_ = false;
      var _loc8_ = altX;
      var _loc6_ = altY;
      var _loc9_ = altTargetX;
      var _loc7_ = altTargetY;
      if(character.clip._xscale < 0)
      {
         _loc2_ = true;
      }
      if(target.clip._xscale < 0)
      {
         _loc5_ = true;
      }
      if(altX == undefined)
      {
         _loc8_ = Number(character.x);
      }
      if(altY == undefined)
      {
         _loc6_ = character.y - 110;
      }
      if(altTargetX == undefined)
      {
         _loc9_ = Number(target.x);
      }
      if(altTargetY == undefined)
      {
         _loc7_ = target.y - 110;
      }
      var _loc10_ = this._dialogManager.conversation(_loc8_,_loc6_,_loc9_,_loc7_,questions,answers,_loc2_,_loc5_,character.id,target.id);
      return Number(_loc10_.id);
   }
   function create(x, y, isPlayer, look, range)
   {
      var _loc6_ = super.container.getNextHighestDepth();
      var _loc4_ = "character" + _loc6_;
      if(isPlayer)
      {
         _loc4_ = "char";
      }
      var _loc3_ = super.container.createEmptyMovieClip(_loc4_,_loc6_);
      var _loc5_;
      _loc3_._x = x;
      _loc3_._y = y;
      if(isPlayer)
      {
         _loc5_ = this.addPlayer(_loc3_);
      }
      else
      {
         _loc5_ = this.addNpc(_loc3_,look,range);
      }
      return _loc5_;
   }
   function addPlayer(clip)
   {
      this._player = new entity.character.Player(clip);
      this.add(this._player);
      trace("CharacterManager :: add player.");
      return this._player;
   }
   function addNpc(clip, look, range)
   {
      var _loc2_ = new entity.character.Npc(clip);
      if(!utils.Utils.isNull(look))
      {
         _loc2_.look = look;
      }
      if(range != undefined)
      {
         _loc2_.moveRange = range;
      }
      this.add(_loc2_);
      return _loc2_;
   }
   function add(character)
   {
      if(character.clip.getDepth() > this._maxDepth)
      {
         this._maxDepth = character.clip.getDepth();
      }
      super.add(character);
      super.eventManager.add(character,character.id,"Loaded",Delegate.create(this,this.characterLoaded));
   }
   function load()
   {
      this._charactersLoaded = 0;
      var _loc4_ = super.entities.getAllElements();
      var _loc3_;
      for(var _loc5_ in _loc4_)
      {
         _loc3_ = _loc4_[_loc5_];
         if(!_loc3_.loaded)
         {
            _loc3_.load(_loc3_.clip.isCreature);
         }
         else
         {
            this._charactersLoaded = this._charactersLoaded + 1;
         }
      }
      trace("CharacterManager :: load characters : total " + this._charactersLoaded);
   }
   function getCharacterByClip(clip)
   {
      var _loc2_ = super.entities.getElementsWithPropertyValue(0,"clip",clip);
      return _loc2_[0];
   }
   function getCharacters()
   {
      return super.entities.getAllElements();
   }
   function getCharacter(id)
   {
      return super.entities.getElementByID(id);
   }
   function characterLoaded(event)
   {
      var _loc3_ = super.entities.getElementByID(event.id,0);
      super.eventManager.remove(_loc3_,_loc3_.id,"Loaded");
      this._charactersLoaded = this._charactersLoaded + 1;
      trace("CharacterManager :: characters loaded :" + this._charactersLoaded + "/" + super.entities.getTotalGroupElements(0));
      if(this._charactersLoaded == super.entities.getTotalGroupElements(0))
      {
         this.dispatchEvent({type:"Loaded"});
      }
   }
   function removeCharacterById(id)
   {
      this.remove(super.entities.getElementByID(id,0));
   }
   function dialogStart(event)
   {
      var _loc3_ = super.entities.getElementByID(event.speakerID);
      _loc3_.talk(true);
      this.dispatchEvent({type:"DialogStart",id:event.id,speakerID:event.speakerID});
   }
   function dialogComplete(event)
   {
      var _loc3_ = super.entities.getElementByID(event.speakerID);
      _loc3_.talk(false);
      this.dispatchEvent({type:"DialogComplete",id:event.id,speakerID:event.speakerID});
   }
   function conversationComplete(event)
   {
      this.dispatchEvent({type:"ConversationComplete",id:event.id,speakerID:event.speakerID,answerID:event.answerID,index:event.index});
   }
   function get maxDepth()
   {
      return this._maxDepth;
   }
}
