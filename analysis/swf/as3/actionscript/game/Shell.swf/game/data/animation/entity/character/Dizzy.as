package game.data.animation.entity.character
{
   import engine.managers.GroupManager;
   import game.components.Emitter;
   import game.systems.ParticleSystem;
   
   public class Dizzy extends Default
   {
      
      private const LABEL_LOOP:String = "loop";
      
      private const LABEL_START_PARTICLES:String = "startParticles";
      
      private const EMITTER_ID:String = "stars";
      
      [Inject]
      public var _groupManager:GroupManager;
      
      public function Dizzy()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/dizzy.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
   }
}

