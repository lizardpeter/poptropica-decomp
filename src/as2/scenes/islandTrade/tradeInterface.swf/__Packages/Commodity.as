class Commodity
{
   var flux = 0.15;
   function Commodity(n, str) /*: 4 3 2 */
   {
      this.name = str;
      this.id = n;
   }
   function getName()
   {
      return this.name;
   }
}
