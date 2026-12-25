class code.ImmunityInterface
{
   var _data;
   var _looks;
   var _players;
   var allPlayers;
   var interfaceClip;
   var loadingChars;
   var so;
   static var instance;
   var _top = true;
   var test = "";
   function ImmunityInterface()
   {
   }
   static function getInstance()
   {
      if(instance == null)
      {
         instance = new code.ImmunityInterface();
      }
      return instance;
   }
   function setInstance()
   {
      this.setLooks();
      this.so = SharedObject.getLocal("Char","/");
      this._data = new Object();
      this._data = this.so.data.userData.realityTV;
      if(this._data.voting == true)
      {
         this.loadScene();
      }
      this.allPlayers = this._data.players;
      this._players = new Array();
      this.loadingChars = new Array();
      var _loc3_ = 0;
      while(_loc3_ < this.allPlayers.length)
      {
         if(this.allPlayers[_loc3_].prejudice != 9)
         {
            this._players.push(this.allPlayers[_loc3_]);
         }
         _loc3_ = _loc3_ + 1;
      }
      if(this.allPlayers[0].prejudice == 9)
      {
         this.loadScene();
      }
      if(this._data.immunity == 10)
      {
         this.randomLose();
      }
      else if(this._data.immunity == 9)
      {
         this._data.immunity = 10;
         this.so.flush();
      }
      _global.RealityTV = getInstance();
   }
   function setInterfaceClip(clip)
   {
      this.interfaceClip = clip;
      this.interfaceClip._x = 320;
      this.interfaceClip.char0.box.gotoAndStop(2);
      var _loc2_ = 0;
      while(_loc2_ < 8)
      {
         this.setFace(_loc2_);
         if(this.allPlayers[_loc2_].prejudice == 9)
         {
            this.hidePlayer(_loc2_);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.loadInstructions();
   }
   function setPosition(top)
   {
      this._top = top;
      if(top)
      {
         this.interfaceClip._y = 0;
      }
      else
      {
         this.interfaceClip._y = 400;
      }
   }
   function getlook(player)
   {
      return this._looks[this.allPlayers[player].lookID];
   }
   function getPlayers()
   {
      var _loc4_ = new Array();
      var _loc3_;
      var _loc2_;
      if(this._data.players != undefined)
      {
         _loc4_ = this._players;
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc2_ = new Object();
            _loc2_.skillLevel = _loc3_;
            _loc2_.lookID = _loc3_;
            _loc2_.prejudice = _loc3_ - 1;
            if(_loc2_.prejudice == -1)
            {
               _loc2_.prejudice = 7;
            }
            _loc4_[_loc3_] = _loc2_;
            _loc3_ = _loc3_ + 1;
         }
         this.allPlayers = this._data.players;
      }
      return _loc4_;
   }
   function showPlayerTurn(player)
   {
      var _loc2_ = 0;
      while(_loc2_ < 8)
      {
         this.interfaceClip["char" + _loc2_].yellowBand._alpha = 0;
         _loc2_ = _loc2_ + 1;
      }
      this.interfaceClip["char" + player].yellowBand._alpha = 100;
   }
   function updateScore(player, score)
   {
      this.interfaceClip["char" + player].value_txt.text = score;
   }
   function removePlayer(player)
   {
      this.interfaceClip["char" + player].redCross._alpha = 100;
   }
   function miniGameOver(player, forceGame)
   {
      var _loc2_ = 0;
      while(_loc2_ < 8)
      {
         if(_loc2_ != player)
         {
            this.removePlayer(_loc2_);
         }
         _loc2_ = _loc2_ + 1;
      }
      this._data.history = "votingStart";
      this._data.immunity = player;
      this.so.flush();
      this.loadScene();
   }
   function setInterfaceAlpha(alphaNum)
   {
      this.interfaceClip._alpha = alphaNum;
   }
   function hideInterface()
   {
      var _loc2_;
      if(this._top)
      {
         _loc2_ = -80;
      }
      else
      {
         _loc2_ = 485;
      }
      com.greensock.TweenLite.to(this.interfaceClip,1,{_y:_loc2_,ease:com.greensock.easing.Expo.easeIn});
   }
   function showInterface()
   {
      var _loc2_;
      if(this._top)
      {
         _loc2_ = 0;
      }
      else
      {
         _loc2_ = 400;
      }
      com.greensock.TweenLite.to(this.interfaceClip,1,{_y:_loc2_,ease:com.greensock.easing.Expo.easeOut});
   }
   function randomLose()
   {
      var _loc3_ = new Array();
      var _loc2_ = 1;
      while(_loc2_ < this.getPlayers().length)
      {
         _loc3_.push(this.getPlayers()[_loc2_].skillLevel);
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.sort(Array.DESCENDING);
      var _loc4_ = _loc3_[random(3)];
      this.miniGameOver(_loc4_);
   }
   function loadInstructions()
   {
      var _loc4_ = this.interfaceClip._parent.createEmptyMovieClip("instructions",this.interfaceClip._parent.getNextHighestDepth());
      var _loc2_ = new MovieClipLoader();
      var _loc3_ = new Object();
      _loc2_.addListener(_loc3_);
      var _loc5_ = this;
      _loc3_.onLoadInit = _loc5_.instructLoaded;
      _loc2_.loadClip("popups/Reality/instructions.swf",_loc4_);
   }
   function instructLoaded(targetMc)
   {
   }
   function setFace(player)
   {
      var _loc2_ = this.interfaceClip["char" + player].char;
      _loc2_.createEmptyMovieClip("charLoader",_loc2_.getNextHighestDepth());
      var _loc3_ = new MovieClipLoader();
      var _loc4_ = new Object();
      _loc3_.addListener(_loc4_);
      var _loc5_ = this;
      _loc4_.onLoadInit = _loc5_.charLoaded;
      _loc3_.loadClip("char.swf",_loc2_.charLoader);
   }
   function charLoaded(targetMc)
   {
      var index = Number(String(String(targetMc._parent._parent._name)).charAt(4));
      var _loc3_ = this;
      targetMc.onEnterFrame = function()
      {
         _global.RealityTV.charSetLook(index,targetMc);
      };
   }
   function charSetLook(index, targetMc)
   {
      trace("  charSetLook index=" + index + "   targetMc=" + targetMc);
      var _loc4_;
      if(targetMc.loadingFinished)
      {
         targetMc.onEnterFrame = null;
         if(index == 0)
         {
            targetMc.createBackPlayer();
         }
         else
         {
            _loc4_ = _global.RealityTV.getlook(_global.RealityTV.allPlayers[index].skillLevel);
            trace("lookstr=" + _loc4_);
            targetMc.avatar.setLook(_global.RealityTV.getlook(_global.RealityTV.allPlayers[index].skillLevel).split(","));
         }
         targetMc.avatar.nextFrame();
         targetMc._xscale = targetMc._yscale = 65;
      }
      targetMc.onPress = targetMc.onRollOver = null;
      delete targetMc.onPress;
      delete targetMc.onRollOver;
      _global.RealityTV.bitmapChar(targetMc);
   }
   function bitmapChar(p)
   {
      _global.RealityTV.hideParts(p.avatar);
      var _loc5_ = new flash.geom.Matrix(1,0,0,1,50,118);
      var _loc3_ = new flash.display.BitmapData(80,80,true,16777215);
      _loc3_.draw(p.pchar,_loc5_);
      var _loc2_ = p._parent.createEmptyMovieClip("bit",1);
      _loc2_.attachBitmap(_loc3_,1,"auto",true);
      _loc2_._x = (- _loc2_._width) / 2;
      _loc2_._y = (- _loc2_._height) / 2;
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
   function hidePlayer(player)
   {
      this.interfaceClip["char" + player]._alpha = 25;
   }
   function setLooks()
   {
      this._looks = new Array("1,0xFFE271,0x42321C,13415514,56,squint,beardHippie,hippie,4,hippie,hippie,1,1,1,1,hippie,1,none:","1,0xE8D0AC,0xF7E044,12166793,79,open,shadow1,lawyer,4,lawyer,lawyer,prisoner4,1,1,lawyer,1,1,none:","0,0xFFE271,0x000000,13415514,64,squint,scuffMarks,librarian,4,librarian,librarian, 19,1,1,librarian,1,1,none:","1,0x775737,0x2C2016,6243628,48,open,scuffMarks,basketball,4,basketball,basketball,teethGrin1,1,1,1,1,1,none:","0,0xE29E72,0x42321C,11828827,60,squint,scuffMarks,musicLoverG,4,muiscLoverG,musicLoverG, 11,1,1,1,1,1,none:","1,0xFFE271,0x55402D,13415514,47,open,scuffMarks,badAgent,4,fastFood,fastFood,fastFood,1,1,1,1,1,none:","1,0xE29E72,0x42321C,11828827,70,squint,scuffMarks,hipHop,4,hipHop,hipHop, 2,1,1,1,hipHop,1,none:","0,0xE8D0AC,0xD98222,12166793,42,open,freckles,1,4,girlScout,girlScout,teethGrin2,1,1,1,1,1,none:","0,0xCA8C4F,0x42321C,10580031,70,open,scuffMarks,hiker,4,hiker,bald, 18,hiker,hiker,hiker,hiker,hiker,none:","0,0xF9DDB7,0xEABB00,13086866,68,squint,snootyGirl,snootyGirl,4,snootyGirl,snootyGirl, 10,1,1,1,1,1,none:","1,0xE29E72,0x42321C,11828827,57,open,goat6,chef,4,chef,bald,rat,1,1,chef,1,1,none:","0,0xFFE271,0xCCCCCC,13415514,53,squint,grandma,1,4,grandma,grandma, 9,1,1,grandma,1,1,none:","1,0xFFE271,0x42321C,13415514,53,squint,shadow2,biker,4,biker,bald,prisoner4,1,1,biker,1,1,none:","0,0xE8D0AC,0xCF543F,12166793,73,open,freckles,cowGirl,4,cowGirl,cowGirl,teethGrin1,1,1,1,egyptArch,cowGirl,none:","1,0xFFE271,0x666666,13415514,75,squint,grandpa,grandpa,4,grandpa,grandpa,scuba,1,1,grandpa,1,1,none:","0,0xFFFFFF,0x6D4592,13421772,42,squint,gothGirl,gothGirl,4,gothGirl,gothGirl, 19,1,1,1,gothGirl,1,none:","0,0xFFFFFF,0x000000,13421772,67,squint,beautyMark,1,4,geisha,geisha, 9,1,geisha,1,1,geisha,none:","0,0x775737,0x2C2016,6243628,61,open,scuffMarks,soccer,4,soccer,soccer, 18,1,1,1,1,1,none:","1,0xCA8C4F,0x42321C,10580031,45,open,scuffMarks,baseball,4,baseball,bald, 16,1,1,baseball,1,1,none:","1,0xE8D0AC,0x000000,12166793,75,squint,magician,SS,4,vampire,magician,magician,1,magician,1,1,1,none:","1,16769649,4860951,13415514,50,squint,1,1,4,drHare,31,drHare,1,drHare,drHare,1,drHare,none:","1,16769649,5987163,13415514,73,squint,1,SS,4,directorD,tailor,14,1,1,1,1,1,none:","0,16506823,0,13152927,72,squint,blackWidow2,SS,4,blackWidow2,blackWidow2,blackWidow,1,1,1,1,blackWidow2,none:","1,16046256,15383296,12823692,57,open,acne,nerd,4,nerd,nerd,nerd,1,1,nerd,1,1,none:","0,16769649,16747718,13415514,66,squint,bangs1,4,4,prisoner1,prisoner5,prisoner5,1,1,1,1,1,none:");
   }
   function loadScene()
   {
      var _loc3_ = "POST";
      var _loc4_ = "base.php";
      if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
      {
         _loc3_ = "GET";
         _loc4_ = "base.html";
      }
      var _loc2_ = _root.createEmptyMovieClip("loader_mc",_root.getNextHighestDepth());
      _loc2_.room = "Reality";
      _loc2_.island = _root.island;
      _loc2_.getURL(_loc4_,"_self",_loc3_);
   }
}
