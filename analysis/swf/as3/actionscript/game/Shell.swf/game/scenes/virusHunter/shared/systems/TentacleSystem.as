package game.scenes.virusHunter.shared.systems
{
   import engine.components.Spatial;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.scenes.virusHunter.shared.data.TentacleDisplayData;
   import game.scenes.virusHunter.shared.nodes.TentacleNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class TentacleSystem extends GameSystem
   {
      
      public function TentacleSystem()
      {
         super(TentacleNode,updateNode);
      }
      
      private function updateNode(node:TentacleNode, time:Number) : void
      {
         var spatial:Spatial = null;
         var distance:Number = NaN;
         var max:Number = NaN;
         var ratio:Number = NaN;
         var magnitude:Number = NaN;
         var speed:Number = NaN;
         var radians:Number = NaN;
         var i:uint = 0;
         var current:Point = null;
         var previous:Point = null;
         var j:uint = 0;
         var data:TentacleDisplayData = null;
         if(node.sleep.sleeping)
         {
            return;
         }
         if(!node.tentacle.isPaused)
         {
            if(node.tentacle.reference != null)
            {
               spatial = node.tentacle.reference;
            }
            else
            {
               spatial = node.spatial;
            }
            if(node.tentacle.target)
            {
               distance = Utils.distance(spatial.x,spatial.y,node.tentacle.target.x,node.tentacle.target.y);
               if(distance < node.tentacle.minDistance)
               {
                  distance = node.tentacle.minDistance;
               }
               else if(distance > node.tentacle.maxDistance)
               {
                  distance = node.tentacle.maxDistance;
               }
            }
            else
            {
               distance = node.tentacle.maxDistance;
            }
            max = node.tentacle.maxDistance - node.tentacle.minDistance;
            distance -= node.tentacle.minDistance;
            ratio = (max - distance) / max;
            magnitude = node.tentacle.minMagnitude + ratio * (node.tentacle.maxMagnitude - node.tentacle.minMagnitude);
            speed = node.tentacle.minSpeed + ratio * (node.tentacle.maxSpeed - node.tentacle.minSpeed);
            node.tentacle.time += speed * time;
            radians = magnitude * Math.sin(node.tentacle.time);
            for(i = 1; i < node.tentacle.segments.size; )
            {
               current = node.tentacle.segments.itemAt(i);
               previous = node.tentacle.segments.itemAt(i - 1);
               radians += magnitude * Math.sin(node.tentacle.time - node.tentacle.delay * i);
               current.x = previous.x + node.tentacle.getSegmentLength() * Math.cos(radians);
               current.y = previous.y + node.tentacle.getSegmentLength() * Math.sin(radians);
               i++;
            }
         }
         Sprite(node.display.displayObject).graphics.clear();
         for(j = 0; j < node.tentacle.displayData.size; )
         {
            data = node.tentacle.displayData.itemAt(j);
            drawCurve(node,data.color,data.startWidth,data.endWidth);
            j++;
         }
      }
      
      private function drawCurve(node:TentacleNode, color:uint, startWidth:Number, endWidth:Number) : void
      {
         var i:uint = 0;
         var current:Point = null;
         var next:Point = null;
         var mX:Number = NaN;
         var mY:Number = NaN;
         var width:Number = startWidth;
         var decline:Number = (endWidth - startWidth) / node.tentacle.segments.size;
         var display:Sprite = Sprite(node.display.displayObject);
         display.graphics.lineStyle(width,color);
         display.graphics.moveTo(0,0);
         for(i = 0; i < node.tentacle.segments.size - 1; )
         {
            width += decline;
            display.graphics.lineStyle(width,color);
            current = node.tentacle.segments.itemAt(i);
            next = node.tentacle.segments.itemAt(i + 1);
            mX = (current.x + next.x) / 2;
            mY = (current.y + next.y) / 2;
            display.graphics.curveTo(current.x,current.y,mX,mY);
            i++;
         }
      }
   }
}

