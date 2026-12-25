package game.scenes.virusHunter.bloodStream
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.data.display.BitmapWrapper;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   import game.util.Utils;
   
   public class BloodStreamUpdateSystem extends GameSystem
   {
      
      public function BloodStreamUpdateSystem()
      {
         super(BloodStreamUpdateNode,updateNode);
      }
      
      public function updateNode(node:BloodStreamUpdateNode, time:Number) : void
      {
         var wrapper:BitmapWrapper = null;
         var sprite:Sprite = null;
         var i:int = 0;
         var bloodCell:BloodCell = null;
         var update:BloodStreamUpdate = node.bloodStreamUpdate;
         update.time = update.time + 1.5 * time;
         update.offsetX = 50 * Math.sin(update.time);
         update.offsetY = 50 * Math.sin(update.time * 0.5);
         var display:DisplayObject = node.display.displayObject;
         var shading:DisplayObject = display[update.shadingContainer];
         shading.x = update.offsetX;
         shading.y = update.offsetY;
         display.x += (-display.parent.mouseX - display.x) / 3 * time;
         display.y += (-display.parent.mouseY - display.y) / 3 * time;
         if(Math.abs(display.x) > 140)
         {
            display.x = display.x > 0 ? 140 : -140;
         }
         if(Math.abs(display.y) > 140)
         {
            display.y = display.y > 0 ? 140 : -140;
         }
         update.segmentWait += time;
         if(update.segmentWait > 0.5)
         {
            update.segmentWait -= 0.5;
            this.createSegment(node);
         }
         if(Math.random() < 0.05)
         {
            this.createBloodCell(node);
         }
         if(update.engaged)
         {
            update.velocityZ += 200 * time;
            if(update.velocityZ > 400)
            {
               update.velocityZ = 400;
            }
         }
         for(i = 0; i < update.bloodCells.length; )
         {
            bloodCell = update.bloodCells[i];
            sprite = bloodCell.wrapper.sprite;
            sprite.rotation = sprite.rotation + bloodCell.rotation * 30 * time;
            bloodCell.time += bloodCell.speed * 30 * time;
            sprite.scaleX = Math.sin(bloodCell.time);
            if(Math.abs(sprite.scaleX) < 0.2)
            {
               sprite.scaleX = 0.2;
            }
            sprite.z -= update.velocityZ * time;
            if(sprite.z < -40)
            {
               sprite.alpha -= 6 * time;
               if(sprite.alpha <= 0)
               {
                  update.bloodCells.splice(i,1);
                  i--;
                  sprite.parent.removeChild(sprite);
                  bloodCell.wrapper.destroy();
               }
            }
            else
            {
               sprite.alpha += 1.5 * time;
            }
            i++;
         }
         for(i = 0; i < update.segments.length; )
         {
            wrapper = update.segments[i];
            sprite = wrapper.sprite;
            sprite.z = sprite.z - update.velocityZ * time;
            if(sprite.z < -40)
            {
               sprite.alpha -= 3 * time;
               if(sprite.alpha <= 0)
               {
                  update.segments.splice(i,1);
                  i--;
                  sprite.parent.removeChild(sprite);
                  wrapper.destroy();
               }
            }
            else
            {
               sprite.alpha += 3 * time;
            }
            i++;
         }
      }
      
      private function createBloodCell(node:BloodStreamUpdateNode) : void
      {
         var bloodCell:BloodCell = new BloodCell();
         var wrapper:BitmapWrapper = DisplayUtils.convertToBitmapSprite(node.bloodStreamUpdate.bloodCell);
         node.bloodStreamUpdate.bloodCells.push(bloodCell);
         bloodCell.wrapper = wrapper;
         node.display.displayObject[node.bloodStreamUpdate.bloodCellContainer].addChildAt(wrapper.sprite,0);
         var shading:DisplayObject = node.display.displayObject[node.bloodStreamUpdate.shadingContainer];
         wrapper.sprite.x = shading.x + Utils.randNumInRange(-100,100);
         wrapper.sprite.y = shading.y + Utils.randNumInRange(-100,100);
         wrapper.sprite.alpha = 0;
         wrapper.sprite.rotation = Math.random() * 360;
         bloodCell.time = Math.random() * 2 * 3.141592653589793;
         bloodCell.speed = Math.random() * 0.1 + 0.05;
         bloodCell.rotation = Math.random() * 4 - 2;
         wrapper.sprite.z = 200;
      }
      
      private function createSegment(node:BloodStreamUpdateNode) : void
      {
         var wrapper:BitmapWrapper = DisplayUtils.convertToBitmapSprite(node.bloodStreamUpdate.segment);
         node.bloodStreamUpdate.segments.push(wrapper);
         node.display.displayObject[node.bloodStreamUpdate.segmentContainer].addChildAt(wrapper.sprite,0);
         var shading:DisplayObject = node.display.displayObject[node.bloodStreamUpdate.shadingContainer];
         wrapper.sprite.x = shading.x;
         wrapper.sprite.y = shading.y;
         wrapper.sprite.alpha = 0;
         wrapper.sprite.rotation = Math.random() * 360;
         wrapper.sprite.z = 100;
      }
   }
}

