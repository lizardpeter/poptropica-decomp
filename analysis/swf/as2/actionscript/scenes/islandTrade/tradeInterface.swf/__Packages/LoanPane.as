class LoanPane extends MovieClip
{
   var btnAccept;
   var btnCancel;
   var fldAmt;
   var fldDue;
   var fldMax;
   var fldRate;
   var max_loan;
   var rate;
   function LoanPane()
   {
      super();
   }
   function init(player)
   {
      this.max_loan = player.getCargoValue() + player.gold;
      this.rate = 5;
      this.fldMax.text = this.max_loan.toString();
      this.fldAmt.restrict = "0123456789";
      TradeIsland.FixField(this.fldRate,this.rate + "%");
      this.fldDue.text = "20 Days";
      this.btnCancel.onRelease = function()
      {
         this._parent._parent.hidePanes();
      };
      this.btnAccept.onRelease = function()
      {
         this._parent.tryLoan();
      };
   }
   function tryLoan()
   {
      var _loc3_ = Number(this.fldAmt.text);
      if(isNaN(_loc3_) || _loc3_ > this.max_loan)
      {
         this._parent.doMsg("You can\'t get a loan for that amount!");
         return null;
      }
      _global.TradeGame.player.setLoan(new Loan(this.rate,_loc3_,20));
      this._parent.hidePanes();
   }
}
