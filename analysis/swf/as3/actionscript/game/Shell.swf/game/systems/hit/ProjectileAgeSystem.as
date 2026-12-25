package game.systems.hit
{
   import ash.core.Engine;
   import game.components.hit.Projectile;
   import game.creators.motion.ProjectileCreator;
   import game.nodes.hit.ProjectileNode;
   import game.systems.GameSystem;
   
   public class ProjectileAgeSystem extends GameSystem
   {
      
      private var _creator:ProjectileCreator;
      
      public function ProjectileAgeSystem(param1:ProjectileCreator)
      {
         super(ProjectileNode,updateNode);
         _creator = param1;
      }
      
      private function updateNode(param1:ProjectileNode, param2:Number) : void
      {
         var _loc3_:Projectile = param1.projectile;
         _loc3_.lifespan -= param2;
         if(_loc3_.lifespan <= 0)
         {
            if(param1.spatial.scale <= 0)
            {
               _creator.releaseEntity(param1.entity);
            }
            else
            {
               param1.spatial.scale -= 0.1;
            }
         }
         else if(param1.projectile.spin != 0)
         {
            param1.motion.rotation += param1.projectile.spin;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ProjectileNode);
         super.removeFromEngine(param1);
      }
   }
}

