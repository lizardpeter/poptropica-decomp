package game.scene.template
{
   import ash.core.NodeList;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.components.hit.Door;
   import game.creators.scene.DoorCreator;
   import game.data.scene.DoorData;
   import game.data.scene.DoorParser;
   import game.nodes.scene.DoorNode;
   import game.systems.scene.DoorSystem;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   
   public class DoorGroup extends Group
   {
      
      public static const GROUP_ID:String = "doorGroup";
      
      private var _doorContainer:DisplayObjectContainer;
      
      private var _doorCreator:DoorCreator;
      
      private var _allDoorData:Dictionary;
      
      private var _audioGroup:AudioGroup;
      
      public var useConnectingScenes:Boolean = true;
      
      public function DoorGroup()
      {
         super();
         super.id = "doorGroup";
      }
      
      override public function destroy() : void
      {
         _doorContainer = null;
         shellApi.eventTriggered.remove(onEventTriggered);
         super.destroy();
      }
      
      public function setupScene(param1:Scene, param2:XML, param3:DisplayObjectContainer, param4:AudioGroup = null) : void
      {
         _doorContainer = param3;
         param1.addChildGroup(this);
         addSystems(param1);
         addDoors(param2,param4);
         addConnectingSceneDoors();
         removeConnectingSceneDoors();
         super.shellApi.eventTriggered.add(onEventTriggered);
      }
      
      protected function addSystems(param1:Scene) : void
      {
         param1.addSystem(new DoorSystem(),114);
      }
      
      public function addDoors(param1:XML, param2:AudioGroup = null) : void
      {
         var _loc3_:DoorParser = null;
         if(param1 != null)
         {
            _loc3_ = new DoorParser();
            _allDoorData = _loc3_.parse(param1);
            _audioGroup = param2;
            for each(var _loc4_:Dictionary in _allDoorData)
            {
               addDoor(_loc4_,param2);
            }
         }
      }
      
      public function addDoor(param1:Dictionary, param2:AudioGroup = null, param3:String = null) : void
      {
         var _loc8_:Dictionary = null;
         if(_doorCreator == null)
         {
            _doorCreator = new DoorCreator();
         }
         var _loc4_:Door = new Door();
         _loc4_.allData = param1;
         super.shellApi.setupEventTrigger(_loc4_);
         var _loc5_:DoorData = _loc4_.data;
         if(_loc5_ == null)
         {
            _loc4_.data = _loc5_ = param1[param3];
         }
         if(_loc5_ != null && (param3 != null || param3 == null && (_loc5_.triggeredByEvent == null || _loc5_.event != "default")) && !(_loc5_.doorLeadsToCommonRoom && PlatformUtils.isMobileOS))
         {
            if(param2 != null)
            {
               if(param2.audioData[_loc5_.id] == null)
               {
                  _loc8_ = param2.audioData["sceneSound"];
                  if(_loc8_ != null)
                  {
                     param2.audioData[_loc5_.id] = new Dictionary();
                     for(var _loc7_:String in _loc8_)
                     {
                        if(_loc8_[_loc7_]["doorOpened"])
                        {
                           param2.audioData[_loc5_.id][_loc7_] = new Dictionary();
                           param2.audioData[_loc5_.id][_loc7_]["doorOpened"] = _loc8_[_loc7_]["doorOpened"];
                        }
                     }
                  }
               }
            }
            if(_doorContainer[_loc5_.id] != null)
            {
               _doorContainer[_loc5_.id].visible = true;
               _doorCreator.create(_doorContainer[_loc5_.id],_loc5_,param2,super.parent,_loc4_);
            }
            else
            {
               trace("DoorGroup :: Error : Door id " + _loc5_.id + " does not exist in hit container.");
            }
         }
         else
         {
            var _loc12_:int = 0;
            var _loc11_:Dictionary = param1;
            for each(var _loc6_:DoorData in _loc11_)
            {
               if(_doorContainer[_loc6_.id] != null)
               {
                  _doorContainer[_loc6_.id].visible = false;
               }
               return;
            }
         }
      }
      
      public function removeConnectingSceneDoors() : void
      {
         var _loc1_:DoorNode = null;
         var _loc2_:DoorData = null;
         var _loc4_:DoorData = null;
         var _loc3_:NodeList = systemManager.getNodeList(DoorNode);
         _loc1_ = _loc3_.head;
         while(_loc1_)
         {
            _loc2_ = _loc1_.hit.data;
            if(_loc2_.connectingSceneDoors)
            {
               for each(_loc4_ in _loc2_.connectingSceneDoors)
               {
                  if(_loc4_.destinationScene != ProxyUtils.convertSceneToStorageFormat(super.parent))
                  {
                     trace("DoorGroup :: Skip Ad Scene: " + _loc2_.destinationScene);
                     _loc2_.destinationSceneOld = _loc2_.destinationScene;
                     _loc2_.destinationSceneXOld = _loc2_.destinationSceneX;
                     _loc2_.destinationSceneYOld = _loc2_.destinationSceneY;
                     _loc2_.destinationSceneDirectionOld = _loc2_.destinationSceneDirection;
                     _loc2_.destinationScene = _loc4_.destinationScene;
                     _loc2_.destinationSceneX = _loc4_.destinationSceneX;
                     _loc2_.destinationSceneY = _loc4_.destinationSceneY;
                     _loc2_.destinationSceneDirection = _loc4_.destinationSceneDirection;
                  }
               }
            }
            _loc1_ = _loc1_.next;
         }
      }
      
      private function addConnectingSceneDoors() : void
      {
         var _loc4_:Dictionary = null;
         var _loc3_:NodeList = null;
         var _loc1_:DoorNode = null;
         var _loc2_:DoorData = null;
         var _loc5_:DoorData = null;
         if(this.useConnectingScenes && super.shellApi.sceneManager.connectingSceneDoors != null)
         {
            _loc4_ = super.shellApi.sceneManager.connectingSceneDoors;
            _loc3_ = systemManager.getNodeList(DoorNode);
            _loc1_ = _loc3_.head;
            while(_loc1_)
            {
               _loc2_ = _loc1_.hit.data;
               _loc5_ = _loc4_[_loc2_.id];
               if(_loc5_)
               {
                  _loc2_.destinationScene = _loc5_.destinationScene;
                  _loc2_.destinationSceneX = _loc5_.destinationSceneX;
                  _loc2_.destinationSceneY = _loc5_.destinationSceneY;
                  _loc2_.destinationSceneDirection = _loc5_.destinationSceneDirection;
                  _loc5_ = null;
               }
               _loc1_ = _loc1_.next;
            }
            super.shellApi.sceneManager.connectingSceneDoors = null;
         }
      }
      
      private function onEventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         addNewDoors(param1);
      }
      
      private function addNewDoors(param1:String) : void
      {
         for each(var _loc2_:Dictionary in _allDoorData)
         {
            for each(var _loc3_:DoorData in _loc2_)
            {
               if(_loc3_.triggeredByEvent == param1)
               {
                  if(!super.parent.getEntityById(_loc3_.id))
                  {
                     addDoor(_loc2_,_audioGroup,param1);
                  }
               }
            }
         }
      }
   }
}

