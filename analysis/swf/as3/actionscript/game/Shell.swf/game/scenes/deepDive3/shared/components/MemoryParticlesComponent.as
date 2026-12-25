package game.scenes.deepDive3.shared.components
{
   import ash.core.Component;
   import game.scenes.deepDive3.shared.particles.MemoryParticles;
   
   public class MemoryParticlesComponent extends Component
   {
      
      public var memoryParticleEmitter:MemoryParticles;
      
      public function MemoryParticlesComponent(memoryParticleEmitter:MemoryParticles)
      {
         super();
         this.memoryParticleEmitter = memoryParticleEmitter;
      }
   }
}

