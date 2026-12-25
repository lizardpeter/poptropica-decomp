class EnemyGroup
{
   var _types;
   var _boss = false;
   function EnemyGroup(types, boss)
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
