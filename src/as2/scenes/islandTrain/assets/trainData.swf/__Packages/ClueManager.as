class ClueManager extends ClueObject
{
   static var USER_FIELD = "trainData";
   static var ACTIVE_FIELD = "activeClues";
   static var FOUND_FIELD = "foundClues";
   static var CLUE_FILE = "scenes/islandTrain/assets/clues.xml";
   function ClueManager(client)
   {
      super();
      ClueObject.Char = _root.camera.scene.char;
      ClueObject.CurScene = _root.camera.scene;
      ClueObject.Manager = this;
      this.listeners = [];
      this.user = client;
   }
   function loadClues()
   {
      this.clueXML = new MyXML(this, this.xmlReady);
      this.clueXML.load(ClueManager.CLUE_FILE);
   }
   function xmlReady(success)
   {
      if(success == false)
      {
         _root.trc("could not load xml file");
         return;
      }
      this.clues = [];
      this.activeClues = [];
      var _loc3_ = new ClueParser(this.clues);
      _loc3_.doParse(this.clueXML.firstChild);
      this.loadClueStates();
      this.user.cluesLoaded();
   }
   function loadClueStates()
   {
      var _loc2_ = ClueObject.Char.avatar.FunBrain_so.data;
      if(!_loc2_.userData)
      {
         _loc2_.userData = {};
      }
      this.soClueData = _loc2_.userData[ClueManager.USER_FIELD];
      if(!this.soClueData)
      {
         this.soClueData = {};
         this.soClueData[ClueManager.FOUND_FIELD] = [];
         this.soClueData[ClueManager.ACTIVE_FIELD] = [];
         _loc2_.userData[ClueManager.USER_FIELD] = this.soClueData;
      }
      else
      {
         this.setActiveIDs(this.soClueData[ClueManager.ACTIVE_FIELD]);
         this.setFoundIDs(this.soClueData[ClueManager.FOUND_FIELD]);
      }
   }
   function saveClueStates()
   {
      ClueObject.Char.avatar.setUserField(ClueManager.USER_FIELD, this.soClueData);
   }
   function addClueListener(obj)
   {
      for(var _loc2_ = this.listeners.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.listeners[_loc2_] == obj)
         {
            return;
         }
      }
      this.listeners.push(obj);
   }
   function removeClueListener(obj)
   {
      var _loc3_ = this.listeners.length - 1;
      for(var _loc2_ = _loc3_; _loc2_ >= 0; _loc2_--)
      {
         if(this.listeners[_loc2_] != obj)
         {
         }
         else
         {
            this.listeners[_loc2_] = this.listeners[_loc3_];
            this.listeners.length = _loc3_;
            return;
         }
      }
   }
   function getActiveClues()
   {
      return this.activeClues;
   }
   function setFoundIDs(ids)
   {
      var _loc3_ = undefined;
      var _loc4_ = ids.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = ids[_loc2_];
         this.clues[_loc3_].setState(Clue.CLUE_FOUND);
      }
   }
   function setActiveIDs(ids)
   {
      var _loc4_ = undefined;
      var _loc5_ = this.activeClues.length = ids.length;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc4_ = ids[_loc2_];
         _loc3_ = this.clues[_loc4_];
         _loc3_.setState(Clue.CLUE_ACTIVE);
         this.activeClues[_loc2_] = _loc3_;
      }
   }
   function addClue(id)
   {
      if(typeof id == "string")
      {
         _loc5_ = parseInt(id.toString(), 10);
         if(_loc5_ == NaN)
         {
            id = this.getClueId(id.toString());
         }
      }
      var _loc3_ = this.clues[id];
      if(_loc3_ == null || _loc3_.isFound())
      {
         return;
      }
      id = _loc3_.getID();
      this.activeClues.push(_loc3_);
      this.soClueData[ClueManager.ACTIVE_FIELD].push(id);
      this.soClueData[ClueManager.FOUND_FIELD].push(id);
      _loc3_.setState(Clue.CLUE_FOUND | Clue.CLUE_ACTIVE);
      this.saveClueStates();
      for(var _loc2_ = this.listeners.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.listeners[_loc2_] != null)
         {
            this.listeners[_loc2_].onAddClue(_loc3_);
         }
         else
         {
            this.listeners[_loc2_] = this.listeners[this.listeners.length - 1];
            this.listeners.length -= 1;
         }
      }
   }
   function removeClue(id)
   {
      if(typeof id == "string")
      {
         id = this.getClueId(id.toString());
      }
      var _loc3_ = this.clues[id];
      if(_loc3_.isActive() == false)
      {
         return;
      }
      _loc3_.clearState(Clue.CLUE_ACTIVE);
      var _loc4_ = this.activeClues.length - 1;
      for(var _loc2_ = _loc4_; _loc2_ >= 0; _loc2_--)
      {
         if(this.activeClues[_loc2_] == _loc3_)
         {
            this.activeClues.splice(_loc2_, 1);
            this.soClueData[ClueManager.ACTIVE_FIELD].splice(_loc2_, 1);
            break;
         }
      }
      this.saveClueStates();
      for(_loc2_ = this.listeners.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.listeners[_loc2_] != null)
         {
            this.listeners[_loc2_].onRemoveClue(_loc3_);
         }
         else
         {
            this.listeners[_loc2_] = this.listeners[this.listeners.length - 1];
            this.listeners.length -= 1;
         }
      }
   }
   function getClueId(str)
   {
      for(var _loc2_ = this.clues.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.clues[_loc2_].getName() == str)
         {
            return _loc2_;
         }
      }
      return -1;
   }
   function getClueByName(str)
   {
      for(var _loc2_ = this.clues.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.clues[_loc2_].getName() == str)
         {
            return this.clues[_loc2_];
         }
      }
      return null;
   }
   function clueActive(s)
   {
      for(var _loc2_ = this.activeClues.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.activeClues[_loc2_].getName() == s)
         {
            return true;
         }
      }
      return false;
   }
   function clueFound(s)
   {
      for(var _loc2_ = this.clues.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.clues[_loc2_].getName() == s)
         {
            return this.clues[_loc2_].isFound();
         }
      }
      return false;
   }
   function getClue(id)
   {
      return this.clues[id];
   }
}
