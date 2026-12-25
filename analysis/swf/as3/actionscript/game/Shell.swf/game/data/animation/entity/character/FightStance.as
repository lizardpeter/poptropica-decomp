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
   import game.components.audio.HitAudio;
   import game.creators.entity.EmitterCreator;
   import game.particles.emitter.characterAnimations.Breath;
   import game.systems.ParticleSystem;
   import game.util.CharUtils;
   
   public class FightStance extends Default
   {
      
      private const LABEL_LOOP:String = "loop";
      
      private const LABEL_START_BREATH:String = "startBreath";
      
      private const LABEL_STOP_BREATH:String = "stopBreath";
      
      private const EMITTER_ID:String = "breath";
      
      [Inject]
      public var _groupManager:GroupManager;
      
      public function FightStance()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/fightStance.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc4_:Entity = _groupManager.getEntityById("breath",null,param1);
         if(param2 == "startBreath")
         {
            Breath(_loc4_.get(Emitter).emitter).counter.resume();
         }
         else if(param2 == "stopBreath")
         {
            Breath(_loc4_.get(Emitter).emitter).counter.stop();
         }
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
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc2_:Entity = _groupManager.getEntityById("breath",null,param1);
         if(_loc2_ == null)
         {
            addBreath(param1);
         }
         else
         {
            _loc2_.get(Emitter).remove = false;
         }
      }
      
      override public function remove(param1:Entity) : void
      {
         var _loc2_:Entity = _groupManager.getEntityById("breath",null,param1);
         _loc2_.get(Emitter).remove = true;
      }
      
      private function addBreath(param1:Entity) : void
      {
         var _loc4_:Spatial = CharUtils.getJoint(param1,"neck").get(Spatial);
         var _loc2_:Breath = new Breath();
         _loc2_.init(param1.get(Spatial));
         _loc2_.counter.stop();
         var _loc6_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc3_:DisplayObjectContainer = Display(param1.get(Display)).displayObject;
         var _loc5_:Entity = EmitterCreator.create(_loc6_,_loc3_,_loc2_,-20,-30,param1,"breath",_loc4_);
      }
   }
}

