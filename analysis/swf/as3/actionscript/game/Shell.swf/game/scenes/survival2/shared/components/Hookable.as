package game.scenes.survival2.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class Hookable extends Component
   {
      
      public const IDLE_STATE:int = 0;
      
      public const REELING_STATE:int = 1;
      
      public const REELED_STATE:int = 2;
      
      public var state:int = 0;
      
      public var _hitHook:Boolean = false;
      
      public var offsetX:Number = 0;
      
      public var offsetY:Number = 0;
      
      public var bait:String = "any";
      
      public var remove:Boolean = false;
      
      public var wrongBait:Signal = new Signal(Entity,Entity);
      
      public var reeling:Signal = new Signal(Entity,Entity);
      
      public var reeled:Signal = new Signal(Entity,Entity);
      
      public var dropped:Signal = new Signal(Entity,Entity);
      
      public function Hookable()
      {
         super();
      }
   }
}

