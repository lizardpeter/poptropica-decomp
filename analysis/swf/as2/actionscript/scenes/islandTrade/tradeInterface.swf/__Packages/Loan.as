class Loan
{
   var balance;
   var days;
   var pct;
   var rate;
   function Loan(_rate, amt, t)
   {
      this.rate = _rate;
      this.pct = this.rate / 100;
      this.balance = amt;
      this.days = t;
   }
   function compute()
   {
      if(this.days >= 0)
      {
         this.days = this.days - 1;
         this.balance += Math.ceil(this.pct * this.balance);
      }
   }
   function getVars()
   {
      var _loc2_ = new Object();
      _loc2_.rate = this.rate.valueOf();
      _loc2_.balance = this.balance.valueOf();
      _loc2_.days = this.days.valueOf();
      return _loc2_;
   }
}
