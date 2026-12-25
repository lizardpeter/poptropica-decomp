package game.systems.entity.character.part
{
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.nodes.entity.character.part.FlipPartNode;
   import game.systems.GameSystem;
   
   public class FlipPartSystem extends GameSystem
   {
      
      public function FlipPartSystem()
      {
         super(FlipPartNode,updateNode);
         super._defaultPriority = 92;
      }
      
      private function updateNode(param1:FlipPartNode, param2:Number) : void
      {
         var _loc3_:Spatial = param1.parent.parent.get(Spatial);
         var _loc4_:MovieClip = param1.flipPart.instanceData.getInstanceFrom(param1.display.displayObject) as MovieClip;
         if(_loc4_ != null && _loc3_ != null)
         {
            if(_loc3_.scaleX < 0)
            {
               if(_loc4_.currentFrame != 2)
               {
                  _loc4_.gotoAndStop(2);
               }
            }
            else if(_loc4_.currentFrame != 1)
            {
               _loc4_.gotoAndStop(1);
            }
         }
      }
   }
}

