package game.scenes.shrink.shared.Systems.CarControlSystem
{
   import game.systems.GameSystem;
   
   public class CarControlSystem extends GameSystem
   {
      
      private const DRIVE_SOUND:String = "effects/small_engine_01_loop.mp3";
      
      public function CarControlSystem()
      {
         super(CarControlNode,updateNode);
         super._defaultPriority = 7;
      }
      
      public function updateNode(node:CarControlNode, time:Number) : void
      {
         if(node.controls.moving && node.motion.velocity.x == 0)
         {
            node.audio.stop("effects/small_engine_01_loop.mp3","effects");
            node.controls.moving = false;
         }
         if(!node.controls.inCar)
         {
            return;
         }
         if(Math.abs(node.motion.velocity.x) > 0 && !node.controls.moving)
         {
            node.audio.play("effects/small_engine_01_loop.mp3",true);
            node.controls.moving = true;
         }
         node.audio.setVolume(Math.abs(node.motion.velocity.x) / node.controls.maxSpeed);
         if(node.controls.playerMotion != null)
         {
            if(Math.abs(node.controls.playerMotion.velocity.x) > Math.abs(node.motion.velocity.x))
            {
               node.motion.velocity.x = node.controls.playerMotion.velocity.x;
            }
            return;
         }
         if(node.controls.input == null)
         {
            return;
         }
         if(!node.controls.input.inputStateDown)
         {
            node.motion.acceleration.x = 0;
            return;
         }
         var centerX:Number = node.controls.input.container.width / 2;
         var pos:Number = node.controls.input.target.x - centerX - group.shellApi.camera.x;
         var distance:Number = pos - node.spatial.x;
         node.motion.acceleration.x = distance * node.controls.acceleration;
      }
   }
}

