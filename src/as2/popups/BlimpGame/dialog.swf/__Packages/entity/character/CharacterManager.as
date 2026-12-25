class entity.character.CharacterManager
{
   var _charactersLoaded = 0;
   var _maxDepth = 0;
   function CharacterManager(container, base) /*: 4 3 2 */
   {
      this._container = container;
      this._base = base;
      this._characters = new GroupManager();
      this._eventManager = new EventManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this._eventManager.destroy();
      this._eventManager = null;
      this._player = null;
      this._characters = null;
      this._base = null;
      this._characters.applyToAll("destroy");
      this._characters.deleteAllElements();
      this._characters = null;
   }
   function create(x, y, isPlayer, look, range) /*: 11 10 8 6 7 9 */
   {
      var _loc5_ = this._container.getNextHighestDepth();
      var _loc3_ = "character" + _loc5_;
      if(isPlayer)
      {
         _loc3_ = "char";
      }
      var _loc2_ = this._container.createEmptyMovieClip(_loc3_, _loc5_);
      var _loc4_ = undefined;
      _loc2_._x = x;
      _loc2_._y = y;
      if(isPlayer)
      {
         _loc4_ = this.addPlayer(_loc2_);
      }
      else
      {
         _loc4_ = this.addNpc(_loc2_, look, range);
      }
      return _loc4_;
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
      _loc2_.__set__look(new entity.character.Look(look));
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
      character.__set__id(this._characters.addElement(character));
      this._eventManager.add(character, character.__get__clip(), "Loaded", Delegate.create(this, this.characterLoaded));
   }
   function remove(character)
   {
      this._eventManager.removeAll(character, character.__get__clip());
      character.destroy();
      this._characters.removeElement(character.__get__id());
   }
   function removeAll()
   {
      var _loc3_ = this._characters.getAllElements();
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         this.remove(_loc3_[_loc2_]);
      }
      this._characters.deleteAllElements();
   }
   function load()
   {
      this._charactersLoaded = 0;
      this._characters.applyToAll("load");
   }
   function characterLoaded(event) /*: 5 4 */
   {
      var _loc2_ = this._characters.getElementByID(event.id, 0);
      this._eventManager.remove(_loc2_, _loc2_.__get__clip(), "Loaded");
      this._charactersLoaded++;
      if(this._charactersLoaded == this._characters.getTotalGroupElements(0))
      {
         this.dispatchEvent({type: "Loaded"});
      }
   }
   function removeCharacterById(id)
   {
      this.remove(this._characters.getElementByID(id, 0));
   }
   function get maxDepth()
   {
      return this._maxDepth;
   }
}
