package game.data.animation.entity.character
{
   public class Attack extends Default
   {
      
      public static const TRIGGER:String = "trigger";
      
      public function Attack()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/attack.xml";
      }
   }
}

