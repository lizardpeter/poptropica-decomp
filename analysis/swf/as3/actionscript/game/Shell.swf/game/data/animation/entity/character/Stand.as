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
   import game.components.scene.Cold;
   import game.creators.entity.EmitterCreator;
   import game.particles.emitter.characterAnimations.Breath;
   import game.systems.ParticleSystem;
   
   public class Stand extends Default
   {
      
      private const LABEL_START_BREATH:String = "startBreath";
      
      private const LABEL_STOP_BREATH:String = "stopBreath";
      
      [Inject]
      public var _groupManager:GroupManager;
      
      private const EMITTER_ID:String = "breath";
      
      private const RATE:Number = 10;
      
      public function Stand()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/stand.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/stand.xml";
         super.creatureXmlPath = "entity/character/animation/creature/navigation/stand.xml";
         super.horseXmlPath = "entity/character/animation/horse/stand.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc2_:Entity = null;
         if(param1.has(Cold))
         {
            _loc2_ = getEmitter(param1,"breath");
            _loc2_.get(Emitter).remove = false;
         }
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc4_:Entity = null;
         var _loc3_:Breath = null;
         if(param1.has(Cold))
         {
            _loc4_ = getEmitter(param1,"breath");
            if(param2 == "startBreath")
            {
               _loc3_ = Breath(_loc4_.get(Emitter).emitter);
               Breath(_loc4_.get(Emitter).emitter).counter.resume();
            }
            else if(param2 == "stopBreath")
            {
               Breath(_loc4_.get(Emitter).emitter).counter.stop();
            }
         }
      }
      
      override public function remove(param1:Entity) : void
      {
         var _loc3_:Emitter = null;
         var _loc2_:Entity = _groupManager.getEntityById("breath",null,param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.get(Emitter);
            _loc3_.remove = true;
         }
      }
      
      private function getEmitter(param1:Entity, param2:String) : Entity
      {
         var _loc3_:Entity = _groupManager.getEntityById("breath",null,param1);
         if(_loc3_ == null)
         {
            _loc3_ = addEmitter(param1);
         }
         return _loc3_;
      }
      
      private function addEmitter(param1:Entity) : Entity
      {
         var _loc3_:Spatial = param1.get(Spatial);
         var _loc5_:Breath = new Breath();
         _loc5_.init(_loc3_,-20);
         var _loc6_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc2_:DisplayObjectContainer = Display(param1.get(Display)).container;
         return EmitterCreator.create(_loc6_,_loc2_,_loc5_,0,-22,param1,"breath",_loc3_);
      }
   }
}

