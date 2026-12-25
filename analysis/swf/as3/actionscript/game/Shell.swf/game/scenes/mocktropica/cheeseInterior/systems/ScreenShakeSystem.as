package game.scenes.mocktropica.cheeseInterior.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Spatial;
   import game.scenes.mocktropica.cheeseInterior.components.ScreenShake;
   import game.scenes.mocktropica.cheeseInterior.nodes.ScreenShakeNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class ScreenShakeSystem extends GameSystem
   {
      
      public var onShakeComplete:Signal;
      
      public function ScreenShakeSystem()
      {
         super(ScreenShakeNode,this.updateNode,this.addNode,this.removeNode);
         super._defaultPriority = 10;
         this.onShakeComplete = new Signal(Entity);
      }
      
      private function updateNode(node:ScreenShakeNode, time:Number) : void
      {
         var shake:ScreenShake = node.shake;
         if(shake._enabled == false)
         {
            if(shake._switchEnabled)
            {
               this.group.shellApi.camera.target = node.spatial;
               shake._switchEnabled = false;
            }
            return;
         }
         if(shake._switchEnabled)
         {
            this.group.shellApi.camera.target = shake._shakeTarget;
            shake._switchEnabled = false;
         }
         shake._shakeTarget.x = node.spatial.x;
         shake._shakeTarget.y = node.spatial.y;
         if(shake.timedShake)
         {
            shake._timer -= time;
            shake._shakeTarget.x += shake._timer / shake.shakeTime * Math.cos(shake.frequency * shake._timer) * shake.maxShakeX;
            shake._shakeTarget.y += shake._timer / shake.shakeTime * Math.sin(shake.frequency * shake._timer) * shake.maxShakeY;
            if(shake._timer <= 0)
            {
               this.group.shellApi.camera.target = node.spatial;
               shake._timer = 0;
               shake._enabled = false;
               this.onShakeComplete.dispatch(node.entity);
            }
         }
         else
         {
            shake._timer += time;
            shake._shakeTarget.x += Math.sin(shake.frequency * shake._timer) * shake.maxShakeX - 2 + 4 * Math.random();
            shake._shakeTarget.y += Math.sin(shake.frequency * shake._timer) * shake.maxShakeY;
         }
      }
      
      private function addNode(node:ScreenShakeNode) : void
      {
         var shake:ScreenShake = node.shake;
         if(shake._shakeTarget == null)
         {
            shake._shakeTarget = new Spatial(node.spatial.x,node.spatial.y);
         }
         else
         {
            shake._shakeTarget.x = node.spatial.x;
            shake._shakeTarget.y = node.spatial.y;
         }
         this.group.shellApi.camera.target = shake._shakeTarget;
         shake._timer = shake.shakeTime;
      }
      
      private function removeNode(node:ScreenShakeNode) : void
      {
         var sp:Spatial = node.entity.get(Spatial) as Spatial;
         if(sp)
         {
            this.group.shellApi.camera.target = sp;
         }
         else if(this.group.shellApi.player)
         {
            sp = this.group.shellApi.player.get(Spatial);
            if(sp)
            {
               this.group.shellApi.camera.target = sp;
            }
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         if(this.onShakeComplete == null)
         {
            this.onShakeComplete = new Signal(Entity);
         }
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.onShakeComplete.removeAll();
         this.onShakeComplete = null;
      }
   }
}

