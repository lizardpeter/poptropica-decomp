package game.data.animation.entity.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.managers.GroupManager;
   import flash.display.DisplayObjectContainer;
   import game.components.Emitter;
   import game.creators.entity.EmitterCreator;
   import game.particles.emitter.characterAnimations.Sweat;
   import game.systems.ParticleSystem;
   import game.util.CharUtils;
   
   public class Push extends Default
   {
      
      private const LABEL_START_PARTICLES:String = "startParticles";
      
      private const EMITTER_ID:String = "sweat";
      
      [Inject]
      public var _groupManager:GroupManager;
      
      public function Push()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/push.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/push.xml";
         super.creatureXmlPath = "entity/character/animation/creature/navigation/push.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc2_:Entity = _groupManager.getEntityById("sweat",null,param1);
         if(_loc2_ == null)
         {
            addSweat(param1,"sweat");
         }
         else
         {
            _loc2_.get(Emitter).remove = false;
         }
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc3_:Entity = _groupManager.getEntityById("sweat",null,param1);
         if(param2 == "startParticles")
         {
            addComponentsTo(param1);
         }
      }
      
      override public function remove(param1:Entity) : void
      {
         var _loc2_:Entity = _groupManager.getEntityById("sweat",null,param1);
         _loc2_.get(Emitter).remove = true;
      }
      
      private function addSweat(param1:Entity, param2:String) : void
      {
         var _loc4_:Spatial = CharUtils.getJoint(param1,"head").get(Spatial);
         var _loc5_:Sweat = new Sweat();
         _loc5_.init();
         var _loc7_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc3_:DisplayObjectContainer = Display(param1.get(Display)).displayObject;
         var _loc6_:Entity = EmitterCreator.create(_loc7_,_loc3_,_loc5_,0,0,param1,param2,_loc4_);
      }
   }
}

