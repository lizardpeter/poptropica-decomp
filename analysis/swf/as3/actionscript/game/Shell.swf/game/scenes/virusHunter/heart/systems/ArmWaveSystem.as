package game.scenes.virusHunter.heart.systems
{
   import game.scenes.virusHunter.heart.components.ArmSegment;
   import game.scenes.virusHunter.heart.components.ArmWave;
   import game.scenes.virusHunter.heart.nodes.ArmWaveNode;
   import game.systems.GameSystem;
   
   public class ArmWaveSystem extends GameSystem
   {
      
      public function ArmWaveSystem()
      {
         super(ArmWaveNode,updateNode,nodeAdded,null);
      }
      
      private function updateNode(node:ArmWaveNode, time:Number) : void
      {
         var wave:ArmWave = node.wave;
         var segment:ArmSegment = node.arm.segments[0];
         segment.omega += (wave.baseTheta - segment.theta) * wave.springConst * time;
      }
      
      private function nodeAdded(node:ArmWaveNode) : void
      {
         var wave:ArmWave = node.wave;
         var segment:ArmSegment = node.arm.segments[0];
         wave.baseTheta = segment.baseTheta;
         var dtheta:Number = wave.baseTheta - segment.theta;
         dtheta *= dtheta;
         var amp:Number = wave.amplitude * wave.amplitude;
         if(dtheta > amp)
         {
            segment.omega = 0;
         }
         else if(segment.omega >= 0)
         {
            segment.omega = Math.sqrt(wave.springConst * (amp - dtheta));
         }
         else
         {
            segment.omega = -Math.sqrt(wave.springConst * (amp - dtheta));
         }
      }
   }
}

