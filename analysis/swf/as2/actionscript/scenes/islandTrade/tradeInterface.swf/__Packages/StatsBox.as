class StatsBox extends MovieClip
{
   var btnClose;
   var btnHelp;
   var fldCannons;
   var fldCargo;
   var fldCargoTot;
   var fldDue;
   var fldGold;
   var fldLife;
   var fldLoan;
   var fldRate;
   var fldShip;
   var fldSpeed;
   var shipIcon;
   function StatsBox()
   {
      super();
   }
   function init(island)
   {
      this.shipIcon.stop();
      this.btnClose.onRelease = function()
      {
         this._parent._visible = false;
         TradeMask.DoHide();
      };
      this.btnHelp.onRelease = function()
      {
         this._parent._visible = false;
         this._parent._parent.showHelp();
         TradeMask.DoHide();
      };
   }
   function doShow(p)
   {
      TradeMask.DoShow();
      this.doDisplay(p);
      this._visible = true;
   }
   function doDisplay(p)
   {
      var _loc5_ = p.ship;
      var _loc3_ = _loc5_.getCargos();
      var _loc6_ = 0;
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         this["fldCargo" + _loc2_].text = _loc3_[_loc2_];
         _loc6_ += _loc3_[_loc2_];
         _loc2_ = _loc2_ - 1;
      }
      this.fldCargoTot.text = _loc6_.toString();
      var _loc8_;
      if(p.loan != null)
      {
         TradeIsland.FixField(this.fldLoan,TradeIsland.CommaNum(p.loan.balance));
         _loc8_ = p.loan.days;
         if(_loc8_ < 0)
         {
            TradeIsland.FixField(this.fldDue,"Past Due!");
         }
         else
         {
            this.fldDue.text = _loc8_ + " Days";
         }
         TradeIsland.FixField(this.fldRate,p.loan.rate + "%");
      }
      else
      {
         this.fldLoan.text = "None";
      }
      var _loc4_ = p.crew;
      _loc2_ = _loc4_.length - 1;
      while(_loc2_ >= 0)
      {
         this["fldCrew" + _loc2_].text = _loc4_[_loc2_].name;
         TradeIsland.FixField(this["fldCrew" + _loc2_],_loc4_[_loc2_].name);
         _loc2_ = _loc2_ - 1;
      }
      this.shipIcon.gotoAndStop(_loc5_.sType.id + 1);
      TradeIsland.FixField(this.fldGold,TradeIsland.CommaNum(p.gold));
      TradeIsland.FixField(this.fldLife,Math.ceil(_loc5_.life) + " / " + _loc5_.sType.life);
      this.fldShip.text = _loc5_.sType.name;
      this.fldCannons.text = _loc5_.cannons.toString();
      this.fldSpeed.text = _loc5_.sailSpeed + " Knots";
      var _loc9_ = _loc5_.getSpace() + _loc6_;
      TradeIsland.FixField(this.fldCargo,this.fldCargoTot.text + " / " + _loc9_);
   }
}
