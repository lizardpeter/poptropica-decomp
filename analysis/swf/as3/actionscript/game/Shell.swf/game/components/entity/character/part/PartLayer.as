package game.components.entity.character.part
{
   import ash.core.Component;
   import game.util.DataUtils;
   
   public class PartLayer extends Component
   {
      
      public var invalidate:Boolean;
      
      public var isAbove:Boolean;
      
      private var _insertPartTarget:String;
      
      private var _layer:int;
      
      public function PartLayer()
      {
         super();
      }
      
      public function get insertPartTarget() : String
      {
         return _insertPartTarget;
      }
      
      public function setInsert(param1:String, param2:Boolean = true) : void
      {
         if(DataUtils.validString(param1))
         {
            invalidate = true;
            _insertPartTarget = param1;
            isAbove = param2;
         }
      }
      
      public function clearInsert() : void
      {
         _insertPartTarget = "";
      }
      
      public function get layer() : int
      {
         return _layer;
      }
      
      public function set layer(param1:int) : void
      {
         invalidate = true;
         _layer = param1;
      }
   }
}

