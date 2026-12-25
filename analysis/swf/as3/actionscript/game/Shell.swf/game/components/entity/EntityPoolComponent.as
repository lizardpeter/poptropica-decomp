package game.components.entity
{
   import ash.core.Component;
   import game.managers.EntityPool;
   
   public class EntityPoolComponent extends Component
   {
      
      public var pool:EntityPool;
      
      public function EntityPoolComponent(param1:* = null)
      {
         super();
         this.pool = param1;
      }
      
      override public function destroy() : void
      {
         if(this.pool != null)
         {
            this.pool.destroy();
            this.pool = null;
         }
         super.destroy();
      }
   }
}

