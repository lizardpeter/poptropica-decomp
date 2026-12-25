package game.scene.template
{
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   
   public class SFViewportGroup extends SFSceneGroup
   {
      
      public function SFViewportGroup(param1:Boolean = false, param2:Number = 0, param3:Number = 0, param4:int = 0)
      {
         super(param1,param2,param3,param4);
      }
      
      override protected function joinSFScene() : void
      {
         shellApi.smartFox.addEventListener("extensionResponse",onSFSExtension);
         shellApi.smartFox.addEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.addEventListener("userExitRoom",onSFSUserExit);
         setupSFScene();
         shellApi.smartFox.send(new ExtensionRequest("F",null,shellApi.smartFox.lastJoinedRoom));
      }
      
      override protected function onSFSUserExit(param1:SFSEvent) : void
      {
         trace("User exited: " + param1.params.user);
         if(!User(param1.params.user).isItMe)
         {
            removePlayer(param1.params.user);
         }
      }
   }
}

