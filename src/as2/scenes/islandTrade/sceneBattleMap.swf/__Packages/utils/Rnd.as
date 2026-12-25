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
      return utils.Rnd.rand() * (max - min) + min;
   }
   static function bool(chance)
   {
      return utils.Rnd.rand() < chance;
   }
   static function sign(chance)
   {
      return utils.Rnd.rand() < chance ? 1 : -1;
   }
   static function bit(chance)
   {
      return utils.Rnd.rand() < chance ? 1 : 0;
   }
   static function integer(min, max) /*: 3 2 1 */
   {
      if(max == undefined)
      {
         max = min;
         min = 0;
      }
      return Math.floor(utils.Rnd.float(min, max));
   }
}
