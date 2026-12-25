class ShipPane extends MovieClip
{
   var btnBuy;
   var curType;
   var fldCannons;
   var fldCost;
   var fldLife;
   var fldLifeTot;
   var fldName;
   var fldPrice;
   var fldSpace;
   var fldSpeed;
   var fldTradeAmt;
   var id;
   var onRollOut;
   var onRollOver;
   var shipIcon;
   var shipTypes;
   var tradeAmt;
   function ShipPane()
   {
      super();
   }
   function doShow(types, player)
   {
      function clickShip()
      {
         this._parent.showShip(this.id);
      }
      this.shipTypes = types;
      this.btnBuy.onRelease = function()
      {
         this._parent.tryBuy();
      };
      var _loc3_;
      var _loc2_ = 6;
      while(_loc2_ >= 1)
      {
         _loc3_ = this["btnShip" + _loc2_];
         _loc3_.id = _loc2_;
         _loc3_.onRelease = clickShip;
         _loc2_ = _loc2_ - 1;
      }
      if(player.ship != null)
      {
         this.tradeAmt = Math.floor(player.ship.sType.price / 4);
      }
      else
      {
         this.tradeAmt = 0;
      }
      TradeIsland.FixField(this.fldTradeAmt,TradeIsland.CommaNum(this.tradeAmt));
      this.showShip(1);
   }
   function tryBuy()
   {
      var _loc5_ = _global.TradeGame.player;
      var _loc4_;
      this.onRollOver = this.onRollOut = this.empty;
      this._parent.infoBar.btnClose.enabled = false;
      if(this.curType == _loc5_.ship.sType)
      {
         this._parent.doMsg("You already own that ship!",this);
         return undefined;
      }
      _loc4_ = _loc5_.buyShip(this.curType,this.tradeAmt);
      if(_loc4_ == TradeIsland.NO_ERR)
      {
         this._parent.hidePanes();
         _root.camera.scene.boughtShip();
         return undefined;
      }
      if(_loc4_ == TradeIsland.NO_GOLD)
      {
         this._parent.doMsg("You cannot afford this ship.",this);
      }
      else if(_loc4_ == TradeIsland.NO_SPACE)
      {
         this._parent.doMsg("Your cargo won\'t fit on this ship. Sell your cargo and come back later.",this);
      }
      else
      {
         this._parent.doMsg("Ship could not be purchased.",this);
      }
   }
   function msgDone()
   {
      delete this.onRollOver;
      delete this.onRollOut;
      this._parent.infoBar.btnClose.enabled = true;
   }
   function empty()
   {
   }
   function showShip(id)
   {
      var _loc2_ = this.shipTypes[id];
      this.fldName.text = _loc2_.name;
      TradeIsland.FixField(this.fldPrice,TradeIsland.CommaNum(_loc2_.price));
      TradeIsland.FixField(this.fldCost,TradeIsland.CommaNum(_loc2_.price - this.tradeAmt));
      this.fldLife.text = this.fldLifeTot.text = _loc2_.life.toString();
      this.fldCannons.text = _loc2_.cannons.toString();
      this.fldSpeed.text = _loc2_.sailSpeed.toString();
      this.fldSpace.text = _loc2_.cargoSpace.toString();
      this.shipIcon.gotoAndStop(id);
      this.curType = _loc2_;
   }
}
