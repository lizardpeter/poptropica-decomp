class game.entities.EntityManager
{
   static var player;
   static var npcs = [];
   static var enemies = [];
   static var destructables = [];
   static var aggroedEnemies = [];
   static var enemiesDestroyed = 0;
   function EntityManager()
   {
      throw new Error("Entity Manager is an abstract class, do not Instantiate!");
   }
   static function SetPlayer($player)
   {
      player = $player;
   }
   static function NewNPC($entity)
   {
      _root.trc("New NPC:" + $entity);
      npcs.push($entity);
      return $entity;
   }
   static function NewEnemy($entity)
   {
      _root.trc("New Enemy:" + $entity);
      enemies.push($entity);
      return $entity;
   }
   static function NewDestructable($object)
   {
      destructables.push($object);
   }
   static function RemoveDestructable($object)
   {
      var _loc1_ = 0;
      while(_loc1_ < destructables.length)
      {
         if($object == destructables[_loc1_])
         {
            destructables.splice(_loc1_,1);
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   static function RemoveEnemy($entity)
   {
      var _loc2_ = 0;
      while(_loc2_ < enemies.length)
      {
         if($entity == enemies[_loc2_])
         {
            enemiesDestroyed++;
            _root.camera.scene.EnemyDestroyed();
            enemies.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function InitEntities($group)
   {
      var _loc1_;
      _loc1_ = 0;
      while(_loc1_ < $group.length)
      {
         $group[_loc1_].Init();
         _loc1_ = _loc1_ + 1;
      }
   }
   static function ActivateGroup($group)
   {
      _root.trc("Group To Activate:" + $group);
      var _loc2_ = 0;
      while(_loc2_ < $group.length)
      {
         $group[_loc2_].Activate();
         _loc2_ = _loc2_ + 1;
      }
   }
   static function NewAggroEnemy($entity)
   {
      aggroedEnemies.push($entity);
      _root.trc("Aggroed Enemies:" + aggroedEnemies);
   }
   static function EnemyByName($name)
   {
      var _loc1_ = 0;
      while(_loc1_ < enemies.length)
      {
         if(enemies[_loc1_].char._name == $name)
         {
            return enemies[_loc1_];
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   static function AggroAttack()
   {
      var _loc1_ = 0;
      while(_loc1_ < aggroedEnemies.length)
      {
         aggroedEnemies[_loc1_].SetState("alert");
         aggroedEnemies[_loc1_].InitAction();
         aggroedEnemies.shift();
         _loc1_ = _loc1_ - 1;
         _loc1_ = _loc1_ + 1;
      }
   }
}
