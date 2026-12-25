class polis.Tribe
{
   var id;
   var jersey;
   var name;
   function Tribe(n, s, clothes)
   {
      this.id = n;
      this.name = s;
      this.jersey = clothes;
   }
   function getId()
   {
      return this.id;
   }
   function getName()
   {
      return this.name;
   }
   function getJersey()
   {
      return this.jersey;
   }
}
