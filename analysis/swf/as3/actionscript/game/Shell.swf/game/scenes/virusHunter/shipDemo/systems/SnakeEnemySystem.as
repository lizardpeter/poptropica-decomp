package game.scenes.virusHunter.shipDemo.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import game.components.motion.TargetEntity;
   import game.scenes.virusHunter.shared.components.WeaponControl;
   import game.scenes.virusHunter.shared.components.WeaponSlots;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shipDemo.components.SnakeEnemy;
   import game.scenes.virusHunter.shipDemo.nodes.SnakeEnemyNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class SnakeEnemySystem extends GameSystem
   {
      
      private var _creator:EnemyCreator;
      
      public function SnakeEnemySystem(creator:EnemyCreator)
      {
         super(SnakeEnemyNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:SnakeEnemyNode, time:Number) : void
      {
         var nextSnake:SnakeEnemy = null;
         var targetDistance:Number = NaN;
         var weaponEntity:Entity = null;
         var weaponControl:WeaponControl = null;
         if(node.snake.state == "inactive")
         {
            _creator.releaseEntity(node.entity,false);
            return;
         }
         if(node.snake.state == "waitingToDie")
         {
            node.snake.deathWait -= time;
            if(node.snake.deathWait > 0)
            {
               return;
            }
            node.snake.state = "die";
         }
         if(node.damageTarget.damage >= node.damageTarget.maxDamage)
         {
            node.snake.state = "die";
         }
         if(node.snake.state == "die")
         {
            if(node.snake.next != null)
            {
               nextSnake = node.snake.next.get(SnakeEnemy);
               if(nextSnake)
               {
                  nextSnake.state = "waitingToDie";
               }
            }
            _creator.createDelayedEnemyExplosion(node.spatial.x,node.spatial.y,node.entity);
            node.enemyGroup.remaining--;
            node.snake.state = "inactive";
            node.pointValue._redeem = true;
         }
         else if(node.snake.state == "attack")
         {
            targetDistance = GeomUtils.spatialDistance(node.spatial,node.entity.get(TargetEntity).target);
            weaponEntity = node.entity.get(WeaponSlots).active;
            weaponControl = weaponEntity.get(WeaponControl);
            if(targetDistance < node.snake.attackDistance)
            {
               weaponControl.fire = true;
            }
            else
            {
               weaponControl.fire = false;
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SnakeEnemyNode);
         super.removeFromEngine(systemManager);
      }
   }
}

