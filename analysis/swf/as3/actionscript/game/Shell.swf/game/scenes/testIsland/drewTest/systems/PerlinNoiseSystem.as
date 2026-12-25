package game.scenes.testIsland.drewTest.systems
{
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.scenes.testIsland.drewTest.components.PerlinNoise;
   import game.scenes.testIsland.drewTest.nodes.PerlinNoiseNode;
   import game.systems.GameSystem;
   
   public class PerlinNoiseSystem extends GameSystem
   {
      
      public function PerlinNoiseSystem()
      {
         super(PerlinNoiseNode,updateNode);
      }
      
      public function updateNode(node:PerlinNoiseNode, time:Number) : void
      {
         this.initialize(node);
         this.updatePerlinNoise(node,time);
      }
      
      private function updatePerlinNoise(node:PerlinNoiseNode, time:Number) : void
      {
         var i:int = 0;
         var offset:Point = null;
         var speed:Point = null;
         var numOctaves:int = Math.min(node.noise.numOctaves,node.noise.speeds.size);
         for(i = 0; i < numOctaves; )
         {
            offset = node.noise.offsets.itemAt(i);
            speed = node.noise.speeds.itemAt(i);
            offset.x += speed.x * time;
            offset.y += speed.y * time;
            i++;
         }
         var noise:PerlinNoise = node.noise;
         var data:BitmapData = node.noise.bitmap.bitmapData;
         data.perlinNoise(noise.baseX,noise.baseY,noise.numOctaves,noise.seed,noise.useStitch,noise.useFractalNoise,noise.channels,noise.useGrayScale,noise.offsets.toArray());
      }
      
      private function initialize(node:PerlinNoiseNode) : void
      {
         if(!node.noise.initialize)
         {
            return;
         }
         var container:DisplayObjectContainer = node.display.displayObject;
         if(!container.contains(node.noise.bitmap))
         {
            container.addChild(node.noise.bitmap);
         }
         var data:BitmapData = new BitmapData(node.noise.sizeX,node.noise.sizeY,true,0);
         node.noise.bitmap.bitmapData = data;
         node.noise.bitmap.x = -node.noise.bitmap.width * 0.5;
         node.noise.bitmap.y = -node.noise.bitmap.height * 0.5;
         if(node.noise.offsets.size < node.noise.numOctaves)
         {
            while(node.noise.offsets.size < node.noise.numOctaves)
            {
               node.noise.offsets.add(new Point(0,0));
            }
         }
         else
         {
            while(node.noise.offsets.size > node.noise.numOctaves)
            {
               node.noise.offsets.removeLast();
            }
         }
         node.noise.initialize = false;
      }
   }
}

