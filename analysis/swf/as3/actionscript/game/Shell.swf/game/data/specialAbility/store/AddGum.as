package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.specialAbility.character.BubbleGum;
   import game.creators.entity.EmitterCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.CinnamonGum;
   import game.particles.emitter.specialAbility.ClassicGum;
   import game.particles.emitter.specialAbility.ShamrockGum;
   import game.particles.emitter.specialAbility.SpookGum;
   import game.particles.emitter.specialAbility.WinterGum;
   import game.particles.emitter.specialAbility.WinterGumTrail;
   import game.systems.specialAbility.character.BubbleGumSystem;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class AddGum extends SpecialAbility
   {
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      public var _particleClass:Class;
      
      public var _particleFilePath:String;
      
      public var _trailsClass:Class;
      
      private var prevMouth:*;
      
      private var gumEntity:Entity;
      
      private var bubbleGumSystem:BubbleGumSystem;
      
      private var classicGumParticles:ClassicGum;
      
      private var cinnamonGumParticles:CinnamonGum;
      
      private var winterGumParticles:WinterGum;
      
      private var spookGumParticles:SpookGum;
      
      private var shamrockGum:ShamrockGum;
      
      private var particles:WinterGumTrail;
      
      public function AddGum()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         prevMouth = SkinUtils.getLookAspect(node.entity,"mouth",true).value;
         SkinUtils.setSkinPart(node.entity,"mouth","gum",true);
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.group.getSystem(BubbleGumSystem))
         {
            bubbleGumSystem = new BubbleGumSystem();
            super.group.addSystem(bubbleGumSystem);
         }
         super.loadAsset(_swfPath,loadComplete);
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         var xPos:Number = NaN;
         var display:Display = null;
         var spatial:Spatial = null;
         var emitter:Object = null;
         var trailsEmitter:Entity = null;
         if(clip == null)
         {
            return;
         }
         clip.gotoAndStop(1);
         var charspatial:Spatial = super.entity.get(Spatial);
         var direction:String = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
         if(direction == "left")
         {
            xPos = charspatial.x - 25;
         }
         else
         {
            xPos = charspatial.x + 25;
         }
         var yPos:Number = charspatial.y - 25;
         clip.x = xPos;
         clip.y = yPos;
         gumEntity = EntityUtils.createMovingTimelineEntity(entity.group,clip,EntityUtils.getDisplayObject(entity).parent);
         gumEntity.get(Spatial).scaleX = 0;
         gumEntity.get(Spatial).scaleY = 0;
         var gum:BubbleGum = new BubbleGum(gumEntity,_particleClass);
         gumEntity.add(gum);
         var motion:Motion = gumEntity.get(Motion);
         motion.acceleration = new Point(gum.ax,gum.ay);
         if(_trailsClass)
         {
            display = gumEntity.get(Display);
            spatial = gumEntity.get(Spatial);
            emitter = new _trailsClass();
            emitter.init();
            trailsEmitter = EmitterCreator.create(gumEntity.group,display.container,emitter as Emitter2D,0,0,null,"trail",gumEntity.get(Spatial));
            gum.trailsEmitter = trailsEmitter;
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         SkinUtils.setSkinPart(node.entity,"mouth",prevMouth,true);
         SkinUtils.saveLook(node.entity);
      }
   }
}

