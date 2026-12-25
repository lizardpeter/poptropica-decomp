package game.scenes.virusHunter.shipDemo.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import game.scenes.virusHunter.shared.components.WeaponControl;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shipDemo.nodes.ShooterEnemyNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class ShooterEnemySystem extends GameSystem
   {
      
      private var _creator:EnemyCreator;
      
      public function ShooterEnemySystem(creator:EnemyCreator)
      {
         super(ShooterEnemyNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:ShooterEnemyNode, time:Number) : void
      {
         var targetDistance:Number = NaN;
         if(node.shooter.state == "inactive")
         {
            _creator.releaseEntity(node.entity,false);
            return;
         }
         if(node.damageTarget.damage >= node.damageTarget.maxDamage)
         {
            node.shooter.state = "die";
         }
         var weaponEntity:Entity = node.weaponSlots.active;
         var weaponControl:WeaponControl = weaponEntity.get(WeaponControl);
         if(node.shooter.state == "die")
         {
            _creator.createDelayedEnemyExplosion(node.spatial.x,node.spatial.y,node.entity);
            node.shooter.state = "inactive";
            weaponControl.fire = false;
            node.pointValue._redeem = true;
         }
         else
         {
            targetDistance = GeomUtils.spatialDistance(node.spatial,node.target.target);
            if(targetDistance < node.shooter.attackDistance)
            {
               node.shooter.state = "attack";
               node.motion.maxVelocity.x = node.shooter.baseMaxVelocity;
               node.motion.maxVelocity.y = node.shooter.baseMaxVelocity;
               node.motionControlBase.acceleration = node.shooter.baseAcceleration;
               weaponControl.fire = true;
            }
            else
            {
               node.shooter.state = "aquire";
               node.motion.maxVelocity.x = node.shooter.baseMaxVelocity * 2;
               node.motion.maxVelocity.y = node.shooter.baseMaxVelocity * 2;
               node.motionControlBase.acceleration = node.shooter.baseAcceleration * 2;
               weaponControl.fire = false;
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(ShooterEnemyNode);
         super.removeFromEngine(systemManager);
      }
   }
}

