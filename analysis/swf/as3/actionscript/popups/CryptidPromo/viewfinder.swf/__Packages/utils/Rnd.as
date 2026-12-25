class utils.Rnd
{
   function Rnd(seed)
   {
   }
   static function rand()
   {
      return Math.random();
   }
   static function float(min, max)
   {
      if(max == undefined)
      {
         max = min;
         min = 0;
      }
      return rand() * (max - min) + min;
   }
   static function bool(chance)
   {
      return rand() < chance;
   }
   static function sign(chance)
   {
      return rand() >= chance ? -1 : 1;
   }
   static function bit(chance)
   {
      return rand() >= chance ? 0 : 1;
   }
   static function integer(min, max)
   {
      if(max == undefined)
      {
         max = min;
         min = 0;
      }
      return Math.floor(float(min,max));
   }
}
