package game.data.animation.entity.character.poptropolis
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   import game.data.animation.entity.character.Default;
   
   public class JavelinAnim extends Default
   {
      
      private const LABEL_BREATHE:String = "breathe";
      
      private const LABEL_START_PARTICLES:String = "startParticles";
      
      private const LABEL_STOP_PARTICLES:String = "stopParticles";
      
      private const LABEL_START:String = "start";
      
      private const LABEL_RUN:String = "run";
      
      private const LABEL_TOSS:String = "toss";
      
      private const LABEL_THROW:String = "throw";
      
      private const LABEL_HURT:String = "hurt";
      
      public function JavelinAnim()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/poptropolis/javelin.xml";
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

