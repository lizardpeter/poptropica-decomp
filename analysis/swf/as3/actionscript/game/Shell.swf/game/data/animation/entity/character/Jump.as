package game.data.animation.entity.character
{
   public class Jump extends Default
   {
      
      public function Jump()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/jump.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/jump.xml";
         super.creatureXmlPath = "entity/character/animation/creature/navigation/jump.xml";
      }
   }
}

