class game.objects.GameObject
{
   var mc;
   var eObject = {};
   function GameObject($mc)
   {
      this.mc = $mc;
      this.eObject.mc = $mc;
   }
   function GetMC()
   {
      return this.mc;
   }
   function GetEObject()
   {
      return this.eObject;
   }
}
