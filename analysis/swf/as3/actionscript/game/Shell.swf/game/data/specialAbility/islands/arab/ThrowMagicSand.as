package game.data.specialAbility.islands.arab
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.Emitter;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.HazardCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.ValidHit;
   import game.components.motion.Edge;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Throw;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.GameScene;
   import game.scenes.arab1.shared.particles.EmberParticles;
   import game.scenes.arab2.shared.MagicSand;
   import game.scenes.arab2.shared.MagicSandGroup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   
   public class ThrowMagicSand extends SpecialAbility
   {
      
      private var _bomb:Entity;
      
      private var _container:DisplayObjectContainer;
      
      private var _isthrown:Boolean = false;
      
      private const FUZE_SOUND:String = "effects/lit_fuse_01_L.mp3";
      
      private const BOMB_PATH:String = "scenes/arab2/shared/magic_sand_particle.swf";
      
      private var sparkleEnt:Entity;
      
      private var _magicSandGroup:MagicSandGroup;
      
      private var _emberParticles:EmberParticles;
      
      public function ThrowMagicSand()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         _container = GameScene(super.group).hitContainer;
         _magicSandGroup = super.group.addChildGroup(new MagicSandGroup(_container)) as MagicSandGroup;
         this.loadAsset("scenes/arab2/shared/magic_sand_particle.swf",createBombParticle);
      }
      
      override public function removeSpecial(node:SpecialAbilityNode) : void
      {
         this.group.removeEntity(_bomb);
         super.removeSpecial(node);
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive && _bomb)
         {
            super.setActive(true);
            CharUtils.setAnim(super.entity,Throw);
            CharUtils.getTimeline(super.entity).handleLabel("trigger",bombThrow);
         }
      }
      
      private function createBombParticle(clip:MovieClip) : void
      {
         _bomb = EntityUtils.createMovingEntity(super.group,clip,super.entity.get(Display).container);
         MotionUtils.addColliders(_bomb,null,super.group);
         var bitmapCollider:BitmapCollider = _bomb.get(BitmapCollider);
         bitmapCollider.useEdge = true;
         _bomb.remove(HazardCollider);
         _bomb.add(new Edge(-15,-15,30,30));
         var ignoreHits:ValidHit = new ValidHit("ballPlatform");
         ignoreHits.inverse = true;
         _bomb.add(ignoreHits);
         var emberParticles:EmberParticles = new EmberParticles();
         EmitterCreator.create(super.group,_container,emberParticles,0,0,_bomb,"bombEmbers",_bomb.get(Spatial));
         emberParticles.init(super.group,16750848,16777113,1.5,30,-140,-5);
      }
      
      private function bombThrow() : void
      {
         _isthrown = true;
         var handSpatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charSpatial:Spatial = super.entity.get(Spatial);
         var direction:Number = 1;
         var xPos:Number = charSpatial.x - handSpatial.x * charSpatial.scale;
         var yPos:Number = charSpatial.y + handSpatial.y * charSpatial.scale;
         if(charSpatial.scaleX > 0)
         {
            xPos = charSpatial.x + handSpatial.x * charSpatial.scale;
            direction = -1;
         }
         _bomb.sleeping = false;
         var bombSpatial:Spatial = _bomb.get(Spatial);
         bombSpatial.x = xPos;
         bombSpatial.y = yPos;
         var entity:Entity = super.group.getEntityById("bombEmbers");
         EmberParticles(Emitter(entity.get(Emitter)).emitter).stream();
         var vel:Number = Math.random() * 50 + 150;
         var accel:Number = Math.random() * 50 + 500;
         var motion:Motion = _bomb.get(Motion);
         motion.rotationVelocity = 0;
         motion.velocity.setTo(vel * direction,-300);
         motion.acceleration.setTo(0,accel);
         motion.friction.setTo(0.4 * direction,0);
         motion.rotationAcceleration = 200 * -direction;
         AudioUtils.playSoundFromEntity(_bomb,"effects/lit_fuse_01_L.mp3",300,0.3,2,Quad.easeInOut);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var motion:Motion = null;
         var entity:Entity = null;
         var currHit:Entity = null;
         if(_bomb && _isthrown)
         {
            motion = _bomb.get(Motion);
            if(motion != null)
            {
               if(motion.velocity.y == 0)
               {
                  _bomb.sleeping = true;
                  entity = super.group.getEntityById("bombEmbers");
                  EmberParticles(Emitter(entity.get(Emitter)).emitter).stopPuff();
                  SceneUtil.addTimedEvent(super.group,new TimedEvent(0.1,1,blowUp));
                  if(_bomb.has(CurrentHit))
                  {
                     currHit = CurrentHit(_bomb.get(CurrentHit)).hit;
                  }
                  if(currHit != null)
                  {
                     if(currHit.has(MagicSand))
                     {
                        _magicSandGroup.applyMagicSandEffect(currHit);
                     }
                     else if(currHit.has(CurrentHit))
                     {
                        currHit = CurrentHit(currHit.get(CurrentHit)).hit;
                        if(currHit.has(MagicSand))
                        {
                           _magicSandGroup.applyMagicSandEffect(currHit);
                        }
                     }
                  }
                  super.setActive(false);
               }
            }
         }
      }
      
      private function blowUp() : void
      {
         _isthrown = false;
         _magicSandGroup.explodeAt(_bomb.get(Spatial));
      }
   }
}

