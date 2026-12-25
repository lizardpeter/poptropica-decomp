package game.scenes.carrot.shared.rabbotEars.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.Sprite;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.carrot.shared.rabbotEars.components.Current;
   import game.scenes.carrot.shared.rabbotEars.nodes.CurrentNode;
   
   public class CurrentSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var _timeDampener:Number;
      
      public function CurrentSystem(timeDampener:Number = 1)
      {
         super();
         super._defaultPriority = 2;
         _timeDampener = timeDampener;
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         _nodes = systemsManager.getNodeList(CurrentNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME * _timeDampener;
      }
      
      override public function update(time:Number) : void
      {
         var node:CurrentNode = null;
         var current:Current = null;
         var display:Sprite = null;
         var pointX:Number = NaN;
         var pointY:Number = NaN;
         var offset:int = 0;
         var i:int = 0;
         node = _nodes.head;
         while(node)
         {
            display = Sprite(node.display.displayObject);
            current = node.current;
            if(current)
            {
               if(current.baseY < -current.maxHeight)
               {
                  current.baseY = 0;
                  current.curWidth = current.minWidth;
               }
               current.baseY -= current.hStep;
               current.curWidth += current.wStep;
               current.space = current.curWidth / current.segments;
               display.graphics.clear();
               display.graphics.lineStyle(current.thickness,current.color,Math.random() * 100);
               offset = 0;
               pointX = -current.curWidth / 2;
               pointY = current.baseY + Math.random() * offset - offset / 2;
               display.graphics.moveTo(pointX,pointY);
               for(i = -current.segments / 2; i <= current.segments / 2; )
               {
                  offset = 4 * current.maxOffset / (1 + Math.abs(current.mid + Math.abs(i)));
                  pointX = current.space * i;
                  pointY = current.baseY + Math.random() * offset - offset / 2;
                  display.graphics.lineTo(pointX,pointY);
                  i++;
               }
            }
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(CurrentNode);
         _nodes = null;
      }
   }
}

