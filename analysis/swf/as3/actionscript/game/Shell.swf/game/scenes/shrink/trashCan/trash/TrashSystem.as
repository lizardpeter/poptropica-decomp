package game.scenes.shrink.trashCan.trash
{
   import ash.core.Entity;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.components.hit.Wall;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   import org.osflash.signals.Signal;
   
   public class TrashSystem extends GameSystem
   {
      
      public var squash:Signal = new Signal(Entity,Entity);
      
      public function TrashSystem()
      {
         super(TrashNode,updateNode);
      }
      
      public function updateNode(node:TrashNode, time:Number) : void
      {
         var player:Entity = null;
         var display:DisplayObject = null;
         var localPos:Point = null;
         var shakeMotion:WaveMotion = null;
         var data:WaveMotionData = null;
         if(!node.hit.isHit)
         {
            if(!node.trash.falling && !node.trash.shaking)
            {
               shake(node);
            }
            else if(node.trash.shaking)
            {
               node.trash.time -= time;
               if(node.trash.time <= 0)
               {
                  drop(node);
               }
               else if(!PlatformUtils.isMobileOS)
               {
                  node.shake.data[0].magnitude = node.trash.time / node.trash.shakeTime * node.trash.shakeIntensity;
               }
            }
         }
         else
         {
            if(node.trash.falling)
            {
               player = group.getEntityById("player");
               display = EntityUtils.getDisplayObject(player);
               localPos = DisplayUtils.localToLocal(display,display.stage);
               group.shellApi.triggerEvent("trash_land");
               if(DisplayObject(node.display.displayObject).hitTestPoint(localPos.x,localPos.y))
               {
                  squash.dispatch(node.entity,player);
               }
               else
               {
                  node.entity.add(new Wall());
               }
               node.trash.falling = false;
            }
            if(node.trash.shaking)
            {
               shakeMotion = node.shake;
               data = shakeMotion.data[0];
               data.magnitude = 0;
               node.trash.shaking = false;
            }
         }
      }
      
      private function shake(node:TrashNode) : void
      {
         node.trash.shaking = true;
         node.trash.time = node.trash.shakeTime;
      }
      
      private function drop(node:TrashNode) : void
      {
         var shakeMotion:WaveMotion = node.shake;
         var data:WaveMotionData = shakeMotion.data[0];
         data.magnitude = 0;
         node.trash.shaking = false;
         node.trash.falling = true;
         node.trash.time = 0;
         node.motion.acceleration.y = MotionUtils.GRAVITY;
         node.entity.remove(Wall);
      }
   }
}

