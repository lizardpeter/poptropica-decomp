package game.scenes.myth.shared.systems
{
   import engine.components.Display;
   import flash.display.Sprite;
   import game.scenes.myth.shared.components.ElectrifyComponent;
   import game.scenes.myth.shared.nodes.ElectrifyNode;
   import game.systems.GameSystem;
   
   public class ElectrifySystem extends GameSystem
   {
      
      private var numSparks:int = 10;
      
      public function ElectrifySystem(sparks:int = 10)
      {
         super(ElectrifyNode,nodeUpdate);
         numSparks = sparks;
      }
      
      public function nodeUpdate(node:ElectrifyNode, time:Number) : void
      {
         var tempSprite:Vector.<Sprite> = undefined;
         var tempX:Vector.<Number> = undefined;
         var tempY:Vector.<Number> = undefined;
         var tempChild:Vector.<int> = undefined;
         var number:int = 0;
         var sprite:Sprite = null;
         var nextX:Number = NaN;
         var nextY:Number = NaN;
         var childNum:int = 0;
         var display:Display = null;
         var electrify:ElectrifyComponent = node.electrify;
         if(electrify.on)
         {
            tempSprite = new Vector.<Sprite>();
            tempX = new Vector.<Number>();
            tempY = new Vector.<Number>();
            tempChild = new Vector.<int>();
            display = node.display;
            if(electrify.shockDisplay)
            {
               display = electrify.shockDisplay;
            }
            for(number = 0; number < numSparks; )
            {
               sprite = electrify.sparks.pop();
               nextX = electrify.lastX.pop();
               nextY = electrify.lastY.pop();
               childNum = electrify.childNum.pop();
               nextX += Math.random() * 24 - 12;
               nextY += Math.random() * 24 - 12;
               sprite.graphics.lineTo(nextX,nextY);
               sprite.alpha -= Math.random() * 2 / 10;
               if(sprite.alpha <= 0)
               {
                  sprite = new Sprite();
                  sprite.name = "spark" + childNum;
                  sprite.alpha = 1;
                  nextX = Math.random() * display.displayObject.width - 0.5 * display.displayObject.width;
                  nextY = Math.random() * display.displayObject.height - 0.5 * display.displayObject.height;
                  sprite.graphics.lineStyle(1,16777215);
                  sprite.graphics.moveTo(nextX,nextY);
                  display.displayObject.removeChildAt(childNum);
                  display.displayObject.addChildAt(sprite,childNum);
               }
               tempSprite.push(sprite);
               tempX.push(nextX);
               tempY.push(nextY);
               tempChild.push(childNum);
               number++;
            }
            for(number = 0; number < numSparks; )
            {
               electrify.sparks.push(tempSprite.pop());
               electrify.lastX.push(tempX.pop());
               electrify.lastY.push(tempY.pop());
               electrify.childNum.push(tempChild.pop());
               number++;
            }
         }
      }
   }
}

