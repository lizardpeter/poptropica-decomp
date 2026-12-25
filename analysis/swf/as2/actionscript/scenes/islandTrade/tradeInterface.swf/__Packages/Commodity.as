class Commodity
{
   var id;
   var name;
   var flux = 0.15;
   function Commodity(n, str)
   {
      this.name = str;
      this.id = n;
   }
   function getName()
   {
      return this.name;
   }
}
