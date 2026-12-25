package game.components.entity.character.part
{
   import ash.core.Component;
   import game.data.character.part.InstanceData;
   
   public class RotateToJoint extends Component
   {
      
      public var instanceData:InstanceData;
      
      public var isFront:Boolean = true;
      
      private var _part:String = "pants";
      
      public function RotateToJoint()
      {
         super();
      }
      
      public function get part() : String
      {
         return _part;
      }
      
      public function set part(param1:String) : void
      {
         _part = param1;
      }
   }
}

