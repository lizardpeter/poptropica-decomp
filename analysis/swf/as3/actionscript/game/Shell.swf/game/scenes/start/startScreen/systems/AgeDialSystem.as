package game.scenes.start.startScreen.systems
{
   import com.greensock.easing.Back;
   import flash.text.TextField;
   import game.scenes.start.startScreen.nodes.AgeDialNode;
   import game.systems.GameSystem;
   
   public class AgeDialSystem extends GameSystem
   {
      
      public function AgeDialSystem()
      {
         super(AgeDialNode,updateNode,nodeAdded);
      }
      
      private function updateNode(node:AgeDialNode, time:Number) : void
      {
         var index:int = 0;
         if(node.dial.up || node.dial.down)
         {
            if(node.dial.locked)
            {
               node.dial.up = false;
               node.dial.down = false;
               return;
            }
            index = int(node.dial.current.name.replace(node.dial.prefix,""));
            switch(index)
            {
               case 0:
                  this.setText(node,1);
                  if(node.dial.up)
                  {
                     this.moveNumbers(node,-node.dial.offsetY);
                     node.dial.current = node.display.displayObject[node.dial.prefix + "1"];
                  }
                  else
                  {
                     this.moveNumbers(node,node.dial.offsetY);
                     node.dial.current = node.display.displayObject[node.dial.prefix + "1"];
                  }
                  break;
               case 1:
                  this.setText(node,0);
                  if(node.dial.up)
                  {
                     this.moveNumbers(node,-node.dial.offsetY);
                     node.dial.current = node.display.displayObject[node.dial.prefix + "0"];
                     break;
                  }
                  this.moveNumbers(node,node.dial.offsetY);
                  node.dial.current = node.display.displayObject[node.dial.prefix + "0"];
            }
         }
      }
      
      private function setText(node:AgeDialNode, index:int) : void
      {
         var offscreenText:TextField = node.display.displayObject[node.dial.prefix + index];
         var number:int = int(node.dial.current.text);
         if(node.dial.up)
         {
            offscreenText.y = node.dial.centerY + node.dial.offsetY;
            if(--number < 0)
            {
               number += 10;
            }
         }
         else
         {
            offscreenText.y = node.dial.centerY - node.dial.offsetY;
            if(++number > 9)
            {
               number -= 10;
            }
         }
         offscreenText.text = number.toString();
      }
      
      private function moveNumbers(node:AgeDialNode, offsetY:Number) : void
      {
         var text:TextField = null;
         node.dial.locked = true;
         node.dial.up = false;
         node.dial.down = false;
         var duration:Number = 0.2;
         text = node.display.displayObject[node.dial.prefix + "0"];
         node.tween.to(text,duration,{
            "y":text.y + offsetY,
            "ease":Back.easeInOut,
            "onComplete":this.unlock,
            "onCompleteParams":[node]
         });
         text = node.display.displayObject[node.dial.prefix + "1"];
         node.tween.to(text,duration,{
            "y":text.y + offsetY,
            "ease":Back.easeInOut
         });
      }
      
      private function unlock(node:AgeDialNode) : void
      {
         node.dial.locked = false;
      }
      
      private function nodeAdded(node:AgeDialNode) : void
      {
         node.dial.current = node.display.displayObject[node.dial.prefix + "0"];
      }
   }
}

