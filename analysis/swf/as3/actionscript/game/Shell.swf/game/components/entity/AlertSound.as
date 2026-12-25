package game.components.entity
{
   import ash.core.Component;
   
   public class AlertSound extends Component
   {
      
      public var active:Boolean = true;
      
      public var checkReset:Boolean = false;
      
      public function AlertSound(param1:Boolean = false)
      {
         super();
         this.checkReset = param1;
      }
   }
}

