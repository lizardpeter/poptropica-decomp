package game.scenes.carnival.shared.game3d.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.carnival.shared.game3d.components.Hit3D;
   import game.scenes.carnival.shared.game3d.geom.Shape3D;
   import game.scenes.carnival.shared.game3d.nodes.Hit3DNode;
   
   public class Hit3DSystem extends System
   {
      
      private var hitList:NodeList;
      
      public function Hit3DSystem()
      {
         super();
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:Hit3DNode = null;
         this.hitList = systemManager.getNodeList(Hit3DNode);
         node = this.hitList.head;
         while(node)
         {
            this.hitNodeAdded(node);
            node = node.next;
         }
         this.hitList.nodeAdded.add(this.hitNodeAdded);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(Hit3DNode);
         this.hitList = null;
      }
      
      override public function update(time:Number) : void
      {
         var hit:Hit3D = null;
         var hitShape:Shape3D = null;
         var shape:Shape3D = null;
         var result:int = 0;
         var hitNode:Hit3DNode = null;
         var node:Hit3DNode = null;
         hitNode = this.hitList.head;
         while(hitNode)
         {
            hit = hitNode.hit;
            shape = hit.shape;
            shape.x = hitNode.spatial.x;
            shape.y = hitNode.spatial.y;
            shape.z = hitNode.spatial.z;
            for(node = this.hitList.head; node != hitNode; )
            {
               if(!((hit.hitCheck & node.hit.hitType) == 0 && (hit.hitType & node.hit.hitCheck) == 0))
               {
                  hitShape = node.hit.shape;
                  result = shape.testHit(hitShape);
                  if(result == -1)
                  {
                     result = hitShape.testHit(shape);
                  }
                  if(result == 1)
                  {
                     hit.onHit.dispatch(hitNode.entity,node.entity);
                     node.hit.onHit.dispatch(node.entity,hitNode.entity);
                  }
               }
               node = node.next;
            }
            hitNode = hitNode.next;
         }
      }
      
      public function hitNodeAdded(node:Hit3DNode) : void
      {
         node.hit.shape.x = node.spatial.x;
         node.hit.shape.y = node.spatial.y;
         node.hit.shape.z = node.spatial.z;
      }
   }
}

