class TradePort
{
   function TradePort(n, str, prods) /*: 5 3 2 4 */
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
      var _loc3_ = undefined;
      for(var _loc2_ = this.prices.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.prices[_loc2_] < 0)
         {
         }
         else
         {
            _loc3_ = products[_loc2_].flux * (-1 + 2 * Math.random());
            this.prices[_loc2_] = Math.ceil(this.prices[_loc2_] * (1 + _loc3_));
         }
      }
   }
   function getValue(cargo)
   {
      var _loc3_ = 0;
      for(var _loc2_ = this.prices.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.prices[_loc2_] < 0)
         {
         }
         else
         {
            _loc3_ += cargo[_loc2_] * this.prices[_loc2_];
         }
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
