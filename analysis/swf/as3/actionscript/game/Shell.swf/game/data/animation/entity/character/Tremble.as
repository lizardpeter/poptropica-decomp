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
   
   public class Tremble extends Default
   {
      
      private const LABEL_START_SWEAT:String = "startSweat";
      
      private const LABEL_STOP_SWEAT:String = "stopSweat";
      
      private const EMITTER_ID:String = "sweat";
      
      [Inject]
      public var _groupManager:GroupManager;
      
      public function Tremble()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/tremble.xml";
         super.systems = [ParticleSystem];
         super.components = [Emitter];
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc2_:Entity = null;
         if(super.isAnimateChar(param1))
         {
            _loc2_ = _groupManager.getEntityById("sweat",null,param1);
            if(_loc2_ == null)
            {
               addSweat(param1);
            }
            else
            {
               _loc2_.get(Emitter).remove = false;
            }
         }
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc3_:Entity = _groupManager.getEntityById("sweat",null,param1);
         if(_loc3_)
         {
            if(param2 == "beginning")
            {
               Sweat(_loc3_.get(Emitter).emitter).counter.stop();
            }
            else if(param2 == "startSweat")
            {
               Sweat(_loc3_.get(Emitter).emitter).counter.resume();
            }
            else if(param2 == "stopSweat")
            {
               Sweat(_loc3_.get(Emitter).emitter).counter.stop();
            }
         }
      }
      
      override public function remove(param1:Entity) : void
      {
         var _loc2_:Entity = _groupManager.getEntityById("sweat",null,param1);
         if(_loc2_)
         {
            _loc2_.get(Emitter).remove = true;
         }
      }
      
      private function addSweat(param1:Entity) : void
      {
         var _loc3_:Spatial = CharUtils.getJoint(param1,"head").get(Spatial);
         var _loc4_:Sweat = new Sweat();
         _loc4_.init();
         _loc4_.counter.stop();
         var _loc6_:Group = OwningGroup(param1.get(OwningGroup)).group;
         var _loc2_:DisplayObjectContainer = Display(param1.get(Display)).displayObject;
         var _loc5_:Entity = EmitterCreator.create(_loc6_,_loc2_,_loc4_,0,0,param1,"sweat",_loc3_);
      }
   }
}

