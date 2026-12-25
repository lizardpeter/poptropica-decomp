class RedBaron extends EnemyPlane
{
   var PARACHUTE_ASSET;
   function RedBaron(scope, asset, position)
   {
      super(scope,asset,position);
      this.PARACHUTE_ASSET = "redBaronParachute";
   }
   function isRedBaron()
   {
      return true;
   }
   function crash()
   {
      super.bailout();
      super.explode();
   }
}
