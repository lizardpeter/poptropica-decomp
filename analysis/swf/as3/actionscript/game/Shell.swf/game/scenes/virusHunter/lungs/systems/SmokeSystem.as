package game.scenes.virusHunter.lungs.systems
{
   import ash.core.System;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.Emitter;
   import org.flintparticles.twoD.particles.Particle2D;
   
   public class SmokeSystem extends System
   {
      
      private var current:Spatial;
      
      private var previous:Point;
      
      private var emitter:Emitter;
      
      public function SmokeSystem(current:Spatial, emitter:Emitter)
      {
         super();
         this.current = current;
         this.previous = new Point(current.x,current.y);
         this.emitter = emitter;
      }
      
      override public function update(time:Number) : void
      {
         var i:uint = 0;
         var particle:Particle2D = null;
         var xDifference:Number = current.x - previous.x;
         var yDifference:Number = current.y - previous.y;
         var particles:Array = emitter.emitter.particlesArray;
         if(particles == null)
         {
            return;
         }
         i = 0;
         while(i < particles.length)
         {
            particle = particles[i];
            particle.x = particle.x - xDifference;
            particle.y -= yDifference;
            i++;
         }
         previous.x = current.x;
         previous.y = current.y;
      }
   }
}

