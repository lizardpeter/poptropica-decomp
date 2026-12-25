package game.scenes.virusHunter.mouthShip.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.util.Command;
   import game.components.hit.Radial;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.mouthShip.MouthShip;
   import game.scenes.virusHunter.shared.nodes.SceneWeaponTargetNode;
   import game.systems.GameSystem;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class MouthTargetSystem extends GameSystem
   {
      
      private static const CALC_HIT:String = "stone_impact_01.mp3";
      
      public const TOOTH:String = "tooth";
      
      private var _scene:MouthShip;
      
      private var _events:VirusHunterEvents;
      
      public function MouthTargetSystem(scene:Scene, events:VirusHunterEvents)
      {
         super(SceneWeaponTargetNode,updateNode);
         _scene = scene as MouthShip;
         _events = events;
      }
      
      private function updateNode(node:SceneWeaponTargetNode, time:Number) : void
      {
         var id:String = null;
         var entity:Entity = null;
         var tween:* = null;
         var frame:uint = 0;
         var tooth:Entity = null;
         var timeline:Timeline = null;
         var toothSpatial:Spatial = null;
         var hazardEntity:Entity = null;
         var chip:Entity = null;
         var spatial:Spatial = null;
         var motion:Motion = null;
         var sound:String = null;
         var audio:Audio = null;
         if(node.collider.isHit && !node.damageTarget.isTriggered)
         {
            id = removeTarget(node.id.id);
            entity = _scene.getEntityById(id);
            if(id.indexOf("tooth") > -1 && node.collider._colliderId == "scalpel")
            {
               frame = Math.ceil(4 * (node.damageTarget.damage / node.damageTarget.maxDamage));
               tooth = _scene.getEntityById(id + "Art");
               timeline = tooth.get(Timeline);
               toothSpatial = tooth.get(Spatial);
               timeline.gotoAndStop(frame);
               _scene.shellApi.completeEvent("tooth_chipped_" + frame);
               hazardEntity = _scene.getEntityById("toothHazard");
               chip = _scene.getEntityById("chip" + _scene.currentChip);
               Timeline(chip.get(Timeline)).gotoAndStop(Utils.randNumInRange(0,7));
               Display(chip.get(Display)).alpha = 1;
               spatial = chip.get(Spatial);
               spatial.x = toothSpatial.x + Utils.randNumInRange(-125,125);
               spatial.y = toothSpatial.y + Utils.randNumInRange(-125,125);
               spatial.scale = Math.random();
               motion = chip.get(Motion);
               motion.velocity.x = Utils.randNumInRange(-175,175);
               motion.velocity.y = Utils.randNumInRange(-200,300);
               motion.rotationVelocity = Utils.randNumInRange(-400,400);
               motion.pause = false;
               SceneUtil.addTimedEvent(_scene,new TimedEvent(1,40,Command.create(chipTooth,chip)));
               sound = "stone_impact_01.mp3";
               audio = entity.get(Audio);
               if(audio == null)
               {
                  audio = new Audio();
                  entity.add(audio);
               }
               if(!audio.isPlaying("effects/" + sound))
               {
                  audio.play("effects/" + sound,false,"position");
               }
               if(_scene.currentChip >= _scene.numChips)
               {
                  _scene.currentChip = 1;
               }
               else
               {
                  _scene.currentChip++;
               }
            }
            if(node.damageTarget.damage >= node.damageTarget.maxDamage)
            {
               if(id == "tooth")
               {
                  entity.remove(Radial);
                  node.damageTarget.isTriggered = true;
                  _scene.shellApi.triggerEvent("tooth_removed",true);
                  _scene.playMessage("mouth_resolved",false,"mouth_resolved","drLang");
                  removeEntity(entity);
                  removeEntity(_scene.getEntityById(node.id.id));
                  removeEntity(_scene.getEntityById(id + "Art"));
                  removeEntity(_scene.getEntityById(id + "Hazard"));
               }
            }
         }
      }
      
      private function chipTooth(chip:Entity) : void
      {
         var display:Display = chip.get(Display);
         display.alpha -= 0.025;
         if(display.alpha <= 0)
         {
            chip.get(Motion).pause = true;
         }
      }
      
      private function removeEntity(entity:Entity) : void
      {
         _scene.removeEntity(entity);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SceneWeaponTargetNode);
         super.removeFromEngine(systemManager);
      }
      
      private function removeTarget(id:String) : String
      {
         var index:Number = id.indexOf("Target");
         return id.slice(0,index);
      }
   }
}

