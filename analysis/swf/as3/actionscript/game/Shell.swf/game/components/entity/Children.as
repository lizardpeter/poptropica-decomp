package game.components.entity
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Id;
   
   public class Children extends Component
   {
      
      public var children:Vector.<Entity>;
      
      public function Children(param1:Entity = null)
      {
         super();
         children = new Vector.<Entity>();
         if(param1 != null)
         {
            children.push(param1);
         }
      }
      
      public function getChildByName(param1:String) : Entity
      {
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         var _loc4_:Id = null;
         _loc3_ = 0;
         while(_loc3_ < children.length)
         {
            _loc2_ = children[_loc3_];
            _loc4_ = _loc2_.get(Id);
            if(_loc4_)
            {
               if(_loc4_.id == param1)
               {
                  return _loc2_;
               }
            }
            _loc3_++;
         }
         return null;
      }
   }
}

