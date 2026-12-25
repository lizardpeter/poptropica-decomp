class game.entities.EntityManager
{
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
      game.entities.EntityManager.player = $player;
   }
   static function NewNPC($entity)
   {
      _root.trc("New NPC:" + $entity);
      game.entities.EntityManager.npcs.push($entity);
      return $entity;
   }
   static function NewEnemy($entity)
   {
      _root.trc("New Enemy:" + $entity);
      game.entities.EntityManager.enemies.push($entity);
      return $entity;
   }
   static function NewDestructable($object)
   {
      game.entities.EntityManager.destructables.push($object);
   }
   static function RemoveDestructable($object)
   {
      for(var _loc1_ = 0; _loc1_ < game.entities.EntityManager.destructables.length; _loc1_++)
      {
         if($object == game.entities.EntityManager.destructables[_loc1_])
         {
            game.entities.EntityManager.destructables.splice(_loc1_, 1);
         }
      }
   }
   static function RemoveEnemy($entity)
   {
      for(var _loc2_ = 0; _loc2_ < game.entities.EntityManager.enemies.length; _loc2_++)
      {
         if($entity == game.entities.EntityManager.enemies[_loc2_])
         {
            game.entities.EntityManager.enemiesDestroyed++;
            _root.camera.scene.EnemyDestroyed();
            game.entities.EntityManager.enemies.splice(_loc2_, 1);
         }
      }
   }
   static function InitEntities($group)
   {
      var _loc1_ = undefined;
      for(_loc1_ = 0; _loc1_ < $group.length; _loc1_++)
      {
         $group[_loc1_].Init();
      }
   }
   static function ActivateGroup($group)
   {
      _root.trc("Group To Activate:" + $group);
      for(var _loc2_ = 0; _loc2_ < $group.length; _loc2_++)
      {
         $group[_loc2_].Activate();
      }
   }
   static function NewAggroEnemy($entity)
   {
      game.entities.EntityManager.aggroedEnemies.push($entity);
      _root.trc("Aggroed Enemies:" + game.entities.EntityManager.aggroedEnemies);
   }
   static function EnemyByName($name)
   {
      for(var _loc1_ = 0; _loc1_ < game.entities.EntityManager.enemies.length; _loc1_++)
      {
         if(game.entities.EntityManager.enemies[_loc1_].char._name == $name)
         {
            return game.entities.EntityManager.enemies[_loc1_];
         }
      }
   }
   static function AggroAttack()
   {
      for(var _loc1_ = 0; _loc1_ < game.entities.EntityManager.aggroedEnemies.length; _loc1_++)
      {
         game.entities.EntityManager.aggroedEnemies[_loc1_].SetState("alert");
         game.entities.EntityManager.aggroedEnemies[_loc1_].InitAction();
         game.entities.EntityManager.aggroedEnemies.shift();
         _loc1_--;
      }
   }
}
