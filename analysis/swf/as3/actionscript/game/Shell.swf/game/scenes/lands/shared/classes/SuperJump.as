package game.scenes.lands.shared.classes
{
   import ash.core.Entity;
   import engine.components.Motion;
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMovement;
   import game.data.animation.entity.character.Default;
   import game.util.AudioUtils;
   
   public class SuperJump extends Default
   {
      
      public function SuperJump()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/superJump.xml";
      }
      
      override public function reachedFrameLabel(entity:Entity, label:String) : void
      {
         if(label == "trigger")
         {
            this.doHammerJump(entity);
         }
      }
      
      private function doHammerJump(entity:Entity) : void
      {
         var fsmControl:FSMControl = entity.get(FSMControl);
         if(fsmControl)
         {
            fsmControl.active = true;
         }
         var charMovement:CharacterMovement = entity.get(CharacterMovement);
         if(charMovement)
         {
            charMovement.active = true;
         }
         AudioUtils.play(entity.group,"effects/electric_zap_06.mp3",1,false,"effects");
         AudioUtils.play(entity.group,"effects/thunder_clap_03.mp3",1,false,"effects");
         var motion:Motion = entity.get(Motion);
         motion.velocity.y = -1200;
      }
   }
}

