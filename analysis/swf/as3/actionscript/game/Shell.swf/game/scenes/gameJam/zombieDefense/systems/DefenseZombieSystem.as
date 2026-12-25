package game.scenes.gameJam.zombieDefense.systems
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.geom.Point;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Dizzy;
   import game.scenes.gameJam.zombieDefense.components.DefenseZombie;
   import game.scenes.gameJam.zombieDefense.nodes.DefenseZombieNode;
   import game.systems.GameSystem;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   
   public class DefenseZombieSystem extends GameSystem
   {
      
      public static const DEAD:String = "dead";
      
      public static const REACHED:String = "reached";
      
      public static const HIT:String = "hit";
      
      public static const RECOVER:String = "recover";
      
      public function DefenseZombieSystem()
      {
         super(DefenseZombieNode,updateNode,addNode);
         super._defaultPriority = 3;
      }
      
      public function addNode(node:DefenseZombieNode) : void
      {
      }
      
      public function updateNode(node:DefenseZombieNode, time:Number) : void
      {
         var targ:Point = null;
         if(node.zombie.active)
         {
            if(node.zombie.health > 0)
            {
               node.zombie.effectTimer += time;
               if(node.zombie.effectTimer > node.zombie.effectDuration)
               {
                  node.zombie.effectTimer = 0;
                  if(node.zombie.statusEffect != "none")
                  {
                     trace("EFFECT: Expired:" + node.zombie.statusEffect);
                     if(node.zombie.statusEffect == "stun" || node.zombie.statusEffect == "knockBack")
                     {
                        targ = node.zombie.path[node.zombie.pathIndex];
                        CharUtils.moveToTarget(node.entity,targ.x,targ.y,false,Command.create(dispatchRecover));
                     }
                     node.zombie.statusEffect = "none";
                     node.zombie.effectDuration = 0;
                  }
               }
               switch(node.zombie.statusEffect)
               {
                  case "knockBack":
                     trace("EFFECT: KNOCKBACK APPLIED:" + node.zombie.effectDuration);
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxAirVelocityX = 300;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityX = 200;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityY = 300;
                     MotionUtils.zeroMotion(node.entity);
                     node.motion.velocity = new Point(750,-200);
                     break;
                  case "slow":
                     trace("EFFECT: SLOW APPLIED:" + node.zombie.effectDuration);
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxAirVelocityX = 150;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityX = 150;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityY = 150;
                     break;
                  case "stun":
                     trace("EFFECT: STUN APPLIED:" + node.zombie.effectDuration);
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxAirVelocityX = 0;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityX = 0;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityY = 0;
                     CharUtils.setAnim(node.entity,Dizzy);
                     MotionUtils.zeroMotion(node.entity);
                     break;
                  default:
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxAirVelocityX = 300;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityX = 200;
                     CharacterMotionControl(node.entity.get(CharacterMotionControl)).maxVelocityY = 300;
               }
            }
            else
            {
               node.zombie.active = false;
               node.zombie.health = -1;
               node.zombie.stateChanged.dispatch(node.entity,"dead");
               node.zombie.effectDuration = 0;
               node.zombie.statusEffect = "none";
            }
         }
      }
      
      private function dispatchRecover(zombie:Entity) : void
      {
         var zom:DefenseZombie = zombie.get(DefenseZombie);
         zom.stateChanged.dispatch(zombie,"recover");
      }
   }
}

