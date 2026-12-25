package game.components.entity
{
   import ash.core.Component;
   
   public class Hide extends Component
   {
      
      public var hidden:Boolean;
      
      public function Hide()
      {
         super();
         hidden = false;
      }
   }
}

