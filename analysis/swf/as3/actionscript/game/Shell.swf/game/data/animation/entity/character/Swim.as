package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   
   public class Swim extends Default
   {
      
      public function Swim()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/swim.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/swim.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc3_:HitAudio = param1.get(HitAudio);
         if(_loc3_ != null)
         {
            if(param2 == "step")
            {
               _loc3_.active = true;
               _loc3_.action = "step";
            }
         }
      }
   }
}

