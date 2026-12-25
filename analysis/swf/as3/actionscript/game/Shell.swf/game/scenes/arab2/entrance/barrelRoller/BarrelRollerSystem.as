package game.scenes.arab2.entrance.barrelRoller
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.collider.ZoneCollider;
   import game.components.motion.SceneObjectMotion;
   import game.creators.entity.EmitterCreator;
   import game.creators.motion.SceneObjectCreator;
   import game.creators.scene.HitCreator;
   import game.data.animation.entity.character.Place;
   import game.data.scene.hit.HazardHitData;
   import game.data.scene.hit.HitAudioData;
   import game.data.sound.SoundData;
   import game.particles.emitter.characterAnimations.Dust;
   import game.systems.GameSystem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.PerformanceUtils;
   import game.util.Utils;
   import org.flintparticles.common.counters.Random;
   
   public class BarrelRollerSystem extends GameSystem
   {
      
      private var _sceneObjectCreator:SceneObjectCreator = new SceneObjectCreator();
      
      private var _hitCreator:HitCreator = new HitCreator();
      
      public function BarrelRollerSystem()
      {
         super(BarrelRollerNode,updateNode);
      }
      
      private function updateNode(node:BarrelRollerNode, time:Number) : void
      {
         if(node.roller._manualRoll)
         {
            node.roller._manualRoll = false;
            this.animate(node);
         }
         if(node.roller._automaticRoll)
         {
            node.roller.time += time;
            if(node.roller.time >= node.roller.wait)
            {
               node.roller.time = 0;
               node.roller.wait = Utils.randNumInRange(node.roller.minWait,node.roller.maxWait);
               this.animate(node);
            }
         }
      }
      
      private function animate(node:BarrelRollerNode) : void
      {
         CharUtils.setAnim(node.entity,Place);
         node.timeline.handleLabel("trigger",Command.create(doABarrelRoll,node));
      }
      
      private function doABarrelRoll(node:BarrelRollerNode) : void
      {
         var hitData:HazardHitData = null;
         var barrelSpatial:Spatial = null;
         var emitter:Dust = null;
         var _loc4_:Sprite = BitmapUtils.createBitmapSprite(node.roller.barrelDisplay,1,null,true,0,node.roller.barrelBitmapData);
         node.display.displayObject.parent.addChild(_loc4_);
         var _loc2_:Entity = _sceneObjectCreator.createCircle(_loc4_,0.2,node.display.displayObject.parent,node.spatial.x,node.spatial.y,null,null,null,node.entity.group);
         _loc2_.add(new ZoneCollider());
         _loc2_.add(new Id("barrel" + Math.random().toFixed(4)));
         _loc2_.add(new AudioRange(1000));
         var audio:Audio = new Audio();
         audio.play("effects/wood_barrel_roll_01_loop.mp3",true,["effects"]);
         _loc2_.add(audio);
         var hitAudioData:HitAudioData = new HitAudioData();
         var soundData:SoundData = new SoundData();
         soundData.type = "effects";
         soundData.action = "impact";
         soundData.asset = "effects/wood_heavy_impact_01.mp3";
         soundData.baseVolume = 1;
         soundData.modifiers = ["effects"];
         soundData.event = "default";
         soundData.id = "barrel";
         soundData.loop = false;
         hitAudioData.currentActions["impact"] = soundData;
         _loc2_.add(hitAudioData);
         if(node.roller.makeHazard)
         {
            hitData = new HazardHitData();
            hitData.type = "thiefHit";
            hitData.knockBackCoolDown = 0.75;
            hitData.knockBackVelocity = new Point(1800,500);
            hitData.velocityByHitAngle = false;
            _hitCreator.makeHit(_loc2_,"hazard",hitData,node.entity.group);
         }
         var sceneObjectMotion:SceneObjectMotion = _loc2_.get(SceneObjectMotion);
         sceneObjectMotion.platformFriction = 0;
         var rollVelocity:Number = node.roller.rollVelocity;
         if(node.spatial.scaleX >= 0)
         {
            rollVelocity *= -1;
         }
         var motion:Motion = _loc2_.get(Motion);
         motion.velocity.x = rollVelocity;
         motion.restVelocity = 0;
         if(PerformanceUtils.qualityLevel >= 50)
         {
            barrelSpatial = _loc2_.get(Spatial);
            emitter = new Dust();
            emitter.init(barrelSpatial);
            emitter.counter = new Random(5,20);
            EmitterCreator.create(node.entity.group,node.display.displayObject.parent,emitter,0,40,_loc2_,null,barrelSpatial);
         }
      }
   }
}

