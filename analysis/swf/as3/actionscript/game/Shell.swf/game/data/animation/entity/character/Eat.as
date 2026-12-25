package game.data.animation.entity.character
{
   import ash.core.Entity;
   
   public class Eat extends Default
   {
      
      private const LABEL_SIT:String = "sit";
      
      public function Eat()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/eat.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         if(param2 == "sit")
         {
         }
      }
   }
}

