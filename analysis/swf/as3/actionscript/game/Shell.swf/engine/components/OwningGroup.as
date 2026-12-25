package engine.components
{
   import ash.core.Component;
   import engine.group.Group;
   
   public class OwningGroup extends Component
   {
      
      public var group:Group;
      
      public function OwningGroup(param1:Group = null)
      {
         super();
         if(param1 != null)
         {
            this.group = param1;
         }
      }
   }
}

