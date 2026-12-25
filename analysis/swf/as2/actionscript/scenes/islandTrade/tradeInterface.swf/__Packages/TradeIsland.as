class TradeIsland
{
   var comm;
   var crews;
   var curDay;
   var player;
   var ports;
   var products;
   var shipTypes;
   static var Game;
   static var NO_ERR = 0;
   static var ERROR = -1;
   static var NO_GOLD = -2;
   static var NO_SPACE = -3;
   static var NO_CARGO = -4;
   function TradeIsland()
   {
      Game = _global.TradeGame = this;
      this.comm = new TradeCom();
      _root.registerDone = function()
      {
         Game.saveData(true);
      };
   }
   function newTrader()
   {
      var _loc2_ = new Ship(this.shipTypes[0]);
      _loc2_.setCargo([4,2,1,0]);
      this.player = new Trader(0,_loc2_,null);
      this.player.curPort = this.getStartPort();
      this.player.lastPort = this.player.curPort.id;
   }
   function dataReady(td)
   {
      if(td == null || td == undefined)
      {
         this.makeNewGame();
      }
      else
      {
         this.initWithData(td);
      }
      this.player.addEventListener("statsChanged",this);
      if(_root.camera.scene.portID != null)
      {
         this.player.curPort = this.ports[_root.camera.scene.portID];
      }
      _global.gTradeUser.tradeReady(_global.TradeGame);
      var func = _root.navBar.btnSave.onRelease;
      _root.navBar.btnSave.onRelease = function()
      {
         Game.saveData(true);
         func.apply(this);
      };
   }
   function setLife(hp)
   {
      this.player.ship.setLife(hp);
   }
   function addCrew(id, noSave, price)
   {
      if(price == null)
      {
         this.player.addCrew(this.crews[id],0);
      }
      else
      {
         this.player.addCrew(this.crews[id],price);
      }
      if(noSave != true)
      {
         this.saveData(true);
      }
   }
   function statsChanged(e)
   {
      this.saveData(false);
   }
   function makeNewGame()
   {
      this.newTrader();
      this.curDay = 1;
      this.saveData(true);
   }
   function initWithData(td)
   {
      var _loc4_ = this.buildCrew(td.crew_roster);
      this.curDay = td.voyage_days;
      var _loc3_ = new Ship(this.shipTypes[td.ship_id]);
      this.player = new Trader(td.gold,_loc3_,_loc4_);
      _loc3_.setCargo(td.cargo);
      td.initPorts(this.ports);
      this.player.lastPort = td.last_port;
      if(td.current_port != -1)
      {
         this.player.curPort = this.ports[td.current_port];
      }
      if(td.loan)
      {
         this.player.loan = new Loan(td.loan.rate,td.loan.balance,td.loan.days);
      }
   }
   function saveData(db)
   {
      var _loc2_ = new TradeData();
      _loc2_.voyage_days = this.curDay;
      _loc2_.gold = this.player.gold;
      _loc2_.savePorts(this.ports);
      _loc2_.ship_id = this.player.ship.getType().id;
      _loc2_.cargo = this.player.ship.getCargos();
      _loc2_.crew_roster = this.getCrewIds(this.player.getCrew());
      _loc2_.last_port = this.player.lastPort;
      _loc2_.current_port = this.player.curPort.id;
      if(this.player.loan)
      {
         _loc2_.loan = this.player.loan.getVars();
      }
      this.comm.save(_loc2_,db);
   }
   function buildCrew(crewList)
   {
      var _loc4_ = new Array(crewList.length);
      var _loc2_ = crewList.length - 1;
      while(_loc2_ >= 0)
      {
         _loc4_[_loc2_] = this.crews[crewList[_loc2_]];
         _loc2_ = _loc2_ - 1;
      }
      return _loc4_;
   }
   function getCrewIds(crewArray)
   {
      var _loc3_ = new Array(crewArray.length);
      var _loc1_ = crewArray.length - 1;
      while(_loc1_ >= 0)
      {
         _loc3_[_loc1_] = crewArray[_loc1_].id;
         _loc1_ = _loc1_ - 1;
      }
      return _loc3_;
   }
   function doDay()
   {
      if(this.player.curPort.id == this.player.lastPort)
      {
         return false;
      }
      this.curDay = this.curDay + 1;
      this.player.doDay();
      this.player.lastPort = this.player.curPort.id;
      var _loc2_ = this.ports.length - 1;
      while(_loc2_ >= 0)
      {
         this.ports[_loc2_].fluctuate(this.products);
         _loc2_ = _loc2_ - 1;
      }
      this.saveData();
      return true;
   }
   function loadCrew(clip, isLeft)
   {
      if(isLeft == true)
      {
         Crew.LoadCrew(clip,this.player.crew,-60);
      }
      else
      {
         Crew.LoadCrew(clip,this.player.crew,60);
      }
   }
   function getStartPort()
   {
      return this.ports[5];
   }
   function makeShip(id)
   {
      var _loc2_ = this.shipTypes[id];
      return new Ship(_loc2_);
   }
   function getProducts()
   {
      return this.products;
   }
   function getPorts()
   {
      return this.ports;
   }
   static function CommaNum(n)
   {
      var _loc4_ = false;
      if(n == 0)
      {
         return "0";
      }
      if(n < 0)
      {
         _loc4_ = true;
         n = - n;
      }
      var _loc2_ = (n % 10).toString();
      n = Math.floor(n / 10);
      var _loc3_ = 1;
      while(n > 0)
      {
         if(_loc3_ == 3)
         {
            _loc2_ = "," + _loc2_;
            _loc3_ = 1;
         }
         else
         {
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = n % 10 + _loc2_;
         n = Math.floor(n / 10);
      }
      if(_loc4_)
      {
         return "-" + _loc2_;
      }
      return _loc2_;
   }
   static function FixField(f, s, useHTML)
   {
      if(useHTML == true)
      {
         f.htmlText = s;
         s = f.text;
      }
      else
      {
         f.text = s;
      }
      var _loc4_ = new TextFormat();
      _loc4_.font = "Times";
      var _loc2_;
      var _loc1_ = s.length - 1;
      while(_loc1_ >= 0)
      {
         _loc2_ = s.charCodeAt(_loc1_);
         if((_loc2_ < 48 || _loc2_ > 57) && _loc2_ < 65)
         {
            f.setTextFormat(_loc1_,_loc4_);
         }
         _loc1_ = _loc1_ - 1;
      }
   }
   static function Splice(a, i)
   {
      a[i] = a[a.length - 1];
      a.length -= 1;
   }
}
