package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Pop;
   import game.data.animation.entity.character.Sword;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.SneezePowder;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class HypnoPowder extends SpecialAbility
   {
      
      private var _emitter:Object;
      
      private var _emitterEntity:Entity;
      
      private var _lookData:LookData;
      
      private var _holder:Sprite;
      
      private var _speedX:Number;
      
      private var _group:Group;
      
      public function HypnoPowder()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var lookAspect:LookAspectData = null;
         if(!super.data.isActive)
         {
            _lookData = new LookData();
            lookAspect = new LookAspectData("facial","mc_hypno_eyes");
            _lookData.applyAspect(lookAspect);
            CharUtils.lockControls(node.entity,true,false);
            super.setActive(true);
            CharUtils.setAnim(node.entity,Sword);
            CharUtils.getTimeline(node.entity).handleLabel("fire",addParticles);
            CharUtils.getTimeline(node.entity).handleLabel("ending",returnControl);
         }
      }
      
      private function addParticles() : void
      {
         var container:DisplayObjectContainer = super.entity.get(Display).container;
         var handspatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charspatial:Spatial = super.entity.get(Spatial);
         var xPos:Number = -(handspatial.x * charspatial.scale);
         var yPos:Number = handspatial.y * charspatial.scale;
         var direction:String = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
         if(direction == "left")
         {
            _speedX = -90;
         }
         else
         {
            _speedX = 90;
         }
         _emitter = new SneezePowder();
         _emitter.init(_speedX);
         _emitterEntity = EmitterCreator.create(group,container,_emitter as Emitter2D,xPos,yPos,null,"HypnoPowder",charspatial,true,true);
      }
      
      private function returnControl() : void
      {
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
         checkNPCProximity(super.entity);
         super.setActive(false);
      }
      
      private function checkNPCProximity(character:Entity) : void
      {
         var i:int = 0;
         var distance:Number = NaN;
         var inSceneNpcs:Vector.<Entity> = (character.get(OwningGroup).group.getGroupById("characterGroup") as CharacterGroup).getCharactersInView();
         var spatial:Spatial = character.get(Spatial);
         var offset:Spatial = new Spatial(spatial.x + _speedX * 2,spatial.y);
         if(inSceneNpcs)
         {
            for(i = 0; i < inSceneNpcs.length; )
            {
               distance = getDistance(offset,inSceneNpcs[i].get(Spatial));
               if(distance < 150)
               {
                  SkinUtils.applyLook(inSceneNpcs[i],_lookData,false);
                  CharUtils.setAnim(inSceneNpcs[i],Pop);
               }
               i++;
            }
         }
      }
      
      private function getDistance(spatial1:Spatial, spatial2:Spatial) : Number
      {
         return Math.sqrt((spatial1.x - spatial2.x) * (spatial1.x - spatial2.x) + (spatial1.y - spatial2.y) * (spatial1.y - spatial2.y));
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_emitterEntity)
         {
            node.owning.group.removeEntity(_emitterEntity);
            _emitter = null;
            _emitterEntity = null;
         }
      }
   }
}

