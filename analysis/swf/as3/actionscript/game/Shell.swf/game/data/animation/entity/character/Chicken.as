package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.timeline.Timeline;
   
   public class Chicken extends Default
   {
      
      private const LABEL_LOOP:String = "loop";
      
      private var cycles:Number = 0;
      
      public function Chicken()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/chicken.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc3_:Timeline = null;
         var _loc4_:String = param2;
         if("loop" === _loc4_)
         {
            if(cycles < 3)
            {
               cycles = cycles + 1;
            }
            else
            {
               _loc3_ = Timeline(param1.get(Timeline));
               _loc3_.gotoAndPlay("chicken");
               cycles = 0;
            }
         }
      }
   }
}

