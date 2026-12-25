package game.scenes.survival2.beaverDen.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.components.hit.EntityIdList;
   import game.scenes.survival2.beaverDen.components.DamControlComponent;
   import game.scenes.survival2.beaverDen.components.LeakComponent;
   import game.scenes.survival2.beaverDen.nodes.DamControlNode;
   import game.scenes.survival2.beaverDen.nodes.LeakNode;
   import game.systems.GameSystem;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class DamControlSystem extends GameSystem
   {
      
      public var hit:Signal = new Signal();
      
      public var drainRate:Number = 3;
      
      public var fillRate:Number = 8;
      
      private var _leakList:NodeList;
      
      public function DamControlSystem()
      {
         super(DamControlNode,updateNode);
         super._defaultPriority = 12;
         super.fixedTimestep = 0.1;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _leakList = systemManager.getNodeList(LeakNode);
         super.addToEngine(systemManager);
      }
      
      private function updateNode(node:DamControlNode, time:Number) : void
      {
         var number:int = 0;
         var leak:LeakComponent = null;
         var leakNode:LeakNode = null;
         var entityList:EntityIdList = null;
         var damControl:DamControlComponent = node.damControl;
         if(!damControl.victory)
         {
            entityList = node.entityList;
            if(entityList.hasEntities && !entityList.presentFlag)
            {
               if(damControl.activeLeaks == 0)
               {
                  leakNode = _leakList.head;
                  while(leakNode)
                  {
                     leak = leakNode.leak;
                     if(!damControl.active)
                     {
                        damControl.active = true;
                     }
                     damControl.activeLeaks++;
                     leak.state = leak.START;
                     leakNode = leakNode.next;
                  }
                  hit.dispatch();
               }
               entityList.presentFlag = true;
            }
            else
            {
               entityList.presentFlag = false;
            }
            if(damControl.activeLeaks > 0)
            {
               damControl.waterSpatial.y += time * drainRate;
               leakNode = _leakList.head;
               while(leakNode)
               {
                  leak = leakNode.leak;
                  if(leak.deathZone.zone == null)
                  {
                     leak.deathZone.zone = new RectangleZone(-40,damControl.waterSpatial.y - 1220,40,40);
                  }
                  else
                  {
                     RectangleZone(leak.deathZone.zone).top = damControl.waterSpatial.y - 1220;
                  }
                  leakNode = leakNode.next;
               }
            }
            else if(damControl.waterSpatial.y > 1028)
            {
               damControl.waterSpatial.y -= time * fillRate;
               leakNode = _leakList.head;
               while(leakNode)
               {
                  leak = leakNode.leak;
                  if(leak.deathZone.zone == null)
                  {
                     leak.deathZone.zone = new RectangleZone(-40,damControl.waterSpatial.y - 1220,40,40);
                  }
                  else
                  {
                     RectangleZone(leak.deathZone.zone).top = damControl.waterSpatial.y - 1220;
                  }
                  leakNode = leakNode.next;
               }
            }
         }
         else if(damControl.active)
         {
            if(damControl.waterSpatial.y < 2000)
            {
               damControl.waterSpatial.y += time * drainRate * 2;
               leakNode = _leakList.head;
               while(leakNode)
               {
                  leak = leakNode.leak;
                  leak.deathZone.zone = new RectangleZone(-40,damControl.waterSpatial.y - 1220,40,40);
                  leakNode = leakNode.next;
               }
            }
         }
      }
   }
}

