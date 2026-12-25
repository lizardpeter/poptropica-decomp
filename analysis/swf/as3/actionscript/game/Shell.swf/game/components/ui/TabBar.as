package game.components.ui
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class TabBar extends Component
   {
      
      public var transitionComplete:Signal;
      
      public var inTransition:Boolean = false;
      
      public function TabBar()
      {
         super();
         transitionComplete = new Signal();
      }
   }
}

