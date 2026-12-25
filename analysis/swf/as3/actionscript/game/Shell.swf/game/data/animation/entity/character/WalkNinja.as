package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   
   public class WalkNinja extends Default
   {
      
      private const LABEL_LOOP:String = "loop";
      
      public function WalkNinja()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/walkNinja.xml";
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

