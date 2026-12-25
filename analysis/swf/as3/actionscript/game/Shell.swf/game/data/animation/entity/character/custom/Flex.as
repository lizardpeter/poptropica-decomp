package game.data.animation.entity.character.custom
{
   import game.data.animation.entity.character.Default;
   
   public class Flex extends Default
   {
      
      private const LABEL_TRIGGER:String = "trigger";
      
      public function Flex()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/limited/flex.xml";
      }
   }
}

