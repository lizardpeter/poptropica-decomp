package game.scenes.testIsland.drewTest.systems
{
   import flash.display.Graphics;
   import flash.display.Sprite;
   import game.scenes.testIsland.drewTest.classes.WaterPoint;
   import game.scenes.testIsland.drewTest.nodes.FloodWaterNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class FloodWaterSystem extends GameSystem
   {
      
      public function FloodWaterSystem()
      {
         super(FloodWaterNode,updateNode);
      }
      
      public function updateNode(node:FloodWaterNode, time:Number) : void
      {
         this.updateTime(node,time);
         this.updateHeight(node);
         this.updatePoints(node,time);
      }
      
      private function updateTime(node:FloodWaterNode, time:Number) : void
      {
         node.water.time += time * node.water.speed;
         while(node.water.time >= 3.141592653589793 * 2)
         {
            node.water.time -= 3.141592653589793 * 2;
         }
      }
      
      private function updateHeight(node:FloodWaterNode) : void
      {
         var height:Number = Math.sin(node.water.time) * node.water.magnitude;
         node.water.height += height;
      }
      
      private function updatePoints(node:FloodWaterNode, time:Number) : void
      {
         var i:uint = 0;
         var water:WaterPoint = null;
         this.resetPoints(node);
         var waterHeight:Number = node.water.box.bottom - node.water.height;
         for(i = 0; i < node.water.points.size; )
         {
            water = node.water.points.itemAt(i);
            this.updateWaterTime(water,time);
            this.updateWaterHeight(water,waterHeight);
            i++;
         }
         this.drawWater(node);
      }
      
      private function updateWaterTime(water:WaterPoint, time:Number) : void
      {
         water.time += time * Utils.randInRange(2,10);
         while(water.time >= 3.141592653589793 * 2)
         {
            water.time -= 3.141592653589793 * 2;
         }
      }
      
      private function updateWaterHeight(water:WaterPoint, waterHeight:Number) : void
      {
         water.point.y = waterHeight + Math.sin(water.time) * water.magnitude;
      }
      
      private function resetPoints(node:FloodWaterNode) : void
      {
         var i:uint = 0;
         var x:Number = NaN;
         var y:Number = NaN;
         var water:WaterPoint = null;
         if(!node.water.resetPoints)
         {
            return;
         }
         var offsetX:Number = node.water.box.width / (node.water.numPoints - 1);
         offsetX = (node.water.box.width + offsetX * 0.5) / (node.water.numPoints - 1);
         for(i = 0; i < node.water.numPoints; )
         {
            x = node.water.box.left + offsetX * i;
            y = node.water.box.bottom - node.water.height;
            water = new WaterPoint(x,y);
            node.water.points.add(water);
            i++;
         }
         node.water.resetPoints = false;
      }
      
      private function drawWater(node:FloodWaterNode) : void
      {
         var next:WaterPoint = null;
         var i:uint = 0;
         var mX:Number = NaN;
         var mY:Number = NaN;
         var graphics:Graphics = Sprite(node.display.displayObject).graphics;
         graphics.clear();
         graphics.beginFill(26367,0.5);
         var first:WaterPoint = node.water.points.first;
         var current:WaterPoint = node.water.points.first;
         graphics.moveTo(first.point.x,first.point.y);
         for(i = 0; i < node.water.points.size - 1; )
         {
            current = node.water.points.itemAt(i);
            next = node.water.points.itemAt(i + 1);
            mX = (current.point.x + next.point.x) / 2;
            mY = (current.point.y + next.point.y) / 2;
            graphics.curveTo(current.point.x,current.point.y,mX,mY);
            i++;
         }
         graphics.lineTo(node.water.box.right,node.water.box.bottom);
         graphics.lineTo(node.water.box.left,node.water.box.bottom);
         current = node.water.points.first;
         graphics.lineTo(first.point.x,first.point.y);
         graphics.endFill();
      }
   }
}

