package game.scenes.virusHunter.brain.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.components.hit.Radial;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.shared.nodes.SceneWeaponTargetNode;
   
   public class BrainSceneTargetSystem extends ListIteratingSystem
   {
      
      private static const STRETCH_NERVE:String = "rubber_stretch_14.mp3";
      
      private var _sceneGroup:Group;
      
      public function BrainSceneTargetSystem($container:DisplayObjectContainer, $group:Group)
      {
         _sceneGroup = $group;
         super(SceneWeaponTargetNode,updateNode);
      }
      
      private function updateNode(node:SceneWeaponTargetNode, time:Number) : void
      {
         var hitId:String = null;
         var entity:Entity = null;
         var artEntity:Entity = null;
         var timeline:Timeline = null;
         var audio:Audio = null;
         if(node.collider.isHit && !node.damageTarget.isTriggered)
         {
            hitId = removeTarget(node.id.id);
            if(node.damageTarget.damage >= node.damageTarget.maxDamage)
            {
               node.damageTarget.isTriggered = true;
               entity = _sceneGroup.getEntityById(hitId);
               artEntity = _sceneGroup.getEntityById(hitId + "Art");
               timeline = artEntity.get(Timeline);
               timeline.gotoAndPlay("start");
               if(hitId == "muscle")
               {
                  entity.remove(Radial);
                  _sceneGroup.shellApi.triggerEvent("shockOpen");
                  audio = entity.get(Audio);
                  if(!audio)
                  {
                     audio = new Audio();
                     entity.add(audio);
                  }
                  audio.play("effects/" + "rubber_stretch_14.mp3",false);
               }
               else if(hitId == "bloodFlow")
               {
                  _sceneGroup.shellApi.triggerEvent("healWound");
               }
               _sceneGroup.removeEntity(entity);
               _sceneGroup.removeEntity(node.entity);
            }
            else if(hitId == "bloodFlow")
            {
               _sceneGroup.shellApi.triggerEvent("hitWound");
            }
         }
      }
      
      private function removeTarget(id:String) : String
      {
         var index:Number = id.indexOf("Target");
         return id.slice(0,index);
      }
   }
}

