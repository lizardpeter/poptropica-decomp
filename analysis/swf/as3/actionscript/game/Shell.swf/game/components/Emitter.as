package game.components
{
   import ash.core.Component;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class Emitter extends Component
   {
      
      public var emitter:Emitter2D;
      
      public var remove:Boolean = false;
      
      public var removeOnSleep:Boolean = false;
      
      public var start:Boolean = false;
      
      public var pause:Boolean = false;
      
      public var resume:Boolean = false;
      
      public var stop:Boolean = false;
      
      public function Emitter()
      {
         super();
      }
   }
}

