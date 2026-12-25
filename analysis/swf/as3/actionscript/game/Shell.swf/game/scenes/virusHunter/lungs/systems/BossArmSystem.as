package game.scenes.virusHunter.lungs.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.util.Command;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.lungs.nodes.BossArmNode;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.util.GeomUtils;
   import game.util.Utils;
   
   public class BossArmSystem extends ListIteratingSystem
   {
      
      private var elapsedTime:Number = 0;
      
      private var waitTime:Number = Utils.randNumInRange(5,10);
      
      private var resetPoint:Point = new Point(0,150);
      
      public function BossArmSystem()
      {
         super(BossArmNode,updateNode);
      }
      
      private function updateNode(node:BossArmNode, time:Number) : void
      {
         var degrees:Number = NaN;
         var boss:Entity = null;
         var audio:Audio = null;
         var array:Array = null;
         var damage:Entity = null;
         var display:Display = null;
         var timeline:Timeline = null;
         var enemySpawn:EnemySpawn = null;
         var x:uint = 0;
         var entity:Entity = null;
         switch(node.state.state)
         {
            case "attack_move_state":
            case "attack_state":
               break;
            default:
               return;
         }
         if(!node.arm.isActive)
         {
            return;
         }
         degrees = GeomUtils.degreesBetween(node.spatial.x,node.spatial.y,node.followTarget.target.x,node.followTarget.target.y);
         node.spatial.rotation = degrees - 90;
         if(node.damageTarget.isHit)
         {
            node.damageTarget.isHit = false;
            boss = this.group.getEntityById("boss");
            audio = boss.get(Audio);
            if(node.damageTarget.damage < node.damageTarget.maxDamage)
            {
               array = [1,4,6];
               audio.play("effects/flesh_impact_0" + array[Utils.randInRange(0,array.length - 1)] + ".mp3");
               damage = this.group.getEntityById("arm" + (node.state.currentIndex + 1) + "damage");
               display = damage.get(Display);
               if(!display.visible)
               {
                  display.visible = true;
                  timeline = damage.get(Timeline);
                  timeline.gotoAndPlay("start");
                  timeline.handleLabel("end",Command.create(handleEnd,timeline,display));
               }
            }
            else if(!node.damageTarget.isTriggered)
            {
               node.damageTarget.isTriggered = true;
               this.group.removeEntity(this.group.getEntityById("claw" + (node.state.currentIndex + 1)));
               enemySpawn = boss.get(EnemySpawn);
               enemySpawn.rate = 1;
               enemySpawn.max++;
               enemySpawn.ignoreOffScreenSleep = true;
               audio.play("effects/flesh_impact_05.mp3");
               node.state.remainingSides.remove(node.state.currentIndex);
               node.state.state = "hurt_state";
               for(x = 1; x <= 6; )
               {
                  entity = this.group.getEntityById("segment" + (node.state.currentIndex + 1) + x);
                  if(entity)
                  {
                     this.group.removeEntity(entity);
                  }
                  x++;
               }
            }
         }
      }
      
      private function handleEnd(timeline:Timeline, display:Display) : void
      {
         timeline.stop();
         display.visible = false;
      }
   }
}

