package game.scenes.mocktropica.basement.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class SnapSlot extends Component
   {
      
      public var snappedEnt:Entity = null;
      
      public var occupied:Boolean = false;
      
      public function SnapSlot()
      {
         super();
      }
   }
}

