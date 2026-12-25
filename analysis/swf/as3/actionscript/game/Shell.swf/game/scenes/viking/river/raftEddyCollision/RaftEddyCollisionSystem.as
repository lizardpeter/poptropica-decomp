package game.scenes.viking.river.raftEddyCollision
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   
   public class RaftEddyCollisionSystem extends System
   {
      
      private var _rafts:NodeList;
      
      private var _eddys:NodeList;
      
      public function RaftEddyCollisionSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node1:RaftNode = null;
         var point:Point = null;
         var node2:EddyNode = null;
         node1 = this._rafts.head;
         while(node1)
         {
            if(!EntityUtils.sleeping(node1.entity))
            {
               if(node1.raft.lockTime > 0)
               {
                  node1.raft.lockTime -= time;
                  if(node1.raft.lockTime <= 0)
                  {
                     CharUtils.lockControls(node1.entity,false,false);
                     node1.wave.dataForProperty("rotation").magnitude = 0;
                  }
                  break;
               }
               point = DisplayUtils.localToLocal(node1.display.displayObject,node1.display.displayObject.stage);
               node2 = this._eddys.head;
               while(node2)
               {
                  if(!EntityUtils.sleeping(node2.entity))
                  {
                     if(DisplayObject(node2.display.displayObject).hitTestPoint(point.x,point.y))
                     {
                        CharUtils.lockControls(node1.entity);
                        node1.raft.lockTime = 2;
                        node1.wave.dataForProperty("rotation").magnitude = 3;
                        break;
                     }
                  }
                  node2 = node2.next;
               }
            }
            node1 = node1.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
         this._rafts = systemManager.getNodeList(RaftNode);
         this._eddys = systemManager.getNodeList(EddyNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(RaftNode);
         systemManager.releaseNodeList(EddyNode);
         this._rafts = null;
         this._eddys = null;
         super.removeFromEngine(systemManager);
      }
   }
}

