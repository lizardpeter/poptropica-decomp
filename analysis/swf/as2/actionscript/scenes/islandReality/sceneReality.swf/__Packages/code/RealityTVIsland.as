class code.RealityTVIsland extends MovieClip
{
   var action;
   var charState;
   var model;
   var onEnterFrame;
   var view;
   var wait;
   static var instance;
   var test = "test";
   function RealityTVIsland()
   {
      super();
   }
   static function getInstance()
   {
      if(instance == null)
      {
         instance = new code.RealityTVIsland();
      }
      return instance;
   }
   function setInstance(viewRef)
   {
      _global.RealityTV = getInstance();
      this.model = new code.RealityTVModel();
      this.setLooks();
      this.view = viewRef;
      this.loadGameData();
   }
   function testState()
   {
      if(_root.camera.scene.char.avatar.FunBrain_so.data.userData)
      {
         if(_root.camera.scene.char.avatar.FunBrain_so.data.userData.realityTV)
         {
            this.model.so = _root.camera.scene.char.avatar.FunBrain_so.data.userData.realityTV;
         }
         else
         {
            _root.camera.scene.char.avatar.FunBrain_so.data.userData.realityTV = new Object();
            this.model.so = _root.camera.scene.char.avatar.FunBrain_so.data.userData.realityTV;
         }
      }
      else
      {
         _root.camera.scene.char.avatar.FunBrain_so.data.userData = new Object();
         _root.camera.scene.char.avatar.FunBrain_so.data.userData.realityTV = new Object();
         this.model.so = _root.camera.scene.char.avatar.FunBrain_so.data.userData.realityTV;
      }
      var _loc4_ = this.model.so.history;
      this.createNPCs();
      var _loc3_;
      switch(_loc4_)
      {
         case undefined:
         case "new":
            _root.camera.scene.char.avatar.deleteEvent("rtv_lostIsland");
            this.model.gameState = "intro";
            this.model.allPlayers = this.createInitialPlayers();
            this.model.players = this.model.allPlayers;
            break;
         case "gameLose":
            this.gameLose();
            break;
         case "dayStart":
            this.model.allPlayers = this.model.so.players;
            _loc3_ = 0;
            while(_loc3_ < this.model.allPlayers.length)
            {
               if(this.model.allPlayers[_loc3_].prejudice != 9)
               {
                  this.model.players.push(this.model.allPlayers[_loc3_]);
               }
               else
               {
                  this.model.round++;
                  this.model.ousted.push(_loc3_);
               }
               _loc3_ = _loc3_ + 1;
            }
            this.model.playedGames = this.model.so.games;
            this.model.gameState = _loc4_;
            this.fadePlayers();
            this.model.so.voting = true;
            _root.camera.scene.char.avatar.FunBrain_so.flush();
            break;
         case "votingStart":
            if(this.model.so.players[0].prejudice == 9)
            {
               _root.trc("refresh");
               this.view.attachMovie("gameLose","lose",1000);
               break;
            }
            this.model.allPlayers = this.model.so.players;
            _loc3_ = 0;
            while(_loc3_ < this.model.allPlayers.length)
            {
               if(this.model.allPlayers[_loc3_].prejudice != 9)
               {
                  this.model.players.push(this.model.allPlayers[_loc3_]);
               }
               else
               {
                  this.model.round++;
                  this.model.ousted.push(_loc3_);
               }
               _loc3_ = _loc3_ + 1;
            }
            this.fadePlayers();
            if(this.model.playedGames > 6)
            {
               this.model.playedGames = new Array();
            }
            else
            {
               this.model.playedGames = this.model.so.games;
            }
            this.model.currentImmunity = this.model.so.immunity;
            this.model.losses = this.model.so.losses;
            if(this.model.players.length == 2)
            {
               if(this.model.so.immunity == 0)
               {
                  this.gameWin();
               }
               else
               {
                  this.gameLose();
               }
               return undefined;
            }
            this.model.gameState = _loc4_;
            this.model.so.voting = true;
            _root.camera.scene.char.avatar.FunBrain_so.flush();
            this.save("php");
      }
      this.view.char._xscale = - this.view.char.charScale;
      this.view.char1._xscale = - this.view.char1.charScale;
      this.view.char2._xscale = - this.view.char2.charScale;
      this.view.char3._xscale = - this.view.char3.charScale;
      this.model.speech = _root.camera.speechText;
      this.showClip();
   }
   function gameWin()
   {
      this.model.gameState = "gameWin";
      this.view.char.avatar.completeEvent("rtv_wonIsland");
      if(this.model.so.wins)
      {
         this.model.so.wins += 1;
      }
      else if(_root.avatar.checkItem(1011))
      {
         this.model.so.wins = 2;
      }
      else
      {
         this.model.so.wins = 1;
      }
      this.showClip();
      this.model.so.history = "new";
      this.clearSO();
      this.save("php");
   }
   function gameLose()
   {
      this.model.gameState = "gameLose";
      this.view.char.avatar.completeEvent("rtv_lostIsland");
      this.showClip();
      this.clearSO();
      this.save("php");
   }
   function loadGameData()
   {
      var _loc4_ = _root.createEmptyMovieClip("instructions",_root.getNextHighestDepth());
      _loc4_._visible = false;
      var _loc5_ = new MovieClipLoader();
      var _loc6_ = new Object();
      _loc5_.addListener(_loc6_);
      var _loc7_ = this;
      _loc6_.onLoadInit = _global.RealityTV.gameDataLoaded;
      _loc5_.loadClip("popups/Reality/instructions.swf",_loc4_);
   }
   function gameDataLoaded(targetMc)
   {
      for(var _loc4_ in targetMc.instructionsArray)
      {
         _global.RealityTV.model.gameData.push(targetMc.instructionsArray[_loc4_].fileName);
      }
      targetMc.unloadMovie();
      targetMc.removeMovieClip();
      _root.instructions = null;
   }
   function clearSO()
   {
      this.model.so.immunity = undefined;
      _root.camera.scene.char.avatar;
      _root.camera.scene.char.avatar.FunBrain_so.flush();
   }
   function createInitialPlayers()
   {
      var _loc4_ = new Array();
      var _loc5_ = Math.floor(1 + Math.random() * 14);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < 8)
      {
         _loc2_ = new Object();
         _loc2_.skillLevel = _loc3_;
         _loc2_.lookID = this.getNewLook();
         if(_loc3_ == _loc5_)
         {
            _loc2_.prejudice = 0;
         }
         else
         {
            _loc2_.prejudice = this.getPrejudice(_loc3_);
         }
         if(_loc3_ == 7)
         {
            _loc2_.prejudice = 0;
         }
         if(_loc2_.prejudice == -1)
         {
            _loc2_.prejudice = 7;
         }
         _loc4_[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function getPrejudice(player)
   {
      var _loc1_;
      while(_loc1_ == player)
      {
         _loc1_ = random(8);
      }
      return _loc1_;
   }
   function createNPCs()
   {
      _root.createEmptyMovieClip("onEnter",_root.getNextHighestDepth());
      var _loc4_ = 1;
      var _loc5_;
      var _loc6_;
      while(_loc4_ < 8)
      {
         _loc5_ = this.view["char" + _loc4_];
         _loc6_ = new MovieClipLoader();
         _loc6_.loadClip("char.swf",_loc5_);
         this.model.loadingChars[_loc4_] = _loc4_;
         _loc4_ = _loc4_ + 1;
      }
      _root.onEnter.onEnterFrame = _global.RealityTV.checkChars;
   }
   function checkChars()
   {
      if(_global.RealityTV.model.loadedChars >= _global.RealityTV.model.players.length - 1)
      {
         _root.onEnter.onEnterFrame = null;
         _root.onEnter.removeMovieClip();
         _global.RealityTV.setCharState();
      }
      else
      {
         for(var _loc4_ in _global.RealityTV.model.loadingChars)
         {
            var tv = _global.RealityTV;
            if(tv.view["char" + tv.model.loadingChars[_loc4_]].loadingFinished)
            {
               tv.view["char" + tv.model.loadingChars[_loc4_]].avatar.setLook(tv.model.looks[tv.model.allPlayers[tv.model.loadingChars[_loc4_]].lookID].split(","));
               tv.view["char" + tv.model.loadingChars[_loc4_]].isPlayer = false;
               tv.view["char" + tv.model.loadingChars[_loc4_]].avatar.nextFrame();
               if(tv.model.allPlayers[tv.model.loadingChars[_loc4_]].prejudice != 9)
               {
                  tv.view["char" + tv.model.loadingChars[_loc4_]].onPress = function()
                  {
                     if(_root.useWardrobe)
                     {
                        _root.char.targetPlayer = this;
                        _root.popup("wardrobe.swf",false);
                        _root.useWardrobe = false;
                        _root.navBar.wardrobeSelect._visible = false;
                        _root.navBar.wardrobeDim._visible = false;
                     }
                     else
                     {
                        _global.RealityTV.playerClicked(this);
                     }
                  };
                  tv.view["char" + tv.model.loadingChars[_loc4_]].onRollOver = function()
                  {
                     _root.useArrow();
                     tv.view.nameBubble.showing = true;
                     tv.view.nameBubble.fldName.text = tv.getName(this._name);
                     tv.view.nameBubble.fldDossier.text = tv.getDossier(this._name);
                  };
                  tv.view["char" + tv.model.loadingChars[_loc4_]].onRollOut = function()
                  {
                     tv.view.nameBubble.showing = false;
                  };
                  tv.model.loadedChars++;
               }
               else
               {
                  tv.view["char" + tv.model.loadingChars[_loc4_]]._visible = false;
               }
               tv.model.loadingChars[_loc4_] = null;
            }
         }
      }
   }
   function introDone(type)
   {
      var _loc0_;
      switch(type)
      {
         case "votesAreIn":
            this.showVoteResultNow();
            break;
         case "resultsText":
            _root.takeClick._visible = false;
            if(this.model.votedOff == 0)
            {
               this.gameLose();
               return undefined;
            }
            var _temp_1 = this.model.so;
            this.model.gameState = _loc0_ = "dayStart";
            _temp_1.history = _loc0_;
            this.save("so");
            this.save("php");
            this.showClip();
            break;
         case "transition":
            _root.takeClick._visible = false;
            if(this.model.gameState == "voting")
            {
               _root.takeClick._visible = false;
               var char;
               if(this.model.currentImmunity == 0)
               {
                  char = this.view.char;
               }
               else
               {
                  char = eval("this.view.char" + this.model.currentImmunity);
               }
               char.onEnterFrame = null;
               char.action("stand");
            }
            this.showClipNow();
            break;
         case "ballot":
            this.showVoteResult();
         default:
            return;
      }
   }
   function setCharState()
   {
      var clip = _root.createEmptyMovieClip("onEnter",_root.getNextHighestDepth());
      var counter = 0;
      clip.onEnterFrame = function()
      {
         if(counter > 10)
         {
            _global.RealityTV.model.charLoadingComplete = true;
            this.onEnterFrame = null;
            this.removeMovieClip();
            _global.RealityTV.view.char.action("stand");
            var j = 0;
            while(j < _global.RealityTV.model.allPlayers.length)
            {
               eval("_global.RealityTV.view.char" + j).onEnterFrame = null;
               eval("_global.RealityTV.view.char" + j).action("stand");
               j++;
            }
            var char;
            if(_global.RealityTV.model.currentImmunity == 0)
            {
               char = _global.RealityTV.view.char;
            }
            else
            {
               char = eval("_global.RealityTV.view.char" + _global.RealityTV.model.currentImmunity);
            }
            char.action("proud");
            char.onEnterFrame = function()
            {
               var _loc2_;
               var _loc3_;
               if(this.charState == null)
               {
                  _loc2_ = ["proud","score","laugh"];
                  _loc3_ = _loc2_[Math.floor(Math.random() * _loc2_.length)];
                  this.action(_loc3_);
               }
            };
         }
         counter++;
      };
   }
   function nextChallenge()
   {
      if(!this.model.navigating)
      {
         _root.takeClick._visible = true;
         this.model.navigating = true;
         this.model.nextGame = this.getGame();
         this.model.so.voting = false;
         this.save("so");
         this.loadScene(this.model.nextGame);
      }
   }
   function beginSeason()
   {
      _root.takeClick._visible = true;
      this.model.so.history = this.model.gameState = "dayStart";
      this.save("so");
      this.showClip();
   }
   function playerClicked(player)
   {
      var _loc2_ = String(player).charAt(String(player).length - 1);
      switch(this.model.gameState)
      {
         case "voting":
            if(_loc2_ != this.model.currentImmunity)
            {
               this.userVote(_loc2_);
            }
            break;
         case "dayStart":
         case "votingStart":
            this.npcTalk(_loc2_);
         default:
            return;
      }
   }
   function hideInterstitial()
   {
      this.view.inter.removeMovieClip();
      _level0.camera.inter.removeMovieClip();
   }
   function showClip()
   {
      if(this.model.gameState != "intro")
      {
         this.view.attachMovie("transition","transition",this.view.getNextHighestDepth());
      }
      else
      {
         this.showClipNow();
      }
   }
   function showClipNow()
   {
      _root.trc("showClipNow " + this.model.gameState);
      this.hideInterstitial();
      this.view.attachMovie(this.model.gameState,"inter",1000);
      this.positionPlayers();
      this.setBackground();
      this.showExitBtn();
   }
   function exitScene()
   {
      if(!this.model.navigating)
      {
         this.model.so.history = "new";
         this.model.navigating = true;
         this.clearSO();
         this.save("php");
         this.view.char.loadScene("RealityMain",733,400);
      }
   }
   function positionPlayers()
   {
      var _loc2_ = this.view;
      switch(this.model.gameState)
      {
         case "dayStart":
            _loc2_.char._x = 58;
            _loc2_.char._y = 415;
            _loc2_.char1._x = 127;
            _loc2_.char1._y = 452;
            _loc2_.char2._x = 197;
            _loc2_.char2._y = 415;
            _loc2_.char3._x = 267;
            _loc2_.char3._y = 458;
            _loc2_.char4._x = 337;
            _loc2_.char4._y = 415;
            _loc2_.char5._x = 407;
            _loc2_.char5._y = 458;
            _loc2_.char6._x = 477;
            _loc2_.char6._y = 415;
            _loc2_.char7._x = 547;
            _loc2_.char7._y = 458;
            break;
         case "votingStart":
            _loc2_.char._x = 58;
            _loc2_.char._y = 452;
            _loc2_.char1._x = 127;
            _loc2_.char1._y = 452;
            _loc2_.char2._x = 197;
            _loc2_.char2._y = 452;
            _loc2_.char3._x = 267;
            _loc2_.char3._y = 458;
            _loc2_.char4._x = 337;
            _loc2_.char4._y = 452;
            _loc2_.char5._x = 407;
            _loc2_.char5._y = 458;
            _loc2_.char6._x = 477;
            _loc2_.char6._y = 452;
            _loc2_.char7._x = 547;
            _loc2_.char7._y = 458;
            break;
         case "voting":
            _loc2_.char._x = 78;
            _loc2_.char._y = 415;
            _loc2_.char1._x = 144;
            _loc2_.char1._y = 452;
            _loc2_.char2._x = 213;
            _loc2_.char2._y = 415;
            _loc2_.char3._x = 282;
            _loc2_.char3._y = 458;
            _loc2_.char4._x = 345;
            _loc2_.char4._y = 415;
            _loc2_.char5._x = 413;
            _loc2_.char5._y = 458;
            _loc2_.char6._x = 480;
            _loc2_.char6._y = 415;
            _loc2_.char7._x = 548;
            _loc2_.char7._y = 458;
         default:
            return;
      }
   }
   function showExitBtn()
   {
      if(this.model.gameState == "voting")
      {
         this.view.exitBtn._visible = false;
      }
      else
      {
         this.view.exitBtn._visible = true;
      }
   }
   function beginVoting()
   {
      _root.takeClick._visible = true;
      this.model.gameState = "voting";
      this.showClip();
   }
   function setBackground()
   {
      this.view.bgClip.gotoAndStop(this.model.gameState);
   }
   function getGame()
   {
      var _loc5_;
      var _loc3_ = new Array();
      _loc3_ = this.model.gameData.concat();
      var _loc2_ = 0;
      while(_loc2_ < this.model.playedGames.length)
      {
         _loc3_.splice(this.model.playedGames[_loc2_],1);
         _loc2_ = _loc2_ + 1;
      }
      var _loc4_ = random(_loc3_.length);
      _loc5_ = _loc3_[_loc4_];
      this.model.playedGames.push(_loc4_);
      if(_loc5_ == undefined)
      {
         _loc3_ = this.model.gameData.concat();
         _loc4_ = random(_loc3_.length);
         _loc5_ = _loc3_[_loc4_];
      }
      return _loc5_;
   }
   function userVote(playerNum)
   {
      this.model.players[0].prejudice = playerNum;
      this.view.inter.ballot._alpha = 0;
      this.vote();
   }
   function vote()
   {
      this.model.voteArray.length = 0;
      var _loc6_;
      var _loc4_;
      for(var _loc8_ in this.model.players)
      {
         _loc6_ = this.model.players[_loc8_].prejudice;
         _loc4_ = this.model.players[_loc8_].skillLevel;
         if(_loc6_ == this.model.currentImmunity || _loc6_ == undefined || _loc6_ == null || _loc6_ == _loc4_)
         {
            if(_loc6_ != 9)
            {
               _loc6_ = this.getValidPlayers(this.model.players[_loc8_].skillLevel);
               this.model.players[_loc8_].prejudice = _loc6_;
            }
         }
         this.model.voteArray.push({player:_loc4_,prej:_loc6_});
      }
      var _loc7_ = this.tallyVotes();
      this.reassignPrej();
      this.model.votedOff = Number(_loc7_);
      this.showUserVote();
      if(_loc7_ == 0)
      {
         this.view.char.avatar.completeEvent("rtv_lostIsland");
      }
      this.model.allPlayers[_loc7_].prejudice = 9;
      this.model.players = new Array();
      var _loc3_ = 0;
      while(_loc3_ < this.model.allPlayers.length)
      {
         if(this.model.allPlayers[_loc3_].prejudice != 9)
         {
            this.model.players.push(this.model.allPlayers[_loc3_]);
         }
         _loc3_ = _loc3_ + 1;
      }
      var _loc2_ = 0;
      var _loc5_;
      while(_loc2_ < this.model.players.length)
      {
         if(this.model.players[_loc2_].prejudice == _loc7_)
         {
            _loc5_ = this.model.players[random(this.model.players.length)].skillLevel;
            if(this.model.players[_loc2_].prejudice != 9)
            {
               this.model.players[_loc2_].prejudice = _loc5_;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function showUserVote()
   {
      this.view.inter.ballot.ballotText.text = this.model.playerNames[this.model.allPlayers[this.model.players[0].prejudice].lookID];
      this.view.inter.ballot._alpha = 100;
      this.setFace(this.model.players[0].prejudice);
      this.view.inter.ballot.wait = 0;
      this.view.inter.ballot._xscale = this.view.inter.ballot._yscale = 0;
      _root.takeClick._visible = true;
      this.view.nameBubble.showing = false;
      this.view.inter.ballot.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 70)
         {
            delete this.onEnterFrame;
            this._alpha = 0;
            _global.RealityTV.introDone("ballot");
         }
         this._xscale = this._yscale += (100 - this._xscale) / 4;
      };
   }
   function tallyVotes()
   {
      var _loc4_;
      var _loc3_ = new Array();
      _loc3_.push({player:0,votes:0,voteArray:new Array()});
      _loc3_.push({player:1,votes:0,voteArray:new Array()});
      _loc3_.push({player:2,votes:0,voteArray:new Array()});
      _loc3_.push({player:3,votes:0,voteArray:new Array()});
      _loc3_.push({player:4,votes:0,voteArray:new Array()});
      _loc3_.push({player:5,votes:0,voteArray:new Array()});
      _loc3_.push({player:6,votes:0,voteArray:new Array()});
      _loc3_.push({player:7,votes:0,voteArray:new Array()});
      var _loc2_ = 0;
      while(_loc2_ < this.model.voteArray.length)
      {
         _loc3_[this.model.voteArray[_loc2_].prej].voteArray.push(this.model.voteArray[_loc2_]);
         _loc3_[this.model.voteArray[_loc2_].prej].votes++;
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.sortOn("votes",Array.DESCENDING);
      if(_loc3_[0].votes == _loc3_[1].votes)
      {
         if(_loc3_[0].player > _loc3_[1].player)
         {
            _loc3_[0].votes++;
            _loc3_[1].votes--;
            this.transferVote(_loc3_[0],_loc3_[1]);
         }
         else
         {
            _loc3_[1].votes++;
            _loc3_[0].votes--;
            this.transferVote(_loc3_[1],_loc3_[0]);
         }
      }
      _loc3_.sortOn("votes",Array.DESCENDING);
      this.model.voteArray = new Array();
      this.model.voteArray = _loc3_;
      _loc4_ = _loc3_[0].player;
      return _loc4_;
   }
   function transferVote(reciever, giver)
   {
      var _loc5_ = false;
      var _loc6_;
      var _loc2_ = 0;
      var _loc7_;
      while(_loc2_ < giver.voteArray.length)
      {
         if(giver.voteArray[_loc2_].player != reciever.player && giver.voteArray[_loc2_].player != 0)
         {
            _loc7_ = giver.voteArray[_loc2_];
            giver.voteArray.splice(_loc2_,1);
            reciever.voteArray.push(_loc7_);
         }
         else if(_loc2_ == giver.voteArray.length - 1)
         {
            _root.trc("noExchange = true");
            _loc5_ = true;
            _loc6_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc5_)
      {
         _loc7_ = reciever.voteArray[_loc6_];
         reciever.voteArray.splice(_loc6_,1);
         giver.voteArray.push(_loc7_);
         giver.votes += 2;
         reciever.votes -= 2;
      }
   }
   function reassignPrej()
   {
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < this.model.voteArray.length)
      {
         if(this.model.voteArray[_loc2_].votes > 0)
         {
            _loc4_ = new Array();
            _loc3_ = 0;
            while(_loc3_ < this.model.voteArray[_loc2_].voteArray.length)
            {
               _loc4_.push(this.model.voteArray[_loc2_].voteArray[_loc3_].player);
               _loc3_ = _loc3_ + 1;
            }
            _loc4_.sort();
            if(this.model.voteArray[_loc2_].player != 0)
            {
               this.model.allPlayers[this.model.voteArray[_loc2_].player].prejudice = _loc4_[0];
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getNewLook()
   {
      var _loc3_;
      var _loc2_ = random(this.model.lookNumbers.length);
      _loc3_ = this.model.lookNumbers[_loc2_];
      this.model.lookNumbers.splice(_loc2_,1);
      return _loc3_;
   }
   function validatePrej(player, prej)
   {
      while(prej == player && prej == this.model.currentImmunity)
      {
         prej = this.getValidPlayers(prej);
      }
      return prej;
   }
   function getValidPlayers(player)
   {
      var _loc3_ = new Array();
      var _loc2_ = 0;
      while(_loc2_ < this.model.players.length)
      {
         if(this.model.players[_loc2_].skillLevel != player && this.model.players[_loc2_].skillLevel != this.model.currentImmunity)
         {
            if(this.model.players[_loc2_].skillLevel != 9)
            {
               _loc3_.push(this.model.players[_loc2_].skillLevel);
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_ = _loc3_[random(_loc3_.length)];
      return _loc5_;
   }
   function showVoteResult()
   {
      this.view.inter.flagImmunity._visible = false;
      this.model.gameState = "results";
      this.view.inter.results._alpha = 100;
      this.view.inter.results.resultsText.play();
   }
   function showVoteResultNow()
   {
      this.model.round++;
      this.model.voteArray.reverse();
      var i = 0;
      while(i < this.model.voteArray.length)
      {
         if(this.model.voteArray[i].votes > 0)
         {
            var j = 0;
            while(j < this.model.voteArray[i].voteArray.length)
            {
               var faceFlag = this.view.inter.attachMovie("faceFlag","faceFlag" + this.model.voteArray[i].player + j,this.view.inter.getNextHighestDepth());
               faceFlag.id = this.model.voteArray[i].player;
               this.model.tweenArray.push(faceFlag);
               this.getFace(faceFlag.faceHolder,this.model.voteArray[i].voteArray[j].player);
               if(this.model.voteArray[i].player == 0)
               {
                  faceFlag._x = this.view.char._x - 20;
                  faceFlag._y = this.view.char._y - 160;
               }
               else
               {
                  faceFlag._x = eval("this.view.char" + this.model.voteArray[i].player)._x - 20;
                  faceFlag._y = eval("this.view.char" + this.model.voteArray[i].player)._y - 160;
               }
               if(eval("this.view.inter.faceFlag" + this.model.voteArray[i].player + (j - 1)))
               {
                  faceFlag._y = eval("this.view.inter.faceFlag" + this.model.voteArray[i].player + (j - 1))._y - 45;
               }
               else if(this.model.voteArray[i].player == 0)
               {
                  faceFlag._y = this.view.char._y - 160;
               }
               else
               {
                  faceFlag._y = eval("this.view.char" + this.model.voteArray[i].player)._y - 160;
               }
               j++;
            }
         }
         i++;
      }
      var z = 0;
      while(z < this.model.tweenArray.length)
      {
         var mc = this.model.tweenArray[z];
         com.greensock.TweenLite.from(mc,1.5,{_y:-50,delay:z * 2,onStart:function()
         {
            this._alpha = 100;
         },ease:mx.transitions.easing.Bounce.easeOut,onCompleteScope:mc,onComplete:function()
         {
            _global.RealityTV.faceDropped(this);
         }});
         z++;
      }
   }
   function faceDropped(mc)
   {
      var index = String(mc).charAt(String(mc).length - 2);
      var char;
      if(index == 0)
      {
         char = _global.RealityTV.view.char;
      }
      else
      {
         char = eval("_global.RealityTV.view.char" + index);
      }
      if(Math.random() < 0.5)
      {
         char.action("grief");
      }
      else
      {
         char.action("stomp");
      }
      char.onEnterFrame = function()
      {
         if(this.charState == null)
         {
            delete this.onEnterFrame;
            this.action("stand");
         }
      };
      _global.RealityTV.model.tweenArray.pop();
      if(_global.RealityTV.model.tweenArray.length <= 0)
      {
         _global.RealityTV.showVoteComplete();
      }
   }
   function showVoteComplete()
   {
      this.view.inter.attachMovie("resultTextAnimation","text_mc",this.view.inter.getNextHighestDepth());
      this.view.inter.text_mc._x = 30;
      if(this.model.votedOff == 0)
      {
         this.view.inter.text_mc.votedOffClip.votedOff.text = "You were voted off!";
         this.model.so.votedOff = true;
      }
      else
      {
         this.view.inter.text_mc.votedOffClip.votedOff.text = this.model.playerNames[this.model.allPlayers[this.model.allPlayers[this.model.votedOff].skillLevel].lookID] + " was voted off!";
      }
      if(this.model.votedOff == 0)
      {
         var clip = this.view.char;
      }
      else
      {
         var clip = eval("this.view.char" + this.model.votedOff);
      }
      this.showLoser(clip);
      eval("this.view.inter.results.flag" + this.model.votedOff).votes.text = this.model.voteArray[this.model.votedOff].votes;
      this.view.char._alpha = 100;
      this.save("so");
   }
   function showLoser(char)
   {
      var _loc1_ = String(char).charAt(String(char).length - 1);
      if(_loc1_ == "r")
      {
         _loc1_ = 0;
      }
      char.action("cry");
      char.avatar.mouthFrame = 60;
      var _loc2_;
      if(_loc1_ < 4)
      {
         _loc2_ = 700;
      }
      else
      {
         _loc2_ = -700;
      }
      com.greensock.TweenLite.to(char,7,{_x:char._x + _loc2_,delay:2,onStart:function()
      {
         char.action("walk");
      },onComplete:function()
      {
         char._visible = false;
      }});
   }
   function save(type)
   {
      var _loc3_;
      switch(type)
      {
         case "so":
            _loc3_ = 0;
            while(_loc3_ < this.model.ousted.length)
            {
               this.model.allPlayers[this.model.ousted[_loc3_]].prejudice = 9;
               _loc3_ = _loc3_ + 1;
            }
            this.model.so.immunity = 9;
            this.model.so.players = this.model.allPlayers;
            this.model.so.games = this.model.playedGames;
            this.model.so.gameState = this.model.gameState;
            _root.camera.scene.char.avatar.FunBrain_so.flush();
            break;
         case "php":
            _root.camera.scene.char.avatar.setUserField("realityTV",this.model.so);
         default:
            return;
      }
   }
   function fadePlayers(fade)
   {
      var i = 0;
      while(i < 8)
      {
         if(this.model.allPlayers[i].prejudice == 9)
         {
            eval("this.view.char" + i)._alpha = 0;
         }
         i++;
      }
      eval("this.view.char" + this.model.currentImmunity).onPress = eval("this.view.char" + this.model.currentImmunity).onRelease = null;
   }
   function loadScene(sceneName)
   {
      var _loc3_ = "POST";
      var _loc4_ = "base.php";
      if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
      {
         _loc3_ = "GET";
         _loc4_ = "base.html";
      }
      var _loc2_ = _root.createEmptyMovieClip("loader_mc",_root.getNextHighestDepth());
      _loc2_.room = sceneName;
      _loc2_.island = _root.island;
      _loc2_.getURL(_loc4_,"_self",_loc3_);
   }
   function setLooks()
   {
      this.model.looks = new Array("1,0xFFE271,0x42321C,13415514,56,squint,beardHippie,hippie,4,hippie,hippie,1,1,1,1,hippie,1,none:","1,0xE8D0AC,0xF7E044,12166793,79,open,shadow1,lawyer,4,lawyer,lawyer,prisoner4,1,1,lawyer,1,1,none:","0,0xFFE271,0x000000,13415514,64,squint,scuffMarks,librarian,4,librarian,librarian, 19,1,1,librarian,1,1,none:","1,0x775737,0x2C2016,6243628,48,open,scuffMarks,basketball,4,basketball,basketball,teethGrin1,1,1,1,1,1,none:","0,0xE29E72,0x42321C,11828827,60,squint,scuffMarks,musicLoverG,4,muiscLoverG,musicLoverG, 11,1,1,1,1,1,none:","1,0xFFE271,0x55402D,13415514,47,open,scuffMarks,badAgent,4,fastFood,fastFood,fastFood,1,1,1,1,1,none:","1,0xE29E72,0x42321C,11828827,70,squint,scuffMarks,hipHop,4,hipHop,hipHop, 2,1,1,1,hipHop,1,none:","0,0xE8D0AC,0xD98222,12166793,42,open,freckles,1,4,girlScout,girlScout,teethGrin2,1,1,1,1,1,none:","0,0xCA8C4F,0x42321C,10580031,70,open,scuffMarks,hiker,4,hiker,bald, 18,hiker,hiker,hiker,hiker,hiker,none:","0,0xF9DDB7,0xEABB00,13086866,68,squint,snootyGirl,snootyGirl,4,snootyGirl,snootyGirl, 10,1,1,1,1,1,none:","1,0xE29E72,0x42321C,11828827,57,open,goat6,chef,4,chef,bald,rat,1,1,chef,1,1,none:","0,0xFFE271,0xCCCCCC,13415514,53,squint,grandma,1,4,grandma,grandma, 9,1,1,grandma,1,1,none:","1,0xFFE271,0x42321C,13415514,53,squint,shadow2,biker,4,biker,bald,prisoner4,1,1,biker,1,1,none:","0,0xE8D0AC,0xCF543F,12166793,73,open,freckles,cowGirl,4,cowGirl,cowGirl,teethGrin1,1,1,1,egyptArch,cowGirl,none:","1,0xFFE271,0x666666,13415514,75,squint,grandpa,grandpa,4,grandpa,grandpa,scuba,1,1,grandpa,1,1,none:","0,0xFFFFFF,0x6D4592,13421772,42,squint,gothGirl,gothGirl,4,gothGirl,gothGirl, 19,1,1,1,gothGirl,1,none:","0,0xFFFFFF,0x000000,13421772,67,squint,beautyMark,1,4,geisha,geisha, 9,1,geisha,1,1,geisha,none:","0,0x775737,0x2C2016,6243628,61,open,scuffMarks,soccer,4,soccer,soccer, 18,1,1,1,1,1,none:","1,0xCA8C4F,0x42321C,10580031,45,open,scuffMarks,baseball,4,baseball,bald, 16,1,1,baseball,1,1,none:","1,0xE8D0AC,0x000000,12166793,75,squint,magician,SS,4,vampire,magician,magician,1,magician,1,1,1,none:","1,16769649,4860951,13415514,50,squint,1,1,4,drHare,31,drHare,1,drHare,drHare,1,drHare,none:","1,16769649,5987163,13415514,73,squint,1,SS,4,directorD,tailor,14,1,1,1,1,1,none:","0,16506823,0,13152927,72,squint,blackWidow2,SS,4,blackWidow2,blackWidow2,blackWidow,1,1,1,1,blackWidow2,none:","1,16046256,15383296,12823692,57,open,acne,nerd,4,nerd,nerd,nerd,1,1,nerd,1,1,none:","0,16769649,16747718,13415514,66,squint,bangs1,4,4,prisoner1,prisoner5,prisoner5,1,1,1,1,1,none:");
      this.model.playerNames = new Array("Hippie Harry","Busy Bob","Cathy Codex","Slim Slam","Rickie Rock","Freddy Fry","Hip Hop","Betty Brownie","Helen Hiker","Sarah Snooty","Chef Jeff","Grandma Gracey","Richie Rebel","Lassie Lasso","Grandpa Grum","Sickly Skull","Merry Muse","Sally Score","Bret Batter","Magic Mervin","Dr. Hare","Director D","Black Widow","Ned Noodlehead","Betty Jetty");
   }
   function getFace(target, voter)
   {
      var _loc2_;
      if(voter == 0)
      {
         _loc2_ = this.view.char.char;
      }
      else
      {
         _loc2_ = this.view["char" + voter].char;
      }
      this.bitmapChar(_loc2_,target);
   }
   function setFace(player)
   {
      var _loc2_ = this.view["char" + player].char;
      this.bitmapChar(_loc2_,this.view.inter.ballot.face);
   }
   function bitmapChar(p, target)
   {
      this.hideParts(p.avatar);
      var _loc2_ = new flash.geom.Matrix(1,0,0,1,50,118);
      _loc2_.translate(60,200);
      _loc2_.scale(0.25,0.25);
      var _loc3_ = new flash.display.BitmapData(100,180,true,16777215);
      _loc3_.draw(p.avatar,_loc2_);
      this.showParts(p.avatar);
      target._y -= 10;
      target.attachBitmap(_loc3_,1,"auto",true);
   }
   function hideParts(a)
   {
      var _loc4_ = a.hair._visible;
      var _loc1_;
      for(var _loc3_ in a)
      {
         _loc1_ = a[_loc3_];
         if(_loc1_ instanceof MovieClip)
         {
            _loc1_._visible = false;
         }
      }
      a.head._visible = true;
      a.hair._visible = _loc4_;
      a.head.eyes.pupils.gotoAndStop(2);
   }
   function showParts(a)
   {
      var _loc4_ = a.hair._visible;
      var _loc1_;
      for(var _loc3_ in a)
      {
         _loc1_ = a[_loc3_];
         if(_loc1_ instanceof MovieClip)
         {
            _loc1_._visible = true;
         }
      }
      a.head._visible = true;
      a.hair._visible = _loc4_;
   }
   function getName(nameVar)
   {
      var _loc4_ = String(nameVar).charAt(String(nameVar).length - 1);
      var _loc2_ = _global.RealityTV;
      var _loc3_ = _loc2_.model.playerNames[_loc2_.model.allPlayers[_loc4_].lookID];
      return _loc3_;
   }
   function init()
   {
      this.test += "init";
   }
   function init2()
   {
      this.test += "init2";
   }
   function npcTalk(playerNum)
   {
      var _loc3_ = this.view["char" + playerNum];
      var _loc4_ = this.model.allPlayers[playerNum].lookID;
      _loc3_.targetPlayer = _loc3_;
      _loc3_.coordinates.x = 0;
      _loc3_.coordinates.y = 0;
      _loc3_.localToGlobal(_loc3_.coordinates);
      if(this.model.gameState == "dayStart")
      {
         _root.manualSay(_loc3_,this.getNPCPhrase(_loc4_,0));
      }
      else if(this.model.gameState == "votingStart")
      {
         _root.trc(" playerID " + _loc4_ + " " + this.model.currentImmunity);
         if(playerNum == this.model.currentImmunity)
         {
            _root.manualSay(_loc3_,this.getNPCPhrase(_loc4_,2));
         }
         else
         {
            _root.manualSay(_loc3_,this.getNPCPhrase(_loc4_,1));
         }
      }
      this.view.nameBubble.showing = false;
   }
   function getNPCPhrase(playerID, state)
   {
      var _loc4_;
      this.model.currentPhrase++;
      _root.trc(this.model.currentPhrase + " " + this.model.speech[playerID][state].length);
      if(this.model.currentPhrase > this.model.speech[playerID][state].length - 1)
      {
         this.model.currentPhrase = 0;
      }
      _loc4_ = this.model.speech[playerID][state][this.model.currentPhrase];
      return _loc4_;
   }
}
