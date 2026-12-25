class RedBaron extends EnemyPlane
{
   function RedBaron(scope, asset, position) /*: 6 5 4 3 */
   {
      super(scope, asset, position);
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
