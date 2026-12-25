package game.scenes.arab2.entrance.enforcer
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.nodes.entity.character.PlayerNode;
   import game.util.EntityUtils;
   
   public class EnforcerSystem extends System
   {
      
      private var _enforcers:NodeList;
      
      private var _players:NodeList;
      
      public function EnforcerSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var enforcer:EnforcerNode = null;
         var player:PlayerNode = null;
         enforcer = this._enforcers.head;
         while(enforcer)
         {
            if(!EntityUtils.sleeping(enforcer.entity))
            {
               player = this._players.head;
               while(player)
               {
                  if(!EntityUtils.sleeping(player.entity))
                  {
                     if(enforcer.enforcer.pathIndex != enforcer.navigation.index)
                     {
                        enforcer.enforcer.pathIndex = enforcer.navigation.index;
                        enforcer.enforcer.pathTime = 0;
                     }
                     if(!isNaN(enforcer.enforcer.pathIndex))
                     {
                        enforcer.enforcer.pathTime += time;
                        if(enforcer.enforcer.pathTime > 10)
                        {
                           enforcer.enforcer.pathTime = 0;
                           enforcer.spatial.x = enforcer.target.targetX;
                           enforcer.spatial.y = enforcer.target.targetY;
                        }
                     }
                     if(!enforcer.enforcer.hasCaptured && enforcer.fsm.state.type == "walk")
                     {
                        if(enforcer.spatial.y + enforcer.enforcer.captureOffsetY < player.spatial.y)
                        {
                           enforcer.enforcer.hasCaptured = true;
                           enforcer.enforcer.captured.dispatch(enforcer.entity,player.entity);
                        }
                     }
                  }
                  player = player.next;
               }
            }
            enforcer = enforcer.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this._enforcers = systemManager.getNodeList(EnforcerNode);
         this._players = systemManager.getNodeList(PlayerNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(EnforcerNode);
      }
   }
}

