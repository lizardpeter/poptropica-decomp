package game.scenes.testIsland.drewTest.systems
{
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.scenes.testIsland.drewTest.classes.WindLine;
   import game.scenes.testIsland.drewTest.nodes.WindNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class WindSystem extends GameSystem
   {
      
      public function WindSystem()
      {
         super(WindNode,updateNode);
      }
      
      public function updateNode(node:WindNode, time:Number) : void
      {
         this.updateWindLines(node,time);
         this.drawWind(node);
      }
      
      private function updateWindLines(node:WindNode, time:Number) : void
      {
         var i:uint = 0;
         var line:WindLine = null;
         this.initializeWindLines(node);
         this.updateWindLineCount(node);
         for(i = 0; i < node.wind.windLines.size; )
         {
            line = node.wind.windLines.itemAt(i);
            switch(line.state)
            {
               case "INIT_STATE":
                  this.initializeWindLine(line,node);
                  break;
               case "MOVE_STATE":
                  this.updateWindLineMove(line,time,node);
                  break;
               case "SPIN_STATE":
                  this.updateWindLineSpin(line,time,node);
            }
            i++;
         }
      }
      
      private function initializeWindLines(node:WindNode) : void
      {
         if(!node.wind.initializeWindLines)
         {
            return;
         }
         while(node.wind.windLines.size < node.wind.numWindLines)
         {
            this.createWindLine(node,null);
         }
         node.wind.initializeWindLines = false;
      }
      
      private function updateWindLineCount(node:WindNode) : void
      {
         var line:WindLine = null;
         while(node.wind.dead.length > 0)
         {
            line = node.wind.dead.pop();
            if(node.wind.windLines.size > node.wind.numWindLines)
            {
               node.wind.windLines.remove(line);
            }
            else
            {
               this.createWindLine(node,line);
            }
         }
         while(node.wind.windLines.size < node.wind.numWindLines)
         {
            this.createWindLine(node,null);
         }
      }
      
      private function initializeWindLine(line:WindLine, node:WindNode) : void
      {
         var i:uint = 0;
         var point:Point = null;
         var x:Number = node.wind.box.left;
         var y:Number = Utils.randNumInRange(node.wind.box.top,node.wind.box.bottom);
         if(line.points.size > line.numPoints)
         {
            while(line.points.size > line.numPoints)
            {
               line.points.removeAt(line.numPoints);
            }
         }
         else if(line.points.size < line.numPoints)
         {
            while(line.points.size < line.numPoints)
            {
               line.points.add(new Point());
            }
         }
         i = 0;
         while(i < line.points.size)
         {
            point = line.points.itemAt(i);
            point.x = x;
            point.y = y;
            i++;
         }
         line.state = "MOVE_STATE";
      }
      
      private function updateWindLineMove(line:WindLine, time:Number, node:WindNode) : void
      {
         var front:Point = null;
         var back:Point = null;
         var i:uint = 0;
         for(i = line.points.size - 1; i > 0; )
         {
            front = line.points.itemAt(i - 1);
            back = line.points.itemAt(i);
            back.x = front.x;
            back.y = front.y;
            i--;
         }
         front = line.points.first;
         front.x = front.x + line.speed * time;
         front.y += line.offsetY;
         line.time += time;
         if(line.time > 0.1)
         {
            line.offsetY = (Math.random() - 0.5) * 5;
            line.time = 0;
         }
         back = line.points.last;
         if(back.x >= node.wind.box.right)
         {
            node.wind.dead.push(line);
         }
      }
      
      private function updateWindLineSpin(line:WindLine, time:Number, node:WindNode) : void
      {
      }
      
      private function createWindLine(node:WindNode, line:WindLine) : void
      {
         var numPoints:int = Utils.randInRange(node.wind.minWindLinePoints,node.wind.maxWindLinePoints);
         var speed:Number = Utils.randNumInRange(node.wind.minSpeed,node.wind.maxSpeed);
         if(line)
         {
            line.numPoints = numPoints;
            line.speed = speed;
            line.state = "INIT_STATE";
         }
         else
         {
            line = new WindLine(numPoints,speed);
            node.wind.windLines.add(line);
         }
      }
      
      private function drawWind(node:WindNode) : void
      {
         var i:uint = 0;
         var line:WindLine = null;
         var current:Point = null;
         var j:uint = 0;
         var graphics:Graphics = Sprite(node.display.displayObject).graphics;
         graphics.clear();
         graphics.lineStyle(15,16777215,0.05);
         for(i = 0; i < node.wind.windLines.size; )
         {
            line = node.wind.windLines.itemAt(i);
            current = line.points.first;
            graphics.moveTo(current.x,current.y);
            for(j = 1; j < line.points.size; )
            {
               current = line.points.itemAt(j);
               graphics.lineTo(current.x,current.y);
               j++;
            }
            i++;
         }
      }
   }
}

