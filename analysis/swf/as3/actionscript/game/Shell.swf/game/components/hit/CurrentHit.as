package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class CurrentHit extends Component
   {
      
      public var hit:Entity;
      
      public var hitX:Number;
      
      public var hitY:Number;
      
      public function CurrentHit()
      {
         super();
      }
   }
}

