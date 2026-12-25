package game.scenes.virusHunter.intestineBattle.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import engine.components.Tween;
   import engine.group.Scene;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Radial;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.shared.nodes.SceneWeaponTargetNode;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   
   public class SceneWeaponTargetSystem extends GameSystem
   {
      
      public const MUSCLE:String = "muscle";
      
      public const NERVE:String = "nerve";
      
      public const BLOOD_FLOW:String = "bloodFlow";
      
      public const FAT:String = "fat";
      
      private var _scene:Scene;
      
      public function SceneWeaponTargetSystem(scene:Scene)
      {
         super(SceneWeaponTargetNode,updateNode);
         _scene = scene;
      }
      
      private function updateNode(node:SceneWeaponTargetNode, time:Number) : void
      {
         var hitId:String = null;
         var entity:Entity = null;
         var tween:Tween = null;
         var timeline:Timeline = null;
         var artEntity:Entity = null;
         var spawn:* = null;
         if(node.collider.isHit && !node.damageTarget.isTriggered)
         {
            hitId = removeTarget(node.id.id);
            entity = _scene.getEntityById(hitId);
            if(node.damageTarget.damage >= node.damageTarget.maxDamage)
            {
               if(hitId.indexOf("fat") > -1)
               {
                  node.entity.remove(MovieClipHit);
                  entity.remove(Radial);
                  node.damageTarget.isTriggered = true;
                  tween = new Tween();
                  node.entity.add(tween);
                  if(hitId.indexOf("fat") > -1)
                  {
                     artEntity = _scene.getEntityById(hitId + "Art");
                     timeline = artEntity.get(Timeline);
                     timeline.gotoAndPlay("fatOpen");
                     removeEntity(node.entity);
                  }
               }
            }
            else if(hitId.indexOf("fat") > -1)
            {
               tween = node.entity.get(Tween);
               if(tween == null)
               {
                  tween = new Tween();
                  node.entity.add(tween);
               }
               if(!TweenMax.isTweening(node.display.container[hitId + "Art"]))
               {
                  DisplayUtils.customBounceTransition(TweenMax,node.display.container[hitId + "Art"],1.5,0.75);
                  _scene.shellApi.triggerEvent("fatBounce");
               }
            }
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

