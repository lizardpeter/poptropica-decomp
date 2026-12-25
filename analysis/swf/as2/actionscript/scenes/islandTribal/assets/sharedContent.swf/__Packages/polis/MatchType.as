class polis.MatchType
{
   var id;
   var instName;
   var invertScore;
   var maxScore;
   var minScore;
   var name;
   var rounding;
   var unitType;
   function MatchType(n, nameStr, max, min, unit, round)
   {
      this.maxScore = max;
      this.minScore = min;
      this.id = n;
      this.name = nameStr;
      if(unit == null)
      {
         this.unitType = "m";
      }
      else
      {
         this.unitType = unit;
      }
      if(round == null)
      {
         this.rounding = 1;
      }
      else
      {
         this.rounding = round;
      }
      this.instName = nameStr.charAt(0).toLowerCase() + nameStr.slice(1).split(" ").join("");
   }
   function isBetter(s1, s2)
   {
      if(this.invertScore == true)
      {
         if(s1 < s2)
         {
            return true;
         }
         return false;
      }
      if(s1 > s2)
      {
         return true;
      }
      return false;
   }
   function scoreDown(s)
   {
      if(this.invertScore == true)
      {
         if(s + this.rounding > this.maxScore)
         {
            return this.maxScore;
         }
         return s + this.rounding;
      }
      if(s - this.rounding < this.minScore)
      {
         return this.minScore;
      }
      return s - this.rounding;
   }
   function roundScore(s)
   {
      return Math.round(s / this.rounding) * this.rounding;
   }
   function getRandScore(skill)
   {
      var _loc2_ = this.maxScore - (this.maxScore - this.minScore) * Math.random() * (1 - skill / 100);
      return Math.round(_loc2_ / this.rounding) * this.rounding;
   }
}
