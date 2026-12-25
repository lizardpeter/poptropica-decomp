package game.data.animation.entity.character.poptropolis
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   import game.data.animation.entity.character.Default;
   
   public class PoleVaultAnim extends Default
   {
      
      private const LABEL_RUN:String = "run";
      
      private const LABEL_LAUNCH:String = "launch";
      
      private const LABEL_LANDING:String = "landing";
      
      public function PoleVaultAnim()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/poptropolis/poleVault.xml";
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

