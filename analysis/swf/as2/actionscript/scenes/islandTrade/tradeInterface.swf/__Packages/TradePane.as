class TradePane extends MovieClip
{
   var curPrice;
   var curProd;
   var id;
   var prices;
   var tradeBox;
   var tradeMode;
   static var BUY = 1;
   static var SELL = 2;
   function TradePane()
   {
      super();
   }
   function init(port)
   {
      function buyClick()
      {
         var _loc3_ = this._parent;
         _loc3_.tradeMode = BUY;
         _loc3_.curProd = _global.TradeGame.products[this.id];
         _loc3_.showTrade();
      }
      function sellClick()
      {
         var _loc3_ = this._parent;
         _loc3_.tradeMode = SELL;
         _loc3_.curProd = _global.TradeGame.products[this.id];
         _loc3_.showTrade();
      }
      this.prices = port.getPrices();
      var _loc3_ = this.prices.length - 1;
      while(_loc3_ >= 0)
      {
         if(this.prices[_loc3_] < 0)
         {
            this["box" + _loc3_]._alpha = 50;
            this["btnBuy" + _loc3_]._visible = this["btnSell" + _loc3_]._visible = false;
            this["fldPrice" + _loc3_].text = 0;
         }
         else
         {
            this["btnBuy" + _loc3_].onRelease = buyClick;
            this["btnSell" + _loc3_].onRelease = sellClick;
            this["btnBuy" + _loc3_].id = this["btnSell" + _loc3_].id = _loc3_;
            this["fldPrice" + _loc3_].text = this.prices[_loc3_];
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function showTrade()
   {
      if(this.tradeBox == null)
      {
         this.makeTradeBox();
      }
      this.tradeBox._visible = true;
      if(this.tradeMode == BUY)
      {
         this.tradeBox.fldMax.text = "Buy the Max";
         TradeIsland.FixField(this.tradeBox.fldMsg,"Units to Buy:");
         TradeIsland.FixField(this.tradeBox.fldPay,"Total Cost:");
      }
      else
      {
         this.tradeBox.fldMax.text = "Sell the Max";
         TradeIsland.FixField(this.tradeBox.fldMsg,"Units to Sell:");
         TradeIsland.FixField(this.tradeBox.fldPay,"Total Profit:");
      }
      this.tradeBox.fldProduct.text = this.curProd.name;
      this.curPrice = this.tradeBox.fldPrice.text = this.prices[this.curProd.id];
      this.tradeBox.fldError.text = this.tradeBox.fldAmt.text = this.tradeBox.fldCost.text = "";
      this.tradeBox.fldAmt.restrict = "0123456789";
   }
   function makeTradeBox()
   {
      var me = this;
      this.tradeBox = this.attachMovie("TradeBox","tbox",10);
      this.tradeBox.btnOk.onRelease = function()
      {
         me.tryTrade();
      };
      this.tradeBox.btnClose.onRelease = function()
      {
         me.tradeBox._visible = false;
      };
      this.tradeBox.btnMax.onRelease = function()
      {
         me.doMax();
      };
      this.tradeBox.fldAmt.addListener(this);
   }
   function tryTrade()
   {
      var _loc4_ = Number(this.tradeBox.fldAmt.text);
      if(isNaN(_loc4_))
      {
         this.doError(TradeIsland.ERROR);
         this.tradeBox.fldAmt.text = 0;
         return undefined;
      }
      var _loc3_ = TradeIsland.NO_ERR;
      if(this.tradeMode == BUY)
      {
         _loc3_ = _global.TradeGame.player.buyCargo(this.curProd.id,_loc4_);
      }
      else
      {
         _loc3_ = _global.TradeGame.player.sellCargo(this.curProd.id,_loc4_);
      }
      if(_loc3_ == TradeIsland.NO_ERR)
      {
         this.tradeBox._visible = false;
      }
      else
      {
         this.doError(_loc3_);
      }
   }
   function doError(id)
   {
      if(id == TradeIsland.ERROR)
      {
         TradeIsland.FixField(this.tradeBox.fldError,"You can\'t trade that amount!");
      }
      else if(id == TradeIsland.NO_GOLD)
      {
         TradeIsland.FixField(this.tradeBox.fldError,"You do not have enough gold.");
      }
      else if(id == TradeIsland.NO_SPACE)
      {
         TradeIsland.FixField(this.tradeBox.fldError,"There isn\'t enough space on the boat.");
      }
      else if(id == TradeIsland.NO_CARGO)
      {
         TradeIsland.FixField(this.tradeBox.fldError,"You don\'t have that much cargo.");
      }
   }
   function doMax()
   {
      var _loc3_;
      var _loc4_;
      var _loc5_;
      if(this.tradeMode == BUY)
      {
         _loc4_ = _global.TradeGame.player.ship.getSpace();
         _loc5_ = Math.floor(_global.TradeGame.player.gold / this.curPrice);
         _loc3_ = Math.min(_loc4_,_loc5_);
         this.tradeBox.fldAmt.text = _loc3_;
      }
      else
      {
         _loc3_ = _global.TradeGame.player.ship.getCargoType(this.curProd.id);
         this.tradeBox.fldAmt.text = _loc3_;
      }
      TradeIsland.FixField(this.tradeBox.fldCost,TradeIsland.CommaNum(_loc3_ * this.curPrice));
   }
   function onChanged()
   {
      var _loc2_ = Number(this.tradeBox.fldAmt.text);
      if(isNaN(_loc2_) == true)
      {
         _loc2_ = 0;
      }
      TradeIsland.FixField(this.tradeBox.fldCost,TradeIsland.CommaNum(_loc2_ * this.curPrice));
   }
}
