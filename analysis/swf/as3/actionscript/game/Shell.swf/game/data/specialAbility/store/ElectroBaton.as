package game.data.specialAbility.store
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import game.components.Emitter;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Sword;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.shrink.livingRoomShrunk.Particles.StaticElectricity;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   
   public class ElectroBaton extends SpecialAbility
   {
      
      private var emitterEntity:Entity;
      
      public var _animationClass:Class = Sword;
      
      public var _triggerFrame:String = "fire";
      
      public var _emitterContainer:String;
      
      public function ElectroBaton()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         var sparks:StaticElectricity = new StaticElectricity(new Rectangle(-50,-50,100,100),25,5,25,1,25);
         var container:DisplayObjectContainer = EntityUtils.getDisplayObject(SkinUtils.getSkinPartEntity(node.entity,"item"));
         if(_emitterContainer)
         {
            container = container["active_obj"][_emitterContainer];
         }
         emitterEntity = EmitterCreator.create(parent,container,sparks,0,0,null,"batonSparks",null,false);
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = null;
         if(!super.data.isActive)
         {
            currentState = CharUtils.getStateType(entity);
            if(currentState == "stand" || currentState == "climb")
            {
               setActive(true);
               CharUtils.lockControls(super.entity,true,false);
               CharUtils.setAnim(super.entity,_animationClass);
               CharUtils.getTimeline(super.entity).handleLabel("ending",completed);
               CharUtils.getTimeline(super.entity).handleLabel(_triggerFrame,zap);
            }
         }
      }
      
      private function zap() : void
      {
         var emitter:Emitter = emitterEntity.get(Emitter);
         emitter.resume = true;
         emitter.emitter.counter.resume();
      }
      
      private function completed() : void
      {
         super.setActive(false);
         Emitter(emitterEntity.get(Emitter)).emitter.counter.stop();
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
      }
   }
}

