package game.data.animation.entity.character
{
   public class Fall extends Default
   {
      
      public function Fall()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/fall.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/fall.xml";
         super.creatureXmlPath = "entity/character/animation/creature/navigation/fall.xml";
      }
   }
}

