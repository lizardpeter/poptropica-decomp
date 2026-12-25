package game.scenes.photoBoothIsland.startScreen.systems
{
   import flash.display.DisplayObject;
   import game.scenes.start.startScreen.nodes.OutlineNode;
   import game.systems.GameSystem;
   
   public class OutlineSystem extends GameSystem
   {
      
      public function OutlineSystem()
      {
         super(OutlineNode,updateNode);
         this._defaultPriority = 93;
      }
      
      private function updateNode(node:OutlineNode, time:Number) : void
      {
         var display:DisplayObject = node.display.displayObject;
         var outlines:Vector.<DisplayObject> = node.outline.outlines;
         if(!outlines)
         {
            return;
         }
         for each(var outline:DisplayObject in outlines)
         {
            outline.x = display.x;
            outline.y = display.y;
         }
      }
   }
}

