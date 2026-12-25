class TradePort
{
   var id;
   var name;
   var prices;
   function TradePort(n, str, prods)
   {
      this.name = str;
      this.id = n;
      this.prices = prods;
   }
   function getPrice(type, amt)
   {
      if(this.prices[type] < 0)
      {
         return TradeIsland.ERROR;
      }
      return amt * this.prices[type];
   }
   function fluctuate(products)
   {
      var _loc3_;
      var _loc2_ = this.prices.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.prices[_loc2_] >= 0)
         {
            _loc3_ = products[_loc2_].flux * (-1 + 2 * Math.random());
            this.prices[_loc2_] = Math.ceil(this.prices[_loc2_] * (1 + _loc3_));
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function getValue(cargo)
   {
      var _loc3_ = 0;
      var _loc2_ = this.prices.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.prices[_loc2_] >= 0)
         {
            _loc3_ += cargo[_loc2_] * this.prices[_loc2_];
         }
         _loc2_ = _loc2_ - 1;
      }
      return _loc3_;
   }
   function getPrices()
   {
      return this.prices;
   }
   function setPrices(p)
   {
      this.prices = p;
   }
}
