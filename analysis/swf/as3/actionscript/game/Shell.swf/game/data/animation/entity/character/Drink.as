package game.data.animation.entity.character
{
   public class Drink extends Default
   {
      
      private const LABEL_SET_COLOR:String = "setColor";
      
      public function Drink()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/drink.xml";
         super.creatureXmlPath = "entity/character/animation/creature/drink.xml";
      }
   }
}

