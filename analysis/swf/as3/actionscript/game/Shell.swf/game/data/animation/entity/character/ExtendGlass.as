package game.data.animation.entity.character
{
   import ash.core.Entity;
   
   public class ExtendGlass extends Default
   {
      
      private const LABEL_DRINK_2:String = "drink2";
      
      public function ExtendGlass()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/extendGlass.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         if(param2 == "drink2")
         {
         }
      }
   }
}

