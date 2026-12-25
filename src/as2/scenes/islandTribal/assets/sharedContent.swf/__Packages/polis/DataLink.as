class polis.DataLink
{
   static var TRIBAL_SO = "Tribal";
   static var CHAR_TRIBE = "Tribe";
   static var RANK_DATA = "TribalRanks";
   static var NPC_DATA = "TribalLooks";
   function DataLink(char_mc, user) /*: 4 3 2 */
   {
      this.owner = user;
      this.char = char_mc;
      this.charSO = this.char.avatar.FunBrain_so;
   }
   function doLoad()
   {
      if(this.charSO.data.userData == null)
      {
         this.charSO.data.userData = {};
      }
      this.tribalSO = this.charSO.data.userData;
      if(this.tribalSO[polis.DataLink.NPC_DATA] != null)
      {
         this.owner.initFromSO(this.tribalSO);
      }
      else
      {
         this.owner.newGame(this.tribalSO[polis.DataLink.CHAR_TRIBE]);
      }
   }
   function getSO()
   {
      return this.tribalSO;
   }
   function loadGame()
   {
      var _loc3_ = new LoadVars();
      _loc3_.login = this.charSO.data.login;
      _loc3_.pass_hash = this.charSO.data.password;
      _loc3_.dbid = this.charSO.data.dbid;
      _loc3_.island_names = ["Tribal"];
      var _loc4_ = new LoadVars();
      _loc4_.onLoad = mx.utils.Delegate.create(this, this.tribesLoaded);
      this.rec_lv = _loc4_;
      _loc3_.sendAndLoad(_root.getPrefix() + "get_island_info.php", _loc4_, "POST");
   }
   function gameLoaded(success)
   {
      if(success == false || this.rec_lv.answer != "ok")
      {
         this.doError(success);
         return;
      }
      var _loc3_ = new polis.JSON().parse();
   }
   function tribesLoaded(success)
   {
      if(success == false)
      {
         this.doError(success);
         return;
      }
      for(var _loc2_ in this.rec_lv)
      {
      }
   }
   function saveTribe(pTribe)
   {
      this.tribalSO[polis.DataLink.CHAR_TRIBE] = pTribe.getId();
      this.charSO.flush();
      this.char.avatar.setUserField(polis.DataLink.CHAR_TRIBE, this.tribalSO[polis.DataLink.CHAR_TRIBE]);
   }
   function saveNpc(opponent, ind)
   {
      this.tribalSO[polis.DataLink.NPC_DATA][ind] = opponent.encode();
      this.charSO.flush();
      this.char.avatar.setUserField(polis.DataLink.NPC_DATA, this.tribalSO[polis.DataLink.NPC_DATA]);
   }
   function saveGame(player, opponents)
   {
      var _loc4_ = new Array(opponents.length);
      for(var _loc2_ = opponents.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc4_[_loc2_] = opponents[_loc2_].encode();
      }
      this.tribalSO[polis.DataLink.NPC_DATA] = _loc4_;
      this.charSO.flush();
      this.char.avatar.setUserField(polis.DataLink.NPC_DATA, _loc4_);
      this.saveRanks(player, opponents);
   }
   function gameSaved(success)
   {
      if(success == false)
      {
         this.doError(success);
         return;
      }
   }
   function saveRanks(player, opponents)
   {
      var _loc4_ = new Array(opponents.length + 1);
      for(var _loc2_ = 0; _loc2_ < opponents.length; _loc2_++)
      {
         _loc4_[_loc2_] = opponents[_loc2_].getRanks();
      }
      _loc4_[_loc2_] = player.getRanks();
      this.tribalSO[polis.DataLink.RANK_DATA] = _loc4_;
      this.char.avatar.setUserField(polis.DataLink.RANK_DATA, _loc4_);
   }
   function ranksSaved(success)
   {
      if(success == false)
      {
         this.doError(success);
         return;
      }
   }
   function doError(success)
   {
      var _loc5_ = "__success_" + success;
      if(success)
      {
         _loc5_ += "__answer_" + this.rec_lv.answer;
      }
      var _loc4_ = {};
      _loc4_.reloadScope = this;
      _loc4_.resetScope = this.owner;
      _loc4_.resetFunction = this.loadFunc;
      _loc4_.extraErrorParams = _loc5_;
      _loc4_.errorText1String = "We temporarily couldn't access your \nPoptropolis Data. Please click the Try Again\nbutton below to try reloading.";
      _loc4_.errorText2String = "If you'd like to to reset\nyour Poptropolis Island Data and \nstart from the beginning, \nclick the reset button below.  \n*This cannot be undone.";
      _global.errorPopupParams = _loc4_;
      _root.popup("errorPopup.swf", true, true, true);
      _root.trc("Poptropolis database error.");
      _root.nextFrame();
   }
}
