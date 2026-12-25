package game.components.smartFox
{
   import ash.core.Component;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   
   public class SFSceneState extends Component
   {
      
      public var state_queue:Vector.<ISFSObject> = new Vector.<ISFSObject>();
      
      public var action_queue:Vector.<ISFSObject> = new Vector.<ISFSObject>();
      
      public function SFSceneState()
      {
         super();
      }
   }
}

