class polis.Tribe
{
   function Tribe(n, s, clothes) /*: 5 4 2 3 */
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
