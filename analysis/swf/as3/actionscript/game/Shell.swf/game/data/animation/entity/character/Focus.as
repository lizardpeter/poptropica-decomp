package game.data.animation.entity.character
{
   import ash.core.Entity;
   
   public class Focus extends Default
   {
      
      private const LABEL_TRIGGER:String = "trigger";
      
      public function Focus()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/focus.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         if(param2 == "trigger")
         {
         }
      }
   }
}

