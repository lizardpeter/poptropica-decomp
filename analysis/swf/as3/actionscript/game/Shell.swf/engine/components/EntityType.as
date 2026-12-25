package engine.components
{
   import ash.core.Component;
   
   public class EntityType extends Component
   {
      
      public var type:String;
      
      public function EntityType(param1:String = null)
      {
         super();
         this.type = param1;
      }
   }
}

