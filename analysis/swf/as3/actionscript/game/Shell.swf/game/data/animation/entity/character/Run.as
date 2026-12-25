package game.data.animation.entity.character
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
   import game.components.entity.collider.EmitterCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.Edge;
   import game.creators.entity.EmitterCreator;
   import game.data.scene.hit.EmitterHitData;
   import game.particles.emitter.characterAnimations.Dust;
   import game.systems.ParticleSystem;
   import game.util.PerformanceUtils;
   
   public class Run extends Default
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      [Inject]
      public var _groupManager:GroupManager;
      
      private const EMITTER_ID:String = "dust";
      
      public var ignoreEffects:Boolean = false;
      
      public function Run()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/run.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/run.xml";
         super.creatureXmlPath = "entity/character/animation/creature/navigation/run.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc3_:Entity = null;
         var _loc4_:Emitter = null;
         var _loc2_:EmitterCollider = param1.get(EmitterCollider);
         if(!ignoreEffects && PerformanceUtils.qualityLevel > 50)
         {
            if(super.isAnimateChar(param1) && !_loc2_)
            {
               _loc3_ = _groupManager.getEntityById("dust",null,param1);
               if(_loc3_ == null)
               {
                  addEmitter(param1);
               }
               else
               {
                  _loc4_ = _loc3_.get(Emitter);
                  _loc4_.emitter.counter.resume();
                  _loc4_.remove = false;
               }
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
         var _loc5_:EmitterHitData = null;
         var _loc4_:HitAudio = param1.get(HitAudio);
         var _loc3_:EmitterCollider = param1.get(EmitterCollider);
         var _loc6_:CurrentHit = param1.get(CurrentHit);
         if(_loc6_ != null)
         {
            if(_loc6_.hit)
            {
               _loc5_ = _loc6_.hit.get(EmitterHitData);
            }
         }
         if(_loc4_ != null)
         {
            if(param2 == "step")
            {
               _loc4_.active = true;
               _loc4_.action = "step";
            }
         }
         if(_loc3_)
         {
            if(param2 == "step")
            {
               _loc3_.setEmitterData(_loc5_,"step",true);
            }
         }
      }
      
      private function addEmitter(param1:Entity) : void
      {
         var _loc3_:Spatial = param1.get(Spatial);
         var _loc5_:Dust = new Dust();
         _loc5_.init(_loc3_);
         var _loc6_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc2_:DisplayObjectContainer = Display(param1.get(Display)).container;
         var _loc4_:Entity = EmitterCreator.create(_loc6_,_loc2_,_loc5_,0,Edge(param1.get(Edge)).rectangle.bottom,param1,"dust",_loc3_);
      }
   }
}

