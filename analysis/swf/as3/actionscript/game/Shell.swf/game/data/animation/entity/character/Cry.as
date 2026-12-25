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
   import game.particles.emitter.characterAnimations.Tears;
   import game.systems.ParticleSystem;
   import game.util.CharUtils;
   
   public class Cry extends Default
   {
      
      private const LABEL_START_PARTICLES:String = "startParticles";
      
      private const LABEL_STOP_PARTICLES:String = "stopParticles";
      
      [Inject]
      public var _groupManager:GroupManager;
      
      private const RATE:Number = 5;
      
      private var _emitterID_L:String = "leftEyeTears";
      
      private var _emitterID_R:String = "rightEyeTears";
      
      public function Cry()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/cry.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc3_:Entity = _groupManager.getEntityById(_emitterID_L,null,param1);
         var _loc2_:Entity = _groupManager.getEntityById(_emitterID_R,null,param1);
         if(_loc3_ == null)
         {
            addTears(param1,_emitterID_L);
         }
         else
         {
            _loc3_.get(Emitter).remove = false;
         }
         if(_loc2_ == null)
         {
            addTears(param1,_emitterID_R);
         }
         else
         {
            _loc2_.get(Emitter).remove = false;
         }
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc3_:Entity = _groupManager.getEntityById(_emitterID_L,null,param1);
         var _loc4_:Entity = _groupManager.getEntityById(_emitterID_R,null,param1);
         if(param2 == "startParticles")
         {
            Tears(_loc3_.get(Emitter).emitter).rate = 5;
            Tears(_loc4_.get(Emitter).emitter).rate = 5;
         }
         else if(param2 == "stopParticles")
         {
            Tears(_loc3_.get(Emitter).emitter).rate = 0;
            Tears(_loc4_.get(Emitter).emitter).rate = 0;
         }
      }
      
      override public function remove(param1:Entity) : void
      {
         var _loc3_:Entity = _groupManager.getEntityById(_emitterID_L,null,param1);
         _loc3_.get(Emitter).remove = true;
         var _loc2_:Entity = _groupManager.getEntityById(_emitterID_R,null,param1);
         _loc2_.get(Emitter).remove = true;
      }
      
      private function addTears(param1:Entity, param2:String) : void
      {
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:Spatial = CharUtils.getJoint(param1,"head").get(Spatial);
         if(param2 == _emitterID_L)
         {
            _loc3_ = -60;
            _loc8_ = -1;
         }
         else
         {
            _loc3_ = 54;
            _loc8_ = 1;
         }
         var _loc5_:Tears = new Tears();
         _loc5_.init(_loc8_);
         var _loc9_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc4_:DisplayObjectContainer = Display(param1.get(Display)).displayObject;
         var _loc7_:Entity = EmitterCreator.create(_loc9_,_loc4_,_loc5_,_loc3_,0,param1,param2,_loc6_);
      }
   }
}

