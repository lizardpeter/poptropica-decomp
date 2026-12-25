class Trader
{
   var crew;
   var curPort;
   var dispatchEvent;
   var gold;
   var loan;
   var ship;
   static var EVT_STR = "statsChanged";
   function Trader(myGold, myShip, myCrew)
   {
      mx.events.EventDispatcher.initialize(this);
      this.gold = myGold;
      this.ship = myShip;
      if(myCrew != null)
      {
         this.setCrew(myCrew);
      }
      else
      {
         this.crew = new Array();
      }
   }
   function doDay()
   {
      this.loan.compute();
   }
   function setPort(n)
   {
      this.curPort = TradeIsland.Game.ports[n];
      TradeIsland.Game.saveData();
   }
   function setLoan(l)
   {
      var _loc3_ = l.balance;
      this.loan = l;
      this.gold += _loc3_;
      this.dispatchEvent({type:EVT_STR});
      var _loc4_ = 0;
      while(_loc3_ >= 1)
      {
         _loc3_ /= 10;
         _loc4_ = _loc4_ + 1;
      }
      _root.trackCampaign("","SkullduggeryEvent","GotLoan",_loc4_ + " figures");
   }
   function buyShip(type, tradeAmt)
   {
      if(this.gold + tradeAmt < type.price)
      {
         return TradeIsland.NO_GOLD;
      }
      var _loc4_ = new Ship(type);
      _loc4_.applyCrew(this.crew);
      if(_loc4_.setCargo(this.ship.getCargos()) != TradeIsland.NO_ERR)
      {
         return TradeIsland.NO_SPACE;
      }
      this.gold += tradeAmt - type.price;
      this.ship = _loc4_;
      this.dispatchEvent({type:EVT_STR});
      _global.TradeGame.saveData(true);
      _root.trackCampaign("","SkullduggeryEvent","BoughtShip",type.id);
      return TradeIsland.NO_ERR;
   }
   function setCrew(newCrew)
   {
      this.crew = newCrew;
      this.ship.applyCrew(newCrew);
   }
   function addCrew(c, price)
   {
      if(this.gold < price)
      {
         return false;
      }
      this.gold -= price;
      this.ship.addCrew(c);
      this.crew.push(c);
      this.dispatchEvent({type:EVT_STR});
      _root.trackCampaign("","SkullduggeryEvent","HiredCrew",c.id);
      return true;
   }
   function hasCrew(id)
   {
      var _loc2_ = this.crew.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.crew[_loc2_].id == id)
         {
            return true;
         }
         _loc2_ = _loc2_ - 1;
      }
      return false;
   }
   function sellCargo(type, amount)
   {
      var _loc2_ = this.curPort.getPrice(type,amount);
      if(_loc2_ == TradeIsland.ERROR)
      {
         return _loc2_;
      }
      var _loc3_ = this.ship.freeCargo(type,amount);
      if(_loc3_ != TradeIsland.NO_ERR)
      {
         return _loc3_;
      }
      this.gold += _loc2_;
      this.dispatchEvent({type:EVT_STR});
      return TradeIsland.NO_ERR;
   }
   function getCrew()
   {
      return this.crew;
   }
   function buyCargo(type, amount)
   {
      var _loc2_ = this.curPort.getPrice(type,amount);
      if(_loc2_ == TradeIsland.ERROR)
      {
         return _loc2_;
      }
      if(_loc2_ > this.gold)
      {
         return TradeIsland.NO_GOLD;
      }
      var _loc3_ = this.ship.loadCargo(type,amount);
      if(_loc3_ != TradeIsland.NO_ERR)
      {
         return _loc3_;
      }
      this.gold -= _loc2_;
      this.dispatchEvent({type:EVT_STR});
      return TradeIsland.NO_ERR;
   }
   function canPayLoan()
   {
      if(this.loan == null || this.gold < this.loan.balance)
      {
         return false;
      }
      return true;
   }
   function repayLoan()
   {
      if(this.gold < this.loan.balance)
      {
         return undefined;
      }
      this.gold -= this.loan.balance;
      delete this.loan;
      this.dispatchEvent({type:EVT_STR});
      TradeIsland.Game.saveData();
   }
   function shipDied()
   {
      this.gold -= Math.ceil(this.gold / 10);
      var _loc2_ = (10 + 10 * Math.random()) / 100;
      this.ship.loseCargo(_loc2_);
      this.dispatchEvent({type:EVT_STR});
   }
   function getSalvage(level)
   {
      if(level > 6)
      {
         this.gold += Math.ceil(Math.pow(level - 6,1.5) * (1000 + 500 * Math.random()));
      }
      else
      {
         this.gold += Math.ceil(50 + 250 * Math.random());
      }
      if(this.ship.winCargo(level) == false)
      {
         this.dispatchEvent({type:"noCargoSpace"});
      }
      this.dispatchEvent({type:EVT_STR});
   }
   function getCargoValue()
   {
      if(this.curPort != null)
      {
         return this.curPort.getValue(this.ship.cargos);
      }
      return TradeIsland.Game.getStartPort().getValue(this.ship.cargos);
   }
}
