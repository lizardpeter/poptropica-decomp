class code.AppleBobbing.utils.RandomGenerator
{
   function RandomGenerator()
   {
   }
   static function randomInteger(lowNumber, highNumber)
   {
      return Math.floor(Math.random() * (1 + highNumber - lowNumber)) + lowNumber;
   }
}
