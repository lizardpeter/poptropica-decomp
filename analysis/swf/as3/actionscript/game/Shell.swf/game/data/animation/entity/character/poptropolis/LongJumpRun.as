package game.data.animation.entity.character.poptropolis
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.managers.GroupManager;
   import flash.display.DisplayObjectContainer;
   import game.components.Emitter;
   import game.components.audio.HitAudio;
   import game.components.motion.Edge;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Default;
   import game.particles.emitter.characterAnimations.Dust;
   import game.systems.ParticleSystem;
   import game.util.PerformanceUtils;
   
   public class LongJumpRun extends Default
   {
      
      private const LABEL_START_RUN:String = "startRun";
      
      [Inject]
      public var _shellApi:ShellApi;
      
      [Inject]
      public var _groupManager:GroupManager;
      
      private const EMITTER_ID:String = "dust";
      
      public function LongJumpRun()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/poptropolis/longJumpRun.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc2_:Entity = null;
         var _loc3_:Emitter = null;
         if(PerformanceUtils.qualityLevel > 50)
         {
            _loc2_ = _groupManager.getEntityById("dust",null,param1);
            if(_loc2_ == null)
            {
               addEmitter(param1);
            }
            else
            {
               _loc3_ = _loc2_.get(Emitter);
               _loc3_.emitter.counter.resume();
               _loc3_.remove = false;
            }
         }
      }
      
      override public function remove(param1:Entity) : void
      {
         var _loc3_:Emitter = null;
         var _loc2_:Entity = _groupManager.getEntityById("dust",null,param1);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.get(Emitter);
            _loc3_.remove = true;
         }
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc4_:Entity = null;
         var _loc5_:Emitter = null;
         var _loc3_:HitAudio = param1.get(HitAudio);
         if(_loc3_ != null)
         {
            if(param2 == "step")
            {
               _loc3_.active = true;
               _loc3_.action = "step";
            }
         }
         if(PerformanceUtils.qualityLevel >= 60)
         {
            if(param2 == "startRun")
            {
               _loc4_ = _groupManager.getEntityById("dust",null,param1);
               if(_loc4_ == null)
               {
                  addEmitter(param1);
               }
               else
               {
                  _loc5_ = _loc4_.get(Emitter);
                  _loc5_.emitter.counter.resume();
                  _loc5_.remove = false;
               }
            }
         }
      }
      
      private function addEmitter(param1:Entity) : Entity
      {
         var _loc3_:Spatial = param1.get(Spatial);
         var _loc5_:Dust = new Dust();
         _loc5_.init(_loc3_);
         var _loc6_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc2_:DisplayObjectContainer = Display(param1.get(Display)).container;
         return EmitterCreator.create(_loc6_,_loc2_,_loc5_,0,Edge(param1.get(Edge)).rectangle.bottom,param1,"dust",_loc3_);
      }
   }
}

