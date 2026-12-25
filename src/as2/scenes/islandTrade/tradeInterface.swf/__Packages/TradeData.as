class TradeData extends Object
{
   function TradeData()
   {
      super();
   }
   function savePorts(ports)
   {
      var _loc4_ = new Array(ports.length);
      for(var _loc2_ = ports.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc4_[_loc2_] = ports[_loc2_].getPrices();
      }
      this.port_prices = _loc4_;
   }
   function initPorts(ports)
   {
      if(this.port_prices == null)
      {
         return;
      }
      for(var _loc2_ = ports.length - 1; _loc2_ >= 0; _loc2_--)
      {
         ports[_loc2_].setPrices(this.port_prices[_loc2_]);
      }
   }
   function clone()
   {
      var _loc2_ = new TradeData();
      _loc2_.cargo = this.cargo.concat();
      _loc2_.crew_roster = this.crew_roster.concat();
      _loc2_.current_port = this.current_port.valueOf();
      _loc2_.gold = this.gold.valueOf();
      _loc2_.insurance = this.insurance.valueOf();
      _loc2_.last_port = this.last_port.valueOf();
      _loc2_.level = this.level.valueOf();
      _loc2_.loan = this.loan.valueOf();
      _loc2_.loc = this.loc.concat();
      _loc2_.port_prices = this.port_prices.concat();
      _loc2_.ship_id = this.ship_id.valueOf();
      _loc2_.voyage_days = this.voyage_days.valueOf();
      return _loc2_;
   }
}
