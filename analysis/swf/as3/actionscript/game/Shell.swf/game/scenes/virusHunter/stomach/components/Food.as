package game.scenes.virusHunter.stomach.components
{
   import ash.core.Component;
   import game.components.Emitter;
   
   public class Food extends Component
   {
      
      public static const IDLE_STATE:String = "idle_state";
      
      public static const SPAWNING_STATE:String = "spawning_state";
      
      public static const FALLING_STATE:String = "falling_state";
      
      public static const SURFACING_STATE:String = "surfacing_state";
      
      public static const FLOATING_STATE:String = "floating_state";
      
      public static const DIGESTING_STATE:String = "digesting_state";
      
      public var state:String;
      
      public var emitter:Emitter;
      
      public var alphaRate:Number;
      
      public var scaleRate:Number;
      
      public function Food(emitter:Emitter)
      {
         super();
         this.state = "idle_state";
         this.emitter = emitter;
         this.alphaRate = 0;
         this.scaleRate = 0;
      }
   }
}

