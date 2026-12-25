class ShipType
{
   var cargoSpace;
   var id;
   var name;
   var autoHeal = false;
   function ShipType(n, s, space)
   {
      this.id = n;
      this.name = s;
      this.cargoSpace = space;
   }
}
