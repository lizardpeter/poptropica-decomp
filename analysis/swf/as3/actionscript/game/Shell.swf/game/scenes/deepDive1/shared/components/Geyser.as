package game.scenes.deepDive1.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.components.Emitter;
   import game.components.hit.Mover;
   import org.flintparticles.common.counters.Steady;
   
   public class Geyser extends Component
   {
      
      public var on:Boolean = true;
      
      public var onEmitter:Emitter;
      
      public var offEmitter:Emitter;
      
      public var geyserHit:Entity;
      
      public var mover:Mover;
      
      public function Geyser(on:Boolean, onEmitter:Emitter, offEmitter:Emitter)
      {
         this.on = on;
         this.onEmitter = onEmitter;
         this.offEmitter = offEmitter;
         super();
      }
      
      public function turnOn() : void
      {
         onEmitter.stop = false;
         onEmitter.start = true;
         offEmitter.stop = true;
         on = true;
      }
      
      public function turnOff() : void
      {
         onEmitter.stop = true;
         offEmitter.stop = false;
         offEmitter.start = true;
         on = false;
      }
      
      public function shutOn() : void
      {
         onEmitter.emitter.counter = new Steady(15);
      }
      
      public function shutOff() : void
      {
         onEmitter.emitter.counter = new Steady(0);
      }
   }
}

