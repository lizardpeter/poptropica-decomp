package game.scenes.testIsland.drewTest.systems
{
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.Point;
   import game.scenes.testIsland.drewTest.classes.LightningBolt;
   import game.scenes.testIsland.drewTest.nodes.LightningNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class LightningSystem extends GameSystem
   {
      
      public function LightningSystem()
      {
         super(LightningNode,updateNode);
      }
      
      public function updateNode(node:LightningNode, time:Number) : void
      {
         if(this.updateTime(node,time))
         {
            this.playAudio(node);
            this.createBolts(node);
         }
         this.updateBolts(node,time);
      }
      
      private function updateTime(node:LightningNode, time:Number) : Boolean
      {
         node.lightning.time -= time;
         if(node.lightning.time <= 0)
         {
            node.lightning.time = Utils.randNumInRange(node.lightning.minWait,node.lightning.maxWait);
            return true;
         }
         return false;
      }
      
      private function playAudio(node:LightningNode) : void
      {
         var array:Array = null;
         var number:int = 0;
         var thunder:String = null;
         if(node.lightning.audioChance > Math.random())
         {
            array = [1,3];
            number = int(array[Utils.randInRange(0,array.length - 1)]);
            thunder = "thunder_clap_0" + number + ".mp3";
            node.audio.play("effects/" + thunder);
         }
      }
      
      private function updateBolts(node:LightningNode, time:Number) : void
      {
         var i:uint = 0;
         var bolt:LightningBolt = null;
         this.updateBoltCount(node);
         for(i = 0; i < node.lightning.bolts.size; )
         {
            switch((bolt = node.lightning.bolts.itemAt(i)).state)
            {
               case "INIT_STATE":
                  this.createBolt(node,bolt);
                  break;
               case "STRIKE_STATE":
                  this.updateBoltStrike(bolt,time);
                  break;
               case "FLASH_STATE":
                  this.updateBoltFlash(bolt,time,node);
            }
            i++;
         }
      }
      
      private function updateBoltStrike(bolt:LightningBolt, time:Number) : void
      {
         bolt.time += time;
         if(bolt.time >= 0.03)
         {
            bolt.time = 0;
            bolt.numPoints += 2;
            bolt.shape.graphics.clear();
            if(bolt.numPoints > bolt.points.size)
            {
               bolt.numPoints = bolt.points.size;
               bolt.state = "FLASH_STATE";
            }
            this.drawBolt(bolt);
         }
      }
      
      private function updateBoltFlash(bolt:LightningBolt, time:Number, node:LightningNode) : void
      {
         bolt.time += time;
         if(bolt.time >= 0.07)
         {
            bolt.time = 0;
            bolt.numPoints = bolt.points.size;
            if(bolt.canFlash)
            {
               bolt.canFlash = false;
               bolt.shape.graphics.clear();
               if(bolt.numFlashes <= 0)
               {
                  node.lightning.dead.push(bolt);
               }
               bolt.numFlashes--;
            }
            else
            {
               bolt.canFlash = true;
               bolt.points.clear();
               this.resetBoltPoints(bolt,node);
               this.drawBolt(bolt);
            }
         }
      }
      
      private function updateBoltCount(node:LightningNode) : void
      {
         var bolt:LightningBolt = null;
         while(node.lightning.dead.length > 0)
         {
            bolt = node.lightning.dead.pop();
            node.lightning.bolts.remove(bolt);
            node.display.displayObject.removeChild(bolt.shape);
         }
      }
      
      private function createBolts(node:LightningNode) : void
      {
         var i:uint = 0;
         var shape:Shape = null;
         var numPoints:uint = 0;
         var numFlashes:int = 0;
         var bolt:LightningBolt = null;
         var numBolts:uint = uint(Utils.randInRange(node.lightning.minBolts,node.lightning.maxBolts));
         for(i = 0; i < numBolts; )
         {
            shape = new Shape();
            shape.x = Utils.randNumInRange(node.lightning.box.left,node.lightning.box.right);
            shape.y = node.lightning.box.top;
            numPoints = uint(Utils.randInRange(node.lightning.minBoltPoints,node.lightning.maxBoltPoints));
            numFlashes = Utils.randInRange(node.lightning.minFlashes,node.lightning.maxFlashes);
            bolt = new LightningBolt(shape,numPoints,numFlashes);
            node.lightning.bolts.add(bolt);
            node.display.displayObject.addChild(bolt.shape);
            i++;
         }
      }
      
      private function createBolt(node:LightningNode, bolt:LightningBolt) : void
      {
         this.resetBoltPoints(bolt,node);
         bolt.numPoints = 0;
         bolt.state = "STRIKE_STATE";
      }
      
      private function resetBoltPoints(bolt:LightningBolt, node:LightningNode) : void
      {
         var i:uint = 0;
         var x:Number = NaN;
         var y:Number = NaN;
         var point:Point = null;
         var offsetY:Number = node.lightning.box.bottom / (bolt.numPoints - 1);
         var offsetX:Number = Utils.randNumInRange(-20,20);
         for(i = 0; i < bolt.numPoints; )
         {
            x = Utils.randNumInRange(-40,40) + offsetX * i;
            y = offsetY * i;
            point = new Point(x,y);
            bolt.points.add(point);
            i++;
         }
      }
      
      private function drawBolt(bolt:LightningBolt) : void
      {
         this.drawBoltLine(bolt,15,26367,0.5);
         this.drawBoltLine(bolt,10,52479,0.5);
         this.drawBoltLine(bolt,5,16777215,1);
      }
      
      private function drawBoltLine(bolt:LightningBolt, thickness:Number, color:uint, alpha:Number) : void
      {
         var i:uint = 0;
         var previous:Point = null;
         var current:Point = null;
         var graphics:Graphics = bolt.shape.graphics;
         graphics.lineStyle(thickness,color,alpha);
         for(i = 1; i < bolt.numPoints; )
         {
            previous = bolt.points.itemAt(i - 1);
            current = bolt.points.itemAt(i);
            graphics.moveTo(previous.x,previous.y);
            graphics.lineTo(current.x,current.y);
            i++;
         }
      }
   }
}

