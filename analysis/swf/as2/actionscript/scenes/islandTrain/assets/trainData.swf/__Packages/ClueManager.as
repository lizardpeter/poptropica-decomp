class ClueManager extends ClueObject
{
   var activeClues;
   var clueXML;
   var clues;
   var listeners;
   var soClueData;
   var user;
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
      this.clueXML = new MyXML(this,this.xmlReady);
      this.clueXML.load(CLUE_FILE);
   }
   function xmlReady(success)
   {
      if(success == false)
      {
         _root.trc("could not load xml file");
         return undefined;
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
      this.soClueData = _loc2_.userData[USER_FIELD];
      if(!this.soClueData)
      {
         this.soClueData = {};
         this.soClueData[FOUND_FIELD] = [];
         this.soClueData[ACTIVE_FIELD] = [];
         _loc2_.userData[USER_FIELD] = this.soClueData;
      }
      else
      {
         this.setActiveIDs(this.soClueData[ACTIVE_FIELD]);
         this.setFoundIDs(this.soClueData[FOUND_FIELD]);
      }
   }
   function saveClueStates()
   {
      ClueObject.Char.avatar.setUserField(USER_FIELD,this.soClueData);
   }
   function addClueListener(obj)
   {
      var _loc2_ = this.listeners.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.listeners[_loc2_] == obj)
         {
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
      this.listeners.push(obj);
   }
   function removeClueListener(obj)
   {
      var _loc3_ = this.listeners.length - 1;
      var _loc2_ = _loc3_;
      while(_loc2_ >= 0)
      {
         if(this.listeners[_loc2_] == obj)
         {
            this.listeners[_loc2_] = this.listeners[_loc3_];
            this.listeners.length = _loc3_;
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function getActiveClues()
   {
      return this.activeClues;
   }
   function setFoundIDs(ids)
   {
      var _loc3_;
      var _loc4_ = ids.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = ids[_loc2_];
         this.clues[_loc3_].setState(Clue.CLUE_FOUND);
         _loc2_ = _loc2_ + 1;
      }
   }
   function setActiveIDs(ids)
   {
      var _loc4_;
      var _loc0_;
      var _loc5_ = this.activeClues.length = ids.length;
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         _loc4_ = ids[_loc2_];
         _loc3_ = this.clues[_loc4_];
         _loc3_.setState(Clue.CLUE_ACTIVE);
         this.activeClues[_loc2_] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
   }
   function addClue(id)
   {
      var _loc5_;
      if(typeof id == "string")
      {
         _loc5_ = parseInt(id.toString(),10);
         if(_loc5_ == NaN)
         {
            id = this.getClueId(id.toString());
         }
      }
      var _loc3_ = this.clues[id];
      if(_loc3_ == null || _loc3_.isFound())
      {
         return undefined;
      }
      id = _loc3_.getID();
      this.activeClues.push(_loc3_);
      this.soClueData[ACTIVE_FIELD].push(id);
      this.soClueData[FOUND_FIELD].push(id);
      _loc3_.setState(Clue.CLUE_FOUND | Clue.CLUE_ACTIVE);
      this.saveClueStates();
      var _loc2_ = this.listeners.length - 1;
      while(_loc2_ >= 0)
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
         _loc2_ = _loc2_ - 1;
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
         return undefined;
      }
      _loc3_.clearState(Clue.CLUE_ACTIVE);
      var _loc4_ = this.activeClues.length - 1;
      var _loc2_ = _loc4_;
      while(_loc2_ >= 0)
      {
         if(this.activeClues[_loc2_] == _loc3_)
         {
            this.activeClues.splice(_loc2_,1);
            this.soClueData[ACTIVE_FIELD].splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      this.saveClueStates();
      _loc2_ = this.listeners.length - 1;
      while(_loc2_ >= 0)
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
         _loc2_ = _loc2_ - 1;
      }
   }
   function getClueId(str)
   {
      var _loc2_ = this.clues.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.clues[_loc2_].getName() == str)
         {
            return _loc2_;
         }
         _loc2_ = _loc2_ - 1;
      }
      return -1;
   }
   function getClueByName(str)
   {
      var _loc2_ = this.clues.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.clues[_loc2_].getName() == str)
         {
            return this.clues[_loc2_];
         }
         _loc2_ = _loc2_ - 1;
      }
      return null;
   }
   function clueActive(s)
   {
      var _loc2_ = this.activeClues.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.activeClues[_loc2_].getName() == s)
         {
            return true;
         }
         _loc2_ = _loc2_ - 1;
      }
      return false;
   }
   function clueFound(s)
   {
      var _loc2_ = this.clues.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.clues[_loc2_].getName() == s)
         {
            return this.clues[_loc2_].isFound();
         }
         _loc2_ = _loc2_ - 1;
      }
      return false;
   }
   function getClue(id)
   {
      return this.clues[id];
   }
}
