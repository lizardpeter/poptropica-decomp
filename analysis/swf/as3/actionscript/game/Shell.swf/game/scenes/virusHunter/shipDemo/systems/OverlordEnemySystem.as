package game.scenes.virusHunter.shipDemo.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import game.components.motion.TargetEntity;
   import game.scenes.virusHunter.shared.components.WeaponControl;
   import game.scenes.virusHunter.shared.components.WeaponSlots;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shipDemo.nodes.OverlordEnemyNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class OverlordEnemySystem extends GameSystem
   {
      
      private var _creator:EnemyCreator;
      
      public function OverlordEnemySystem(creator:EnemyCreator)
      {
         super(OverlordEnemyNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:OverlordEnemyNode, time:Number) : void
      {
         var weaponEntity:Entity = null;
         var weaponControl:WeaponControl = null;
         var targetDistance:Number = NaN;
         if(node.overlord.state == "inactive")
         {
            _creator.releaseEntity(node.entity,false);
            return;
         }
         if(node.damageTarget.damage >= node.damageTarget.maxDamage)
         {
            node.overlord.state = "die";
         }
         if(node.overlord.state == "die")
         {
            _creator.createDelayedEnemyExplosion(node.spatial.x,node.spatial.y,node.entity);
            node.overlord.state = "inactive";
            node.pointValue._redeem = true;
         }
         if(node.entity.get(WeaponSlots))
         {
            weaponEntity = node.entity.get(WeaponSlots).active;
            weaponControl = weaponEntity.get(WeaponControl);
            if(node.overlord.state == "attack")
            {
               targetDistance = GeomUtils.spatialDistance(node.spatial,node.entity.get(TargetEntity).target);
               if(targetDistance < node.overlord.attackDistance)
               {
                  weaponControl.fire = true;
               }
               else
               {
                  weaponControl.fire = false;
               }
            }
            else
            {
               weaponControl.fire = false;
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(OverlordEnemyNode);
         super.removeFromEngine(systemManager);
      }
   }
}

