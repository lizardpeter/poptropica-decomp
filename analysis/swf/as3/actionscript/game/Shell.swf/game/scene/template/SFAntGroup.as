package game.scene.template
{
   import com.poptropica.AppConfig;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.group.Group;
   import flash.utils.getTimer;
   import game.components.smartFox.SFAnt;
   import game.systems.smartFox.SFAntSystem;
   
   public class SFAntGroup extends Group
   {
      
      public static const SCENE_ANT:String = "S_ANT";
      
      public static const SCENE_OBSERVED:String = "S_OBV";
      
      public static const TIMESTAMP_PLAYERUPDATE_SENT:String = "t";
      
      public static const TIMESTAMP_SCENE_CLOCK:String = "T";
      
      public static const TIMESTAMP_PLAYERUPDATE_RECIEVED:String = "R";
      
      public static const UPDATE_FREQUENCY:String = "F";
      
      public static const CMD_ACTIVATE_ANT:String = "A_AA";
      
      public static const CMD_DEACTIVATE_ANT:String = "A_DA";
      
      public static const CMD_DLT_ANT:String = "A_DLA";
      
      public static const CMD_VIEW_PORT:String = "A_VP";
      
      public static const CMD_JOIN_SCENE:String = "joinScene";
      
      public static const CMD_PLAYERUPDATE:String = "U";
      
      public static const CMD_KICKED:String = "K";
      
      public static const KEY_VIEW_PORT_ON:String = "A_VPO";
      
      public static var active:Boolean = true;
      
      public static var viewportOn:Boolean = false;
      
      public var updateFrequency:int;
      
      private var _startTime:Number;
      
      private var _joinTime:Number;
      
      private var _SFViewportGroup:SFViewportGroup;
      
      private var _antSystem:SFAntSystem;
      
      public function SFAntGroup()
      {
         super();
      }
      
      override public function destroy() : void
      {
         shellApi.smartFox.removeEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFox.removeEventListener("extensionResponse",onExtensionResponse);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSRoomUserExit);
         shellApi.smartFoxManager.disconnected.remove(deactivate);
         super.destroy();
      }
      
      override public function added() : void
      {
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   [ ... SFAntFarm Group Ready ... ]");
            trace("   ---------------------------------");
         }
         shellApi.smartFox.addEventListener("extensionResponse",onExtensionResponse);
         if(active && !viewportOn)
         {
            activate();
         }
         if(viewportOn)
         {
            viewPortOn();
         }
         else
         {
            shellApi.smartFox.addEventListener("roomJoin",onSFSRoomJoin);
            shellApi.smartFox.addEventListener("userExitRoom",onSFSRoomUserExit);
            _antSystem = new SFAntSystem(shellApi.smartFox,this);
            this.addSystem(_antSystem,3);
         }
      }
      
      protected function onExtensionResponse(param1:SFSEvent) : void
      {
         var _loc2_:ISFSObject = param1.params.params;
         switch(param1.params.cmd)
         {
            case "A_AA":
               active = true;
               activate();
               break;
            case "A_DA":
               active = false;
               deactivate();
               break;
            case "A_VP":
               viewportOn = _loc2_.getBool("A_VPO");
               if(viewportOn)
               {
                  viewPortOn();
               }
               break;
            case "T":
               _startTime = getTimer();
               _joinTime = ISFSObject(param1.params.params).getLong("T");
               updateFrequency = ISFSObject(param1.params.params).getInt("F");
         }
      }
      
      private function activate() : void
      {
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   [ ...    SFAnt Activated    ... ]");
            trace("   ---------------------------------");
         }
         shellApi.smartFoxManager.disconnected.addOnce(deactivate);
         var _loc1_:User = shellApi.smartFox.mySelf;
         if(_loc1_.getVariable("char_look") == null)
         {
            shellApi.smartFoxManager.charUpdated.addOnce(joinSFScene);
            shellApi.smartFoxManager.updateCharData();
         }
         else
         {
            joinSFScene();
         }
      }
      
      private function viewPortOn() : void
      {
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   [ ...  ViewPort Activated   ... ]");
            trace("   ---------------------------------");
         }
         shellApi.smartFox.removeEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSRoomUserExit);
         if(shellApi.player.get(SFAnt) != null)
         {
            shellApi.player.remove(SFAnt);
            this.removeSystem(_antSystem);
            _SFViewportGroup = this.parent.addChildGroup(new SFViewportGroup(false,_startTime,_joinTime,updateFrequency)) as SFViewportGroup;
         }
         else
         {
            joinObservedScene();
         }
      }
      
      private function joinObservedScene() : void
      {
         trace("    - SFAntGroup:joinObservedScene()");
         shellApi.smartFox.addEventListener("roomJoin",onSFSObsRoomJoin);
         var _loc1_:ISFSObject = new SFSObject();
         _loc1_.putUtfString("type","S_OBV");
         _loc1_.putUtfString("island",shellApi.island);
         _loc1_.putUtfString("scene",shellApi.sceneName);
         shellApi.smartFox.send(new ExtensionRequest("joinScene",_loc1_));
      }
      
      protected function onSFSObsRoomJoin(param1:SFSEvent) : void
      {
         shellApi.smartFox.removeEventListener("roomJoin",onSFSObsRoomJoin);
         _SFViewportGroup = this.parent.addChildGroup(new SFViewportGroup()) as SFViewportGroup;
      }
      
      private function joinSFScene() : void
      {
         var _loc1_:ISFSObject = new SFSObject();
         _loc1_.putUtfString("type","S_ANT");
         _loc1_.putUtfString("island",shellApi.island);
         _loc1_.putUtfString("scene",shellApi.sceneName);
         shellApi.smartFox.send(new ExtensionRequest("joinScene",_loc1_));
      }
      
      protected function onSFSRoomJoin(param1:SFSEvent) : void
      {
         if(shellApi.sceneName != "Arcade")
         {
            if(!viewportOn)
            {
               shellApi.player.add(new SFAnt());
               if(AppConfig.debug)
               {
                  trace("  SFScene joined - transmitting antfarm data...");
               }
            }
            else
            {
               viewPortOn();
            }
         }
      }
      
      protected function onSFSRoomUserExit(param1:SFSEvent) : void
      {
         if(!viewportOn && !active)
         {
            if(User(param1.params.user).isItMe)
            {
               deactivate();
            }
         }
      }
      
      private function deactivate() : void
      {
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   [ ...   SFAnt Deactivated   ... ]");
            trace("   ---------------------------------");
         }
         shellApi.player.remove(SFAnt);
      }
      
      public function stampObj(param1:ISFSObject) : ISFSObject
      {
         param1.putLong("t",getTimer() - _startTime + _joinTime);
         return param1;
      }
   }
}

