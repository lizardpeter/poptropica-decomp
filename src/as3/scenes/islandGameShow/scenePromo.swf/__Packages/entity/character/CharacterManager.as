class entity.character.CharacterManager extends entity.EntityManager
{
   var _charactersLoaded = 0;
   var _maxDepth = 0;
   function CharacterManager(container, base)
   {
      super(container, base);
      this._dialogManager = new entity.character.dialog.DialogManager(container);
      super.__get__eventManager().add(this._dialogManager, "dialogManager", "Start", Delegate.create(this, this.dialogStart));
      super.__get__eventManager().add(this._dialogManager, "dialogManager", "Complete", Delegate.create(this, this.dialogComplete));
      super.__get__eventManager().add(this._dialogManager, "dialogManager", "ConversationComplete", Delegate.create(this, this.conversationComplete));
   }
   function destroy()
   {
      this._player = null;
      super.destroy();
   }
   function say(character, text, altX, altY) /*: 9 2 8 7 6 */
   {
      var _loc3_ = false;
      var _loc5_ = altX;
      var _loc4_ = altY;
      if(character.__get__clip()._xscale < 0)
      {
         _loc3_ = true;
      }
      if(altX == undefined)
      {
         _loc5_ = Number(character.__get__x());
      }
      if(altY == undefined)
      {
         _loc4_ = character.__get__y() - character.__get__clip().avatar._height;
      }
      return this._dialogManager.say(_loc5_, _loc4_, text, _loc3_, character.__get__id());
   }
   function conversation(character, target, questions, answers)
   {
      var _loc2_ = false;
      var _loc5_ = false;
      var _loc8_ = undefined;
      var _loc6_ = undefined;
      var _loc9_ = undefined;
      var _loc7_ = undefined;
      if(character.__get__clip()._xscale < 0)
      {
         _loc2_ = true;
      }
      if(target.__get__clip()._xscale < 0)
      {
         _loc5_ = true;
      }
      _loc8_ = Number(character.__get__x());
      _loc6_ = character.__get__y() - 165;
      _loc9_ = Number(target.__get__x());
      _loc7_ = target.__get__y() - 165;
      var _loc10_ = this._dialogManager.conversation(_loc8_, _loc6_, _loc9_, _loc7_, questions, answers, _loc2_, _loc5_, character.__get__id(), target.__get__id());
      return Number(_loc10_.__get__id());
   }
   function create(x, y, isPlayer, look, range) /*: 12 11 9 7 8 10 */
   {
      var _loc6_ = super.__get__container().getNextHighestDepth();
      var _loc4_ = "character" + _loc6_;
      if(isPlayer)
      {
         _loc4_ = "char";
      }
      var _loc3_ = super.__get__container().createEmptyMovieClip(_loc4_, _loc6_);
      var _loc5_ = undefined;
      _loc3_._x = x;
      _loc3_._y = y;
      if(isPlayer)
      {
         _loc5_ = this.addPlayer(_loc3_);
      }
      else
      {
         _loc5_ = this.addNpc(_loc3_, look, range);
      }
      return _loc5_;
   }
   function addPlayer(clip)
   {
      this._player = new entity.character.Player(clip);
      this.add(this._player);
      return this._player;
   }
   function addNpc(clip, look, range)
   {
      var _loc2_ = new entity.character.Npc(clip);
      if(!utils.Utils.isNull(look))
      {
         _loc2_.__set__look(look);
      }
      if(range != undefined)
      {
         _loc2_.__set__moveRange(range);
      }
      this.add(_loc2_);
      return _loc2_;
   }
   function add(character)
   {
      if(character.__get__clip().getDepth() > this._maxDepth)
      {
         this._maxDepth = character.__get__clip().getDepth();
      }
      super.add(character);
      super.__get__eventManager().add(character, character.__get__id(), "Loaded", Delegate.create(this, this.characterLoaded));
   }
   function load()
   {
      this._charactersLoaded = 0;
      super.__get__entities().applyToAll("load");
   }
   function getCharacters()
   {
      return super.__get__entities().getAllElements();
   }
   function getCharacter(id)
   {
      return super.__get__entities().getElementByID(id);
   }
   function characterLoaded(event) /*: 6 5 */
   {
      var _loc3_ = super.__get__entities().getElementByID(event.id, 0);
      super.__get__eventManager().remove(_loc3_, _loc3_.__get__id(), "Loaded");
      this._charactersLoaded++;
      if(this._charactersLoaded == super.__get__entities().getTotalGroupElements(0))
      {
         this.dispatchEvent({type: "Loaded"});
      }
   }
   function removeCharacterById(id)
   {
      this.remove(super.__get__entities().getElementByID(id, 0));
   }
   function dialogStart(event) /*: 8 4 */
   {
      var _loc3_ = super.__get__entities().getElementByID(event.speakerID);
      _loc3_.talk(true);
      this.dispatchEvent({type: "DialogStart", id: event.id, speakerID: event.speakerID});
   }
   function dialogComplete(event) /*: 8 4 */
   {
      var _loc3_ = super.__get__entities().getElementByID(event.speakerID);
      _loc3_.talk(false);
      this.dispatchEvent({type: "DialogComplete", id: event.id, speakerID: event.speakerID});
   }
   function conversationComplete(event) /*: 8 2 */
   {
      this.dispatchEvent({type: "ConversationComplete", id: event.id, speakerID: event.speakerID, answerID: event.answerID, index: event.index});
   }
   function get maxDepth()
   {
      return this._maxDepth;
   }
}
