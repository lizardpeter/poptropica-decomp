package game.systems.dragAndDrop
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class ValidIds extends Component
   {
      
      public var ids:Dictionary;
      
      public var inverse:Boolean;
      
      public function ValidIds(param1:Array = null)
      {
         super();
         inverse = false;
         ids = new Dictionary();
         if(param1 == null)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            if(DataUtils.validString(_loc2_))
            {
               setIdValidState(_loc2_,true);
            }
         }
      }
      
      public function setIdValidState(param1:String, param2:Boolean = true) : void
      {
         if(inverse)
         {
            param2 = !param2;
         }
         ids[param1] = param2;
      }
      
      public function isValidId(param1:String) : Boolean
      {
         if(!DataUtils.validString(param1))
         {
            return !inverse;
         }
         return ids[param1] != null ? ids[param1] == !inverse : inverse;
      }
   }
}

