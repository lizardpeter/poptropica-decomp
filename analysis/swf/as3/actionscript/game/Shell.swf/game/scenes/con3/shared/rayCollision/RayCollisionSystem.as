package game.scenes.con3.shared.rayCollision
{
   import flash.display.BitmapData;
   import game.data.motion.time.FixedTimestep;
   import game.systems.GameSystem;
   
   public class RayCollisionSystem extends GameSystem
   {
      
      public function RayCollisionSystem()
      {
         super(RayCollisionNode,updateNode,nodeAdded,nodeRemoved);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 12;
      }
      
      private function updateNode(node:RayCollisionNode, time:Number) : void
      {
         this.resizeCollisionLine(node);
         node.render.length = node.rayCollision._length;
         node.rayCollision._length = node.rayCollision._rayLength;
      }
      
      private function resizeCollisionLine(node:RayCollisionNode) : void
      {
         if(node.rayCollision._rayLength != node.ray.length)
         {
            node.rayCollision._rayLength = node.ray.length;
            node.rayCollision._bitmap.width = node.rayCollision._rayLength;
         }
      }
      
      private function nodeAdded(node:RayCollisionNode) : void
      {
         node.display.displayObject.addChild(node.rayCollision._bitmap);
         var bitmapData:BitmapData = new BitmapData(5,5,false,0);
         node.rayCollision._bitmap.bitmapData = bitmapData;
         node.rayCollision._bitmap.y = -2.5;
         node.rayCollision._bitmap.visible = false;
         this.resizeCollisionLine(node);
      }
      
      private function nodeRemoved(node:RayCollisionNode) : void
      {
         node.display.displayObject.removeChild(node.rayCollision._bitmap);
         node.rayCollision._bitmap.bitmapData.dispose();
      }
   }
}

