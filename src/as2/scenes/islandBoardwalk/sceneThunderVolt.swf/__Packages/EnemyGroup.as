class EnemyGroup
{
   var _boss = false;
   function EnemyGroup(types, boss) /*: 4 3 2 */
   {
      this._types = types;
      this._boss = boss;
   }
   function get types()
   {
      return this._types;
   }
   function get boss()
   {
      return this._boss;
   }
}
