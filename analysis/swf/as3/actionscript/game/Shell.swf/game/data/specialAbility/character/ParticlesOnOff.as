package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import game.creators.entity.EmitterCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class ParticlesOnOff extends SpecialAbility
   {
      
      public var required:Array = ["particleClass"];
      
      public var _particleClass:Class;
      
      public var _partType:String = "item";
      
      private var _particlesOn:Boolean = false;
      
      private var _partEntity:Entity;
      
      private var _emitter:Object;
      
      private var _emitterEntity:Entity;
      
      public function ParticlesOnOff()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(_particlesOn)
         {
            removeEmitter();
         }
         else
         {
            addEmitter();
         }
         _particlesOn = !_particlesOn;
      }
      
      private function addEmitter() : void
      {
         if(_emitter)
         {
            _partEntity.group.removeEntity(_emitterEntity);
            _emitterEntity = null;
            _emitter = null;
         }
         _emitter = new _particleClass();
         _emitter.init();
         _partEntity = CharUtils.getPart(super.entity,_partType);
         var container:DisplayObjectContainer = _partEntity.get(Display).displayObject;
         _emitterEntity = EmitterCreator.create(group,container,_emitter as Emitter2D,0,0);
      }
      
      private function removeEmitter() : void
      {
         _emitter.stopEmitter();
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_emitterEntity)
         {
            _partEntity.group.removeEntity(_emitterEntity);
         }
      }
   }
}

