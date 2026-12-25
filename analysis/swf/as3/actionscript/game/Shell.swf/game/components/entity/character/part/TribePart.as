package game.components.entity.character.part
{
   import ash.core.Component;
   import game.data.character.part.InstanceData;
   
   public class TribePart extends Component
   {
      
      public var instanceData:InstanceData;
      
      public function TribePart(param1:String = "active_obj")
      {
         super();
         instanceData = new InstanceData(param1);
      }
   }
}

