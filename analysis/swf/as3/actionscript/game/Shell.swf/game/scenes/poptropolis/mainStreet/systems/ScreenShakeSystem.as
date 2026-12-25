package game.scenes.poptropolis.mainStreet.systems
{
   import ash.core.Engine;
   import game.scenes.poptropolis.mainStreet.nodes.ScreenShakeNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class ScreenShakeSystem extends GameSystem
   {
      
      public var playAudio:Signal = new Signal(Boolean);
      
      public function ScreenShakeSystem()
      {
         super(ScreenShakeNode,updateNode);
         this._defaultPriority = 10;
      }
      
      private function updateNode(node:ScreenShakeNode, time:Number) : void
      {
         node.shake.target.x = node.spatial.x;
         node.shake.target.y = node.spatial.y;
         if(node.shake.target.y > node.shake.limitY)
         {
            node.shake.target.y = node.shake.limitY;
         }
         node.shake.target.y += node.shake.y;
         if(node.shake.shaking)
         {
            node.shake.time += node.shake.rate * time;
            node.shake.y = Math.sin(node.shake.time) * node.shake.radius;
            node.shake.y *= node.shake.shakeTime / node.shake.shakeWait;
            node.shake.shakeTime -= time;
            if(node.shake.shakeTime <= 0)
            {
               node.shake.shakeTime = node.shake.shakeWait;
               node.shake.shaking = false;
               node.shake.time = 0;
               node.shake.y = 0;
               this.playAudio.dispatch(false);
            }
         }
         else
         {
            node.shake.pauseTime += time;
            if(node.shake.pauseTime >= node.shake.pauseWait)
            {
               node.shake.pauseTime = 0;
               node.shake.shaking = true;
               this.playAudio.dispatch(true);
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.playAudio.removeAll();
         super.removeFromEngine(systemManager);
      }
   }
}

