class polis.Poptropolis
{
   static var NUM_OPPONENTS = 7;
   function Poptropolis()
   {
      polis.Poptropolis.Instance = this;
      polis.Matches.InitTypes();
      this.char = _root.camera.scene.char;
      this.ranker = new polis.Rankings();
      this.initTribes();
      if(_root.camera.scene.tribeChanged == null)
      {
         _root.camera.scene.tribeChanged = function()
         {
            this.sharedContent.poptropolis.tribeChanged();
         };
      }
      this.doLoad();
   }
   function doLoad()
   {
      this.dataLink = new polis.DataLink(this.char, this);
      this.dataLink.doLoad();
   }
   function tribeChanged()
   {
      this.player.tribe = this.getTribe(this.dataLink.getSO()[polis.DataLink.CHAR_TRIBE]);
      var _loc3_ = this.checkTribes();
      if(_loc3_ != -1)
      {
         this.dataLink.saveNpc(this.opponents[_loc3_], _loc3_);
      }
      var _loc2_ = this.char.avatar;
      var _loc4_ = false;
      if(_loc2_.shirtFrame.indexOf("pg_jersey_") != -1)
      {
         if(_loc2_.shirtFrame != this.player.tribe.jersey)
         {
            _loc2_.shirtFrame = this.player.tribe.jersey;
            _loc2_.loadPart("shirt", _loc2_.shirtFrame);
            _loc4_ = true;
         }
      }
      if(_loc2_.pantsFrame.indexOf("pg_jersey_") != -1)
      {
         if(_loc2_.pantsFrame != this.player.tribe.jersey)
         {
            _loc2_.pantsFrame = this.player.tribe.jersey;
            _loc2_.loadPart("pants", _loc2_.pantsFrame);
            _loc4_ = true;
         }
      }
      if(_loc4_ == true)
      {
         _loc2_.savePartsToSO();
      }
   }
   function newGame(tribeID)
   {
      _root.nextFrame();
      if(tribeID != null)
      {
         this.player = new polis.Player(_root.camera.scene.char, this.getTribe(tribeID));
      }
      else
      {
         this.player = new polis.Player(_root.camera.scene.char, null);
      }
      this.createOpponents();
      var _loc4_ = polis.Matches.MakeRankList();
      for(var _loc3_ = 0; _loc3_ < this.opponents.length; _loc3_++)
      {
         this.opponents[_loc3_].setRanks(_loc4_.slice());
      }
      this.player.setRanks(_loc4_);
   }
   function newPlayer(tribe)
   {
      this.player.setTribe(tribe);
      this.dataLink.saveTribe(tribe);
      this.checkTribes();
      this.dataLink.saveGame(this.player, this.opponents);
   }
   function initFromSO(soData)
   {
      this.player = new polis.Player(_root.camera.scene.char, this.getTribe(soData[polis.DataLink.CHAR_TRIBE]));
      this.initNpcs(soData[polis.DataLink.NPC_DATA]);
      this.initRanks(soData[polis.DataLink.RANK_DATA]);
      var _loc3_ = this.checkTribes();
      if(_loc3_ != -1)
      {
         this.dataLink.saveNpc(this.opponents[_loc3_], _loc3_);
      }
      _root.nextFrame();
   }
   function doReset()
   {
      this.createOpponents();
      var _loc3_ = polis.Matches.MakeRankList();
      for(var _loc2_ = 0; _loc2_ < this.opponents.length; _loc2_++)
      {
         this.opponents[_loc2_].setRanks(_loc3_.slice());
      }
      this.player.setRanks(_loc3_);
      this.dataLink.saveGame(this.player, this.opponents);
      this.char.loadScene("Coliseum");
   }
   function doSave()
   {
   }
   function onLoadDone()
   {
      _root.camera.scene.poptropolisLoaded();
   }
   function onSaveDone()
   {
      _root.camera.scene.poptropolisLoaded();
   }
   function showInstructions(matchStr)
   {
      this.curMatch = polis.Matches.ByName[matchStr];
      var _loc3_ = undefined;
      _root.navBar._visible = false;
      _root.camera.scene.sharedContent.hideExit();
      _root.createEmptyMovieClip("popupClip", _root.popupDepth);
      _root.popupClip.loadMovie("popups/Tribal/" + this.curMatch.instName + "Instructions" + ".swf");
   }
   function instructionsDone(practice)
   {
      _root.closePopup();
      _root.camera.scene.startMatch(practice);
      this.isPractice = practice;
      if(practice == true)
      {
         _root.camera.scene.sharedContent.showExit();
      }
   }
   function exitPractice()
   {
      this.char.loadScene(_root.desc, this.player.x0, this.player.y0);
   }
   function reportScore(matchType, pScore)
   {
      pScore = this.curMatch.roundScore(pScore);
      if(this.isPractice == true)
      {
         _root.camera.scene.sharedContent.hideExit();
         this.player.tempScore = pScore;
         _root.popup("Tribal/resultsScreen.swf");
         return;
      }
      this.char.avatar.completeEvent("tribal_" + this.curMatch.instName + "Completed");
      this.player.setScore(this.curMatch.id, pScore);
      this.ranker.assignScores(this.curMatch, this.opponents);
      this.ranker.assignRanks(this.curMatch, this.player, this.opponents);
      this.char.avatar.FunBrain_so.data.TribeLastMatch = this.curMatch.id;
      this.dataLink.saveRanks(this.player, this.opponents);
      _root.popup("Tribal/resultsScreen.swf");
   }
   function resultsDone()
   {
      if(this.isPractice == true)
      {
         this.char.loadScene(_root.desc, this.player.x0, this.player.y0);
      }
      else
      {
         this.char.loadScene("Coliseum");
      }
   }
   function checkTribes()
   {
      var _loc6_ = this.player.getTribe();
      var _loc7_ = undefined;
      var _loc3_ = undefined;
      for(var _loc5_ = this.opponents.length - 1; _loc5_ >= 0; _loc5_--)
      {
         if(this.opponents[_loc5_].getTribe() != _loc6_)
         {
         }
         else
         {
            for(_loc4_ = this.tribes.length - 1; _loc4_ >= 0; _loc4_--)
            {
               _loc3_ = this.tribes[_loc4_];
               for(_loc2_ = this.opponents.length - 1; _loc2_ >= 0; _loc2_--)
               {
                  if(_loc3_ == this.opponents[_loc2_].tribe)
                  {
                     _loc3_ = null;
                     break;
                  }
               }
               if(_loc3_ != null)
               {
                  this.opponents[_loc5_].setTribe(_loc3_);
                  return _loc5_;
               }
            }
         }
      }
      return -1;
   }
   function getPlayer()
   {
      return this.player;
   }
   function initNpcs(npcList)
   {
      var _loc5_ = npcList.length;
      this.opponents = new Array(_loc5_);
      var _loc4_ = undefined;
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc6_ = npcList[_loc2_];
         this.opponents[_loc2_] = _loc4_ = new polis.Opponent();
         _loc4_.decode(npcList[_loc2_]);
      }
   }
   function createOpponents()
   {
      this.opponents = new Array(polis.Poptropolis.NUM_OPPONENTS);
      var _loc7_ = this.player.getTribe();
      var _loc4_ = 0;
      var _loc6_ = undefined;
      var _loc2_ = polis.Opponent.SelectLooks(polis.Poptropolis.NUM_OPPONENTS);
      var _loc5_ = undefined;
      for(var _loc3_ = 0; _loc3_ < polis.Poptropolis.NUM_OPPONENTS; _loc3_++)
      {
         if(this.tribes[_loc4_] == _loc7_)
         {
            _loc4_++;
         }
         _loc5_ = Math.floor(Math.random() * _loc2_.length);
         _loc6_ = new polis.Opponent();
         _loc6_.createRandom(this.tribes[_loc4_++], _loc2_[_loc5_]);
         _loc2_[_loc5_] = _loc2_[_loc2_.length - 1];
         _loc2_.length--;
         this.opponents[_loc3_] = _loc6_;
      }
      this.ranker.assignSkills(this.opponents);
   }
   function getOpponents()
   {
      return this.opponents;
   }
   function applyLooks(npcList)
   {
      var _loc3_ = npcList.length;
      if(_loc3_ > this.opponents.length)
      {
         _loc3_ = this.opponents.length;
      }
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.opponents[_loc2_].applyLook(npcList[_loc2_], 0, 0);
      }
   }
   function getOpponent(o)
   {
      if(typeof o == "string")
      {
         for(_loc2_ = this.opponents.length - 1; _loc2_ >= 0; _loc2_--)
         {
            if(this.opponents[_loc2_].getName() == o)
            {
               return this.opponents[_loc2_];
            }
         }
      }
      else if(isNaN(o) == false)
      {
         return this.opponents[Number(o)];
      }
      return null;
   }
   function initRanks(rankList)
   {
      for(var _loc2_ = 0; _loc2_ < this.opponents.length; _loc2_++)
      {
         this.opponents[_loc2_].setRanks(rankList[_loc2_]);
      }
      this.player.setRanks(rankList[_loc2_]);
   }
   function getRankings(matchStr)
   {
      var _loc2_ = undefined;
      if(matchStr == null)
      {
         _loc2_ = this.curMatch;
      }
      else
      {
         _loc2_ = polis.Matches.ByName[matchStr.toLowerCase()];
      }
      return this.ranker.getRankings(_loc2_.id, this.player, this.opponents);
   }
   function getLeaders(npcOnly)
   {
      if(npcOnly == true)
      {
         return this.ranker.getLeaders(null, this.opponents);
      }
      return this.ranker.getLeaders(this.player, this.opponents);
   }
   function getScores()
   {
      return null;
   }
   function initTribes()
   {
      this.tribes = new Array(8);
      this.tribes[0] = new polis.Tribe(4001, "Flying Squid", "pg_jersey_squid");
      this.tribes[1] = new polis.Tribe(4002, "Wildfire", "pg_jersey_wildfire");
      this.tribes[2] = new polis.Tribe(4003, "Yellowjackets", "pg_jersey_yellowj");
      this.tribes[3] = new polis.Tribe(4004, "Pathfinders", "pg_jersey_path");
      this.tribes[4] = new polis.Tribe(4005, "Black Flags", "pg_jersey_flags");
      this.tribes[5] = new polis.Tribe(4006, "Nightcrawlers", "pg_jersey_night");
      this.tribes[6] = new polis.Tribe(4007, "Seraphim", "pg_jersey_seraphins");
      this.tribes[7] = new polis.Tribe(4008, "Nanobots", "pg_jersey_nanobots");
   }
   function getTribes()
   {
      return this.tribes;
   }
   function getTribeNames()
   {
      var _loc3_ = [];
      for(var _loc2_ = this.tribes.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_.push(this.tribes[_loc2_].getName());
      }
      return _loc3_;
   }
   function getTribe(o)
   {
      if(typeof o == "string")
      {
         for(_loc2_ = this.tribes.length - 1; _loc2_ >= 0; _loc2_--)
         {
            if(this.tribes[_loc2_].getName() == o)
            {
               return this.tribes[_loc2_];
            }
         }
      }
      else if(isNaN(o) == false)
      {
         for(_loc2_ = this.tribes.length - 1; _loc2_ >= 0; _loc2_--)
         {
            if(this.tribes[_loc2_].id == o)
            {
               return this.tribes[_loc2_];
            }
         }
      }
      return null;
   }
   function getCurMatch()
   {
      return this.curMatch;
   }
   function getMatchName(id)
   {
      return polis.Matches.getMatchName(id);
   }
   function getMatchId(s)
   {
      return polis.Matches.getMatchId(s);
   }
   function getMatchCount()
   {
      return polis.Matches.NUM_TYPES;
   }
}
