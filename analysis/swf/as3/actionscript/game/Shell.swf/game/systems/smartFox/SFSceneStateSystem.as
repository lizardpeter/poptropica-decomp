package game.systems.smartFox
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import engine.group.Group;
   import game.components.smartFox.SFScenePlayer;
   import game.nodes.smartFox.SFSceneStateNode;
   import game.scene.template.GameScene;
   import game.scene.template.SFSceneGroup;
   
   public class SFSceneStateSystem extends ListIteratingSystem
   {
      
      private var _group:SFSceneGroup;
      
      private var _scene:Group;
      
      private var _lag:int;
      
      private var _deltaP:Number = 0;
      
      private var _packetTime:Number = 0;
      
      private var _clockRunning:Boolean = false;
      
      private var _nullPacketReturned:Boolean;
      
      private var _nullPacketTime:Number = 0;
      
      private var _nullPacketTimeMax:Number = 5;
      
      public function SFSceneStateSystem(param1:Group)
      {
         super(SFSceneStateNode,updateNode);
         super._defaultPriority = 2;
         _group = param1 as SFSceneGroup;
         _scene = _group.parent as GameScene;
      }
      
      private function updateNode(param1:SFSceneStateNode, param2:Number) : void
      {
         var _loc6_:ISFSObject = null;
         var _loc4_:Number = NaN;
         var _loc3_:int = 0;
         var _loc5_:Number = NaN;
         if(onTime(param1,param2))
         {
            _loc6_ = param1.sfSceneState.state_queue.shift();
            parseSFSceneState(_loc6_);
            _loc4_ = _loc6_.getLong("T");
            _loc3_ = 0;
            while(_loc3_ < param1.sfSceneState.action_queue.length)
            {
               _loc5_ = param1.sfSceneState.action_queue[_loc3_].getLong("T");
               if(_loc5_ < _loc4_)
               {
                  parseSFSceneAction(param1.sfSceneState.action_queue[_loc3_]);
                  param1.sfSceneState.action_queue.splice(_loc3_,1);
                  _loc3_--;
               }
               _loc3_++;
            }
            _deltaP += _group.updateFrequency / 1000;
            _packetTime = 0;
            if(param1.sfSceneState.state_queue.length > 3)
            {
               _deltaP -= 0.05;
            }
            else if(param1.sfSceneState.state_queue.length > 1)
            {
               _deltaP -= 0.005;
            }
         }
         if(param1.sfSceneState.state_queue.length == 0)
         {
            _clockRunning = false;
         }
         else if(!_clockRunning)
         {
            _clockRunning = true;
         }
      }
      
      private function onTime(param1:SFSceneStateNode, param2:Number) : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(_clockRunning)
         {
            _deltaP -= param2;
            _packetTime += param2;
         }
         if(param1.sfSceneState.state_queue.length > 0 && group.shellApi.smartFox.isConnected && group.shellApi.smartFox.lastJoinedRoom)
         {
            _loc5_ = group.shellApi.smartFox.lastJoinedRoom.userCount - 1;
            group.shellApi.log("Currently in scene: \'" + group.shellApi.smartFox.lastJoinedRoom.name + "\' with " + _loc5_ + " other players. :: Your latency is " + _group.lag + "ms");
            group.shellApi.log("Update packets in queue: " + (param1.sfSceneState.state_queue.length - 1) + " :: Action packets in queue: " + param1.sfSceneState.action_queue.length + " :: (" + optimalQueue(param1.sfSceneState.state_queue.length - 1) + ")",null,false);
            _nullPacketReturned;
            if(!param1.sfSceneState.state_queue[0].containsKey("U_" + group.shellApi.smartFox.mySelf.name))
            {
               _nullPacketReturned = true;
               group.shellApi.log("WARN: You are not sending out packets.",null,false);
            }
            else
            {
               _nullPacketReturned = false;
            }
            _loc3_ = Math.floor(param2 * 1000 / _group.updateFrequency);
            if(_loc3_ > 0)
            {
               if(_loc3_ >= param1.sfSceneState.state_queue.length)
               {
                  _loc3_ = param1.sfSceneState.state_queue.length - 1;
               }
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  if(!param1.sfSceneState.state_queue[_loc4_].getBool("F"))
                  {
                     param1.sfSceneState.state_queue.splice(_loc4_,1);
                     _loc4_--;
                     _loc3_--;
                  }
                  _loc4_++;
               }
            }
            if(_nullPacketTime > 0)
            {
               _nullPacketTime -= param2;
               if(_nullPacketTime < 0)
               {
                  _nullPacketTime = 0;
               }
               _group.updateSignalHUD((_nullPacketTimeMax - _nullPacketTime) / _nullPacketTimeMax);
            }
            else
            {
               _group.updateSignalHUD(1);
            }
            if(_deltaP <= 0)
            {
               return true;
            }
         }
         else if(param1.sfSceneState.state_queue.length == 0 && group.shellApi.smartFox.isConnected && group.shellApi.smartFox.lastJoinedRoom)
         {
            _nullPacketTime += param2;
            if(_nullPacketTime > _nullPacketTimeMax)
            {
               _nullPacketTime = _nullPacketTimeMax;
            }
            _group.updateSignalHUD((_nullPacketTimeMax - _nullPacketTime) / _nullPacketTimeMax);
         }
         else
         {
            if(group.shellApi.smartFox.lastJoinedRoom)
            {
            }
            if(group.shellApi.smartFox.isConnected)
            {
            }
         }
         return false;
      }
      
      private function optimalQueue(param1:int) : String
      {
         if(param1 <= 1)
         {
            return "optimal";
         }
         if(param1 <= 3)
         {
            return "congested slightly";
         }
         return "congested greatly";
      }
      
      private function parseSFSceneState(param1:ISFSObject) : void
      {
         var _loc2_:Array = param1.getKeys();
         for each(var _loc3_:String in _loc2_)
         {
            if(_loc3_.substr(0,"U_".length) == "U_")
            {
               updateSFScenePlayer(param1.getLong("T"),_loc3_.substr("U_".length),param1.getSFSObject(_loc3_));
            }
         }
      }
      
      private function parseSFSceneAction(param1:ISFSObject) : void
      {
         var _loc3_:User = null;
         var _loc2_:Entity = null;
         try
         {
            _loc3_ = group.shellApi.smartFox.userManager.getUserById(param1.getInt("U_ID"));
            if(_loc3_)
            {
               _loc2_ = _group.getSFPlayerByUsername(_loc3_.name);
               if(_loc2_)
               {
                  SFScenePlayer(_loc2_.get(SFScenePlayer)).action_objs.push(param1);
               }
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function updateSFScenePlayer(param1:Number, param2:String, param3:ISFSObject) : void
      {
         var _loc4_:Entity = null;
         try
         {
            if(param3.size() > 0)
            {
               _loc4_ = _group.getSFPlayerByUsername(param2);
               if(!_loc4_ && param2 != null)
               {
                  _loc4_ = _group.createPlayer(group.shellApi.smartFox.userManager.getUserByName(param2),param3);
               }
               if(param3)
               {
                  param3.putLong("T",param1);
               }
               if(_loc4_)
               {
                  SFScenePlayer(_loc4_.get(SFScenePlayer)).state_obj = param3;
               }
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function updateSFSceneObject(param1:ISFSObject) : void
      {
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         group.shellApi.log("");
         super.removeFromEngine(param1);
      }
   }
}

