package game.components.entity
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class Parent extends Component
   {
      
      public var parent:Entity;
      
      public function Parent(param1:Entity = null)
      {
         super();
         this.parent = param1;
      }
   }
}

