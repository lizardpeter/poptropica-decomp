package game.scenes.shrink.shared.Systems.TipSystem
{
   import engine.components.Motion;
   import game.systems.GameSystem;
   
   public class TipSystem extends GameSystem
   {
      
      public function TipSystem()
      {
         super(TipNode,updateNode);
      }
      
      public function updateNode(node:TipNode, time:Number) : void
      {
         var motion:Motion = null;
         var angularVelocity:Number = NaN;
         var rotation:Number = NaN;
         var acc:Number = NaN;
         if(node.tip.state == "pushing")
         {
            motion = node.tip.currentHit.get(Motion);
            angularVelocity = motion.lastVelocity.x * 3.141592653589793 * time;
            if(angularVelocity > 0 && node.tip.tippingPoint > 0 || angularVelocity < 0 && node.tip.tippingPoint < 0)
            {
               node.motion.rotationAcceleration = angularVelocity;
            }
         }
         if(node.tip.state != "ballanced")
         {
            rotation = 90;
            if(node.tip.tippingPoint < 0)
            {
               rotation = -90;
            }
            if(Math.abs(node.motion.rotation) > Math.abs(rotation))
            {
               node.motion.rotation = rotation;
               node.motion.rotationVelocity = node.motion.rotationAcceleration = 0;
               node.tip.state = "ballanced";
               node.tip.tipped.dispatch(node.entity);
               return;
            }
            if(node.tip.state == "tipping")
            {
               if(Math.abs(node.motion.rotation) < Math.abs(node.tip.tippingPoint))
               {
                  acc = 180;
                  if(node.motion.rotation > 0)
                  {
                     acc *= -1;
                  }
                  node.motion.rotationAcceleration = acc;
               }
               if(Math.abs(node.motion.rotation) < 1)
               {
                  node.motion.rotationVelocity = node.motion.rotationAcceleration = node.motion.rotation = 0;
                  node.tip.state = "ballanced";
               }
            }
            else if(node.motion.rotation < 0 && node.tip.tippingPoint > 0 || node.motion.rotation > 0 && node.tip.tippingPoint < 0)
            {
               node.motion.rotationVelocity = node.motion.rotationAcceleration = node.motion.rotation = 0;
               node.tip.state = "ballanced";
            }
         }
      }
   }
}

